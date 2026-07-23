package com.example.service;

import cn.hutool.core.date.DateUtil;
import com.example.entity.Comment;
import com.example.mapper.CommentMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 业务层方法
 */
@Service
public class CommentService {

    @Resource
    private CommentMapper commentMapper;

    public void add(Comment comment) {
        comment.setTime(DateUtil.now());
        // 说明这个是子节点   子节点必须设置rootId  作为串联
        if (comment.getPid() != null) {
            Comment pComment = commentMapper.selectById(comment.getPid());
            if (pComment.getRootId() != null) {  // 父节点不是根节点
                comment.setRootId(pComment.getRootId());
            } else {  // 父节点是根节点
                comment.setRootId(pComment.getId());
            }
        }
        commentMapper.insert(comment);
    }

    public void updateById(Comment comment) {
        commentMapper.updateById(comment);
    }

    public void deleteById(Integer id) {
        commentMapper.deleteById(id);
    }

    public void deepDelete(Integer id) {
        this.deleteById(id);
        List<Comment> children = commentMapper.selectByPid(id);
        for (Comment child : children) {
            deepDelete(child.getId());
        }
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            commentMapper.deleteById(id);
        }
    }

    public Comment selectById(Integer id) {
        return commentMapper.selectById(id);
    }

    public List<Comment> selectAll(Comment comment) {
        return commentMapper.selectAll(comment);
    }

    public PageInfo<Comment> selectPage(Comment comment, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Comment> list = commentMapper.selectAll(comment);
        return PageInfo.of(list);
    }

    public PageInfo<Comment> selectFrontPage(Comment comment, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        // 查询所有的一级评论
        List<Comment> rootList = commentMapper.selectRoot(comment);
        for (Comment c : rootList) {
            List<Comment> children = commentMapper.selectByRootId(c.getId());
            c.setChildren(children);
        }
        return PageInfo.of(rootList);
    }

}
