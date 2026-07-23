package com.example.mapper;

import com.example.entity.City;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface CityMapper {

    int insert(City city);

    void updateById(City city);

    void deleteById(Integer id);

    @Select("select * from `city` where id = #{id}")
    City selectById(Integer id);

    List<City> selectAll(City city);

}
