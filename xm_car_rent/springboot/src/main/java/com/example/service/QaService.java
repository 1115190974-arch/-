package com.example.service;

import cn.hutool.core.date.DateUtil;
import com.example.entity.Qa;
import com.example.mapper.QaMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;

/**
 * 业务层方法
 */
@Service
public class QaService {

    @Resource
    private QaMapper qaMapper;

    public void add(Qa qa) {
        qa.setStatus("待回复");
        qa.setTime(DateUtil.now());
        qaMapper.insert(qa);
    }

    public void updateById(Qa qa) {
        qaMapper.updateById(qa);
    }

    public void deleteById(Integer id) {
        qaMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            qaMapper.deleteById(id);
        }
    }

    public Qa selectById(Integer id) {
        return qaMapper.selectById(id);
    }

    public List<Qa> selectAll(Qa qa) {
        List<Qa> qaList = qaMapper.selectAll(qa);
        // 打乱顺序 随机显示
        Collections.shuffle(qaList);
        return qaList;
    }

    public PageInfo<Qa> selectPage(Qa qa, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Qa> list = qaMapper.selectAll(qa);
        return PageInfo.of(list);
    }

}
