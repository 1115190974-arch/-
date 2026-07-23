package com.example.service;

import com.example.entity.Brand;
import com.example.mapper.BrandMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 业务层方法
 */
@Service
public class BrandService {

    @Resource
    private BrandMapper brandMapper;

    public void add(Brand brand) {
        brandMapper.insert(brand);
    }

    public void updateById(Brand brand) {
        brandMapper.updateById(brand);
    }

    public void deleteById(Integer id) {
        brandMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            brandMapper.deleteById(id);
        }
    }

    public Brand selectById(Integer id) {
        return brandMapper.selectById(id);
    }

    public List<Brand> selectAll(Brand brand) {
        return brandMapper.selectAll(brand);
    }

    public PageInfo<Brand> selectPage(Brand brand, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Brand> list = brandMapper.selectAll(brand);
        return PageInfo.of(list);
    }

}
