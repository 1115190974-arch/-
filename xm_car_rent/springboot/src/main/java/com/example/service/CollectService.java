package com.example.service;

import cn.hutool.core.date.DateUtil;
import com.example.entity.Car;
import com.example.entity.Collect;
import com.example.mapper.CollectMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 业务层方法
 */
@Service
public class CollectService {

    @Resource
    private CollectMapper collectMapper;
    @Resource
    CarService carService;

    @Transactional
    public void add(Collect collect) {
        Collect dbCollect = collectMapper.selectByUserIdAndCarId(collect.getUserId(), collect.getCarId());
        // 用户没有收藏过
        if (dbCollect == null) {
            collect.setTime(DateUtil.now());
            collectMapper.insert(collect);
            Car car = carService.selectById(collect.getCarId());
            car.setCollect(car.getCollect() + 1);
            carService.updateById(car);
        } else {
        // 收藏过了  那就取消收藏
            collectMapper.deleteById(dbCollect.getId());
            Car car = carService.selectById(collect.getCarId());
            car.setCollect(car.getCollect() - 1);
            carService.updateById(car);
        }
    }

    public void updateById(Collect collect) {
        collectMapper.updateById(collect);
    }

    @Transactional
    public void deleteById(Integer id) {
        Collect collect = collectMapper.selectById(id);
        Car car = carService.selectById(collect.getCarId());
        car.setCollect(car.getCollect() - 1);
        carService.updateById(car);
        collectMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            this.deleteById(id);
        }
    }

    public Collect selectById(Integer id) {
        return collectMapper.selectById(id);
    }

    public List<Collect> selectAll(Collect collect) {
        return collectMapper.selectAll(collect);
    }

    public PageInfo<Collect> selectPage(Collect collect, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Collect> list = collectMapper.selectAll(collect);
        return PageInfo.of(list);
    }

}
