package com.example.mapper;

import com.example.entity.UserLocation;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface UserLocationMapper {

    int insert(UserLocation userLocation);

    void updateById(UserLocation userLocation);

    @Select("select * from `user_location` where user_id = #{userId}")
    UserLocation selectByUserId(Integer userId);

    @Select("select * from `user_location` order by id desc")
    List<UserLocation> selectAll();

    @Select("select ul.*, u.name as userName from `user_location` ul left join user u on ul.user_id = u.id order by ul.id desc")
    List<UserLocation> selectAllWithUserName();

    void deleteByUserId(Integer userId);
}
