package com.example.mapper;

import com.example.entity.Forum;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

public interface ForumMapper {

    int insert(Forum forum);

    void updateById(Forum forum);

    void deleteById(Integer id);

    Forum selectById(Integer id);

    List<Forum> selectAll(Forum forum);

    @Update("update `forum` set count = count + 1 where id = #{id}")
    void updateCountById(Integer id);

}
