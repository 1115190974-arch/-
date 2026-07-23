package com.example.controller;

import com.example.common.Result;
import com.example.entity.City;
import com.example.service.CityService;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 前端请求接口
 */
@RestController
@RequestMapping("/city")
public class CityController {

    @Resource
    private CityService cityService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody City city) {
        cityService.add(city);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result update(@RequestBody City city) {
        cityService.updateById(city);
        return Result.success();
    }

    /**
     * 单个删除
     */
    @DeleteMapping("/delete/{id}")
    public Result delete(@PathVariable Integer id) {
        cityService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result delete(@RequestBody List<Integer> ids) {
        cityService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 单个查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        City city = cityService.selectById(id);
        return Result.success(city);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(City city) {
        List<City> list = cityService.selectAll(city);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(City city,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<City> pageInfo = cityService.selectPage(city, pageNum, pageSize);
        return Result.success(pageInfo);
    }

}
