package com.example.service;

import com.example.entity.City;
import com.example.mapper.CityMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 业务层方法
 */
@Service
public class CityService {

    @Resource
    private CityMapper cityMapper;

    public void add(City city) {
        cityMapper.insert(city);
    }

    public void updateById(City city) {
        cityMapper.updateById(city);
    }

    public void deleteById(Integer id) {
        cityMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            cityMapper.deleteById(id);
        }
    }

    public City selectById(Integer id) {
        return cityMapper.selectById(id);
    }

    public List<City> selectAll(City city) {
        return cityMapper.selectAll(city);
    }

    public PageInfo<City> selectPage(City city, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<City> list = cityMapper.selectAll(city);
        return PageInfo.of(list);
    }

}
