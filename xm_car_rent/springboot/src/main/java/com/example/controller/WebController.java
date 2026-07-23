package com.example.controller;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DateTime;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Dict;
import com.example.common.Result;
import com.example.common.enums.RoleEnum;
import com.example.entity.*;
import com.example.service.*;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@RestController
public class WebController {

    @Resource
    private AdminService adminService;
    @Resource
    UserService userService;
    @Resource
    CarService carService;
    @Resource
    OrdersService ordersService;
    @Resource
    BrandService brandService;

    /**
     * 默认请求接口
     */
    @GetMapping("/")
    public Result hello () {
        return Result.success();
    }

    /**
     * 登录
     */
    @PostMapping("/login")
    public Result login(@RequestBody Account account) {
        Account loginAccount = null;
        if (RoleEnum.ADMIN.name().equals(account.getRole())) {
            loginAccount = adminService.login(account);
        }
        if (RoleEnum.USER.name().equals(account.getRole())) {
            loginAccount = userService.login(account);
        }
        return Result.success(loginAccount);
    }

    /**
     * 注册
     */
    @PostMapping("/register")
    public Result register(@RequestBody User user) {
        userService.add(user);
        return Result.success();
    }

    /**
     * 修改密码
     */
    @PutMapping("/updatePassword")
    public Result updatePassword(@RequestBody Account account) {
        if (RoleEnum.ADMIN.name().equals(account.getRole())) {
            adminService.updatePassword(account);
        }
        if (RoleEnum.USER.name().equals(account.getRole())) {
            userService.updatePassword(account);
        }
        return Result.success();
    }

    @GetMapping("/count")
    public Result count() {
        List<Car> carList = carService.selectAll(null);
        List<User> userList = userService.selectAll(null);
        List<Orders> ordersList = ordersService.selectAll(null).stream()
                .filter(orders -> !orders.getState().equals("车辆异常") && !orders.getState().equals("已取消")).toList();
        List<Brand> brandList = brandService.selectAll(null);
        Dict dict = Dict.create().set("car", carList.size())
                .set("user", userList.size())
                .set("orders", ordersList.size())
                .set("brand", brandList.size());
        return Result.success(dict);
    }

    @GetMapping("/pie")
    public Result pie() {
        List<Brand> brandList = brandService.selectAll(null);
        List<Orders> ordersList = ordersService.selectAll(null).stream()
                .filter(orders -> !orders.getState().equals("车辆异常") && !orders.getState().equals("已取消")).toList();
        List<Dict> list = new ArrayList<>();
        for (Brand brand : brandList) {
            int count = 0;
            for (Orders orders : ordersList) {
                Integer carId = orders.getCarId();
                Car car = carService.selectById(carId);
                Integer brandId = car.getBrandId();
                if (brand.getId().equals(brandId)) {
                    count ++;
                }
            }
            if (count > 0) {
                Dict dict = Dict.create().set("name", brand.getName()).set("value", count);
                list.add(dict);
            }
        }
        return Result.success(list);
    }

    @GetMapping("/line")
    public Result line() {
        List<Orders> ordersList = ordersService.selectAll(null).stream()
                .filter(orders -> !orders.getState().equals("车辆异常") && !orders.getState().equals("已取消")).toList();
        
        List<String> monthList = List.of("2026年3月", "2026年4月", "2026年5月", "2026年6月", "2026年7月", "2026年8月", "2026年9月");
        List<String> monthPatterns = List.of("2026-03", "2026-04", "2026-05", "2026-06", "2026-07", "2026-08", "2026-09");
        List<Integer> countList = new ArrayList<>();
        
        for (String pattern : monthPatterns) {
            long count = ordersList.stream().filter(orders -> orders.getStartTime().startsWith(pattern)).count();
            countList.add((int) count);
        }
        
        Dict dict = Dict.create().set("x", monthList).set("y", countList);
        return Result.success(dict);
    }


}
