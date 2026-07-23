package com.example.mapper;

import com.example.entity.Brand;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface BrandMapper {

    int insert(Brand brand);

    void updateById(Brand brand);

    void deleteById(Integer id);

    @Select("select * from `brand` where id = #{id}")
    Brand selectById(Integer id);

    List<Brand> selectAll(Brand brand);

}
