package com.example.service;

import com.example.entity.*;
import com.example.mapper.CarMapper;
import com.example.mapper.OrdersMapper;
import com.example.mapper.UserMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.List;

/**
 * 订单业务服务类
 * 处理租车订单的核心业务逻辑，包括下单、取消、发车、异常处理等
 */
@Service
public class OrdersService {

    @Resource
    private OrdersMapper ordersMapper;  // 订单数据访问层
    @Resource
    private UserMapper userMapper;      // 用户数据访问层
    @Resource
    private CarMapper carMapper;        // 车辆数据访问层
    @Resource
    private MessageService messageService;  // 消息服务

    /**
     * 用户租车下单核心业务逻辑
     * 流程：验证登录 → 检查车辆 → 检查库存 → 计算费用 → 检查余额 → 扣减余额 → 更新库存 → 创建订单
     * @param orders 订单信息（包含车辆ID、取还车时间）
     */
    @Transactional  // 开启事务，确保数据一致性
    public void add(Orders orders) {
        try {
            // 1. 获取当前登录用户（从Token中解析）
            Account account = TokenUtils.getCurrentUser();
            if (account == null) {
                throw new RuntimeException("用户未登录");
            }
            Integer userId = account.getId();

            // 2. 获取车辆信息
            Car car = carMapper.selectById(orders.getCarId());
            if (car == null) {
                throw new RuntimeException("车辆不存在");
            }

            // 3. 检查车辆库存
            Integer count = car.getCount();
            if (count == null || count <= 0) {
                throw new RuntimeException("车辆库存不足");
            }

            // 4. 计算租车天数（还车日期 - 取车日期）
            int totalDays = calculateDays(orders.getStartTime(), orders.getEndTime());
            if (totalDays <= 0) {
                throw new RuntimeException("还车时间必须晚于取车时间");
            }

            // 5. 计算总租金（每日价格 × 天数）
            Integer price = car.getPrice();
            if (price == null) {
                throw new RuntimeException("车辆价格未设置");
            }
            BigDecimal totalPrice = BigDecimal.valueOf(price).multiply(BigDecimal.valueOf(totalDays));

            // 6. 检查用户账户余额
            User user = userMapper.selectById(userId);
            if (user == null) {
                throw new RuntimeException("用户不存在");
            }
            if (user.getPrice() == null || user.getPrice().compareTo(totalPrice) < 0) {
                throw new RuntimeException("账户余额不足");
            }

            // 7. 扣减用户余额
            user.setPrice(user.getPrice().subtract(totalPrice));
            userMapper.updateById(user);

            // 8. 更新车辆库存（减少库存，增加出租次数）
            car.setCount(count - 1);
            Integer rentCount = car.getRentCount();
            car.setRentCount(rentCount != null ? rentCount + 1 : 1);
            carMapper.updateById(car);

            // 9. 设置订单完整信息
            orders.setUserId(userId);
            orders.setTotalDays(totalDays);
            orders.setTotalPrice(totalPrice);
            orders.setState("待发车");  // 初始状态为待发车

            // 10. 保存订单到数据库
            ordersMapper.insert(orders);
        } catch (RuntimeException e) {
            throw e;  // 业务异常直接抛出
        } catch (Exception e) {
            throw new RuntimeException("租车失败: " + e.getMessage());
        }
    }

    /**
     * 取消订单业务逻辑
     * 流程：验证订单 → 检查状态 → 退还余额 → 恢复库存 → 更新状态
     * @param orderId 订单ID
     */
    @Transactional
    public void cancelOrder(Integer orderId) {
        try {
            // 1. 获取订单信息
            Orders order = ordersMapper.selectById(orderId);
            if (order == null) {
                throw new RuntimeException("订单不存在");
            }

            // 2. 检查订单状态（只能取消待发车状态）
            if (!"待发车".equals(order.getState())) {
                throw new RuntimeException("只能取消待发车状态的订单");
            }

            // 3. 退还用户租金
            User user = userMapper.selectById(order.getUserId());
            if (user != null && order.getTotalPrice() != null) {
                if (user.getPrice() == null) {
                    user.setPrice(order.getTotalPrice());
                } else {
                    user.setPrice(user.getPrice().add(order.getTotalPrice()));
                }
                userMapper.updateById(user);
            }

            // 4. 恢复车辆库存
            Car car = carMapper.selectById(order.getCarId());
            if (car != null) {
                Integer count = car.getCount();
                car.setCount(count != null ? count + 1 : 1);
                Integer rentCount = car.getRentCount();
                car.setRentCount(rentCount != null && rentCount > 0 ? rentCount - 1 : 0);
                carMapper.updateById(car);
            }

            // 5. 更新订单状态为已取消
            order.setState("已取消");
            ordersMapper.updateById(order);
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e) {
            throw new RuntimeException("取消订单失败: " + e.getMessage());
        }
    }

    /**
     * 发车操作业务逻辑
     * 管理员确认订单后，设置取车地点和联系电话，通知用户取车
     * @param orders 订单信息（包含取车地点和联系电话）
     */
    @Transactional
    public void sendCar(Orders orders) {
        try {
            // 1. 验证参数完整性
            if (orders == null || orders.getId() == null) {
                throw new RuntimeException("参数不完整");
            }
            if (orders.getAddress() == null || orders.getAddress().trim().isEmpty()) {
                throw new RuntimeException("取车地点不能为空");
            }
            if (orders.getRentPhone() == null || orders.getRentPhone().trim().isEmpty()) {
                throw new RuntimeException("取车联系电话不能为空");
            }

            // 2. 获取订单信息
            Orders order = ordersMapper.selectById(orders.getId());
            if (order == null) {
                throw new RuntimeException("订单不存在");
            }

            // 3. 检查订单状态
            if (!"待发车".equals(order.getState())) {
                throw new RuntimeException("只能处理待发车状态的订单");
            }

            // 4. 更新订单状态和取车信息
            order.setState("待取车");
            order.setAddress(orders.getAddress());
            order.setRentPhone(orders.getRentPhone());
            ordersMapper.updateById(order);

            // 5. 发送取车通知消息
            try {
                Message message = new Message();
                message.setUserId(order.getUserId());
                message.setContent("<a href='/front/orders'>审核已通过，请携带身份证前往" + orders.getAddress() + "取车，联系电话" + orders.getRentPhone() + "</a>");
                message.setIsRead("否");
                messageService.add(message);
            } catch (Exception e) {
                // 消息发送失败不影响主流程，记录日志
                System.out.println("消息发送失败: " + e.getMessage());
            }
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e) {
            throw new RuntimeException("发车失败: " + e.getMessage());
        }
    }

    /**
     * 车辆异常处理业务逻辑
     * 当车辆出现问题时，标记订单为异常，自动退还用户余额并通知用户
     * @param orders 订单信息（包含异常说明）
     */
    @Transactional
    public void vehicleAbnormal(Orders orders) {
        try {
            // 1. 验证参数完整性
            if (orders == null || orders.getId() == null) {
                throw new RuntimeException("参数不完整");
            }
            if (orders.getDescription() == null || orders.getDescription().trim().isEmpty()) {
                throw new RuntimeException("异常说明不能为空");
            }

            // 2. 获取订单信息
            Orders order = ordersMapper.selectById(orders.getId());
            if (order == null) {
                throw new RuntimeException("订单不存在");
            }

            // 3. 检查订单状态
            if (!"待发车".equals(order.getState())) {
                throw new RuntimeException("只能处理待发车状态的订单");
            }

            // 4. 退还用户租金
            User user = userMapper.selectById(order.getUserId());
            if (user != null && order.getTotalPrice() != null) {
                if (user.getPrice() == null) {
                    user.setPrice(order.getTotalPrice());
                } else {
                    user.setPrice(user.getPrice().add(order.getTotalPrice()));
                }
                userMapper.updateById(user);
            }

            // 5. 恢复车辆库存
            Car car = carMapper.selectById(order.getCarId());
            if (car != null) {
                Integer count = car.getCount();
                car.setCount(count != null ? count + 1 : 1);
                Integer rentCount = car.getRentCount();
                car.setRentCount(rentCount != null && rentCount > 0 ? rentCount - 1 : 0);
                carMapper.updateById(car);
            }

            // 6. 更新订单状态为车辆异常
            order.setState("车辆异常");
            order.setDescription(orders.getDescription());
            ordersMapper.updateById(order);

            // 7. 发送异常通知消息
            try {
                Message message = new Message();
                message.setUserId(order.getUserId());
                message.setContent("<a href='/front/orders'>订单异常，请重新下单</a>");
                message.setIsRead("否");
                messageService.add(message);
            } catch (Exception e) {
                // 消息发送失败不影响主流程
                System.out.println("消息发送失败: " + e.getMessage());
            }
        } catch (RuntimeException e) {
            throw e;
        } catch (Exception e) {
            throw new RuntimeException("车辆异常处理失败: " + e.getMessage());
        }
    }

    /**
     * 更新订单状态的通用方法
     * 根据传入的状态自动调用对应业务逻辑
     * @param orders 订单信息（包含订单ID和目标状态）
     */
    @Transactional
    public void updateById(Orders orders) {
        try {
            String state = orders.getState();
            if ("已取消".equals(state)) {
                cancelOrder(orders.getId());
            } else if ("待取车".equals(state)) {
                sendCar(orders);
            } else if ("车辆异常".equals(state)) {
                vehicleAbnormal(orders);
            } else {
                // 其他状态直接更新（如已完成、已取车等）
                ordersMapper.updateById(orders);
            }
        } catch (Exception e) {
            throw new RuntimeException("更新订单失败: " + e.getMessage());
        }
    }

    /**
     * 计算租车天数工具方法
     * 计算取车日期到还车日期之间的天数
     * @param startDate 取车日期（格式：yyyy-MM-dd）
     * @param endDate 还车日期（格式：yyyy-MM-dd）
     * @return 租车天数
     */
    private int calculateDays(String startDate, String endDate) {
        try {
            // 解析日期字符串
            String[] startParts = startDate.split("-");
            String[] endParts = endDate.split("-");
            int startYear = Integer.parseInt(startParts[0]);
            int startMonth = Integer.parseInt(startParts[1]);
            int startDay = Integer.parseInt(startParts[2]);
            int endYear = Integer.parseInt(endParts[0]);
            int endMonth = Integer.parseInt(endParts[1]);
            int endDay = Integer.parseInt(endParts[2]);

            // 计算天数差（简化计算，忽略闰年和月份天数差异）
            int days = 0;
            days += (endYear - startYear) * 365;
            days += (endMonth - startMonth) * 30;
            days += (endDay - startDay);
            return days;
        } catch (Exception e) {
            throw new RuntimeException("日期格式错误");
        }
    }

    public void deleteById(Integer id) {
        ordersMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            ordersMapper.deleteById(id);
        }
    }

    public Orders selectById(Integer id) {
        return ordersMapper.selectById(id);
    }

    public List<Orders> selectAll(Orders orders) {
        return ordersMapper.selectAll(orders);
    }

    public PageInfo<Orders> selectPage(Orders orders, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Orders> list = ordersMapper.selectAll(orders);
        return PageInfo.of(list);
    }

}
