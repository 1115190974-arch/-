package com.example.service;

import cn.hutool.core.date.DateUtil;
import com.example.entity.UserLocation;
import com.example.mapper.UserLocationMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserLocationService {

    @Resource
    private UserLocationMapper userLocationMapper;

    public void saveOrUpdate(UserLocation userLocation) {
        UserLocation existing = userLocationMapper.selectByUserId(userLocation.getUserId());
        if (existing != null) {
            userLocationMapper.updateById(userLocation);
        } else {
            userLocationMapper.insert(userLocation);
        }
    }

    public List<UserLocation> selectAll() {
        return userLocationMapper.selectAllWithUserName();
    }

    public UserLocation selectByUserId(Integer userId) {
        return userLocationMapper.selectByUserId(userId);
    }

    public void deleteByUserId(Integer userId) {
        userLocationMapper.deleteByUserId(userId);
    }
}
