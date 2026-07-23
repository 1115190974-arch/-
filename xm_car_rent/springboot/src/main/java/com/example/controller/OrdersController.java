package com.example.controller;

import com.example.common.Result;
import com.example.entity.Orders;
import com.example.service.OrdersService;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 订单控制器
 * 处理租车订单相关的HTTP请求，包括下单、取消、发车、查询等功能
 */
@RestController
@RequestMapping("/orders")
public class OrdersController {

    @Resource
    private OrdersService ordersService;

    /**
     * 用户租车下单接口
     * 用户选择车辆和日期后，调用此接口创建订单
     * @param orders 订单信息（包含车辆ID、取车时间、还车时间等）
     * @return 操作结果
     */
    @PostMapping("/add")
    public Result add(@RequestBody Orders orders) {
        try {
            ordersService.add(orders);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 修改订单状态
     * 根据传入的状态参数，自动处理取消订单、发车、车辆异常等操作
     * @param orders 订单信息（包含订单ID和目标状态）
     * @return 操作结果
     */
    @PutMapping("/update")
    public Result update(@RequestBody Orders orders) {
        try {
            ordersService.updateById(orders);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 取消订单（简化接口）
     * 用户直接取消待发车状态的订单
     * @param id 订单ID
     * @return 操作结果
     */
    @PutMapping("/cancel/{id}")
    public Result cancel(@PathVariable Integer id) {
        try {
            Orders orders = new Orders();
            orders.setId(id);
            orders.setState("已取消");
            ordersService.updateById(orders);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 发车操作
     * 管理员确认订单后，设置取车地点和联系电话，通知用户取车
     * @param orders 订单信息（包含取车地点和联系电话）
     * @return 操作结果
     */
    @PutMapping("/sendCar")
    public Result sendCar(@RequestBody Orders orders) {
        try {
            orders.setState("待取车");
            ordersService.updateById(orders);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 车辆异常处理
     * 当车辆出现问题时，管理员标记订单为异常，自动退还用户余额
     * @param orders 订单信息（包含异常说明）
     * @return 操作结果
     */
    @PutMapping("/abnormal")
    public Result abnormal(@RequestBody Orders orders) {
        try {
            orders.setState("车辆异常");
            ordersService.updateById(orders);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 删除单个订单
     * @param id 订单ID
     * @return 操作结果
     */
    @DeleteMapping("/delete/{id}")
    public Result delete(@PathVariable Integer id) {
        try {
            ordersService.deleteById(id);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 批量删除订单
     * @param ids 订单ID列表
     * @return 操作结果
     */
    @DeleteMapping("/delete/batch")
    public Result delete(@RequestBody List<Integer> ids) {
        try {
            ordersService.deleteBatch(ids);
            return Result.success();
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 根据订单ID查询订单详情
     * @param id 订单ID
     * @return 订单详情
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        try {
            Orders orders = ordersService.selectById(id);
            return Result.success(orders);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 查询所有订单（支持条件筛选）
     * @param orders 筛选条件（可选）
     * @return 订单列表
     */
    @GetMapping("/selectAll")
    public Result selectAll(Orders orders) {
        try {
            List<Orders> list = ordersService.selectAll(orders);
            return Result.success(list);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

    /**
     * 分页查询订单
     * @param orders 筛选条件（可选）
     * @param pageNum 页码（默认1）
     * @param pageSize 每页条数（默认10）
     * @return 分页订单数据
     */
    @GetMapping("/selectPage")
    public Result selectPage(Orders orders,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        try {
            PageInfo<Orders> pageInfo = ordersService.selectPage(orders, pageNum, pageSize);
            return Result.success(pageInfo);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

}
