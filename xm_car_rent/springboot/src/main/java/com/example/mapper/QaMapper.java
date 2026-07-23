package com.example.mapper;

import com.example.entity.Qa;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface QaMapper {

    int insert(Qa qa);

    void updateById(Qa qa);

    void deleteById(Integer id);

    @Select("select * from `qa` where id = #{id}")
    Qa selectById(Integer id);

    List<Qa> selectAll(Qa qa);

}
