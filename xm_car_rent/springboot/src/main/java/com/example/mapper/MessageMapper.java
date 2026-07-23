package com.example.mapper;

import com.example.entity.Message;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

import java.util.List;

public interface MessageMapper {

    int insert(Message message);

    void updateById(Message message);

    void deleteById(Integer id);

    @Select("select * from `message` where id = #{id}")
    Message selectById(Integer id);

    List<Message> selectAll(Message message);

    @Update("update `message` set is_read = '是' where user_id = #{userId}")
    void updateRead(Integer userId);

}
