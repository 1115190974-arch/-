package com.example.controller;

import com.example.common.Result;
import com.example.entity.UserLocation;
import com.example.service.UserLocationService;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 用户位置控制器
 * 处理用户定位相关的HTTP请求
 */
@RestController
@RequestMapping("/userLocation")
public class UserLocationController {

    @Resource
    private UserLocationService userLocationService;

    /**
     * 保存或更新用户位置
     * 用户定位成功后调用此接口保存位置信息
     * @param userLocation 用户位置实体（包含用户ID、经纬度、精度等）
     * @return 操作结果
     */
    @PostMapping("/save")
    public Result save(@RequestBody UserLocation userLocation) {
        userLocationService.saveOrUpdate(userLocation);
        return Result.success();
    }

    /**
     * 获取所有用户的位置信息
     * 管理员端调用，用于在地图上展示所有用户位置
     * @return 所有用户位置列表
     */
    @GetMapping("/selectAll")
    public Result selectAll() {
        List<UserLocation> list = userLocationService.selectAll();
        return Result.success(list);
    }

    /**
     * 根据用户ID查询位置
     * @param userId 用户ID
     * @return 指定用户的位置信息
     */
    @GetMapping("/selectByUserId/{userId}")
    public Result selectByUserId(@PathVariable Integer userId) {
        UserLocation userLocation = userLocationService.selectByUserId(userId);
        return Result.success(userLocation);
    }

    /**
     * 删除用户位置
     * 用户点击删除定位时调用，删除后管理员地图上不再显示该用户
     * @param userId 用户ID
     * @return 操作结果
     */
    @DeleteMapping("/delete/{userId}")
    public Result delete(@PathVariable Integer userId) {
        userLocationService.deleteByUserId(userId);
        return Result.success();
    }
}
