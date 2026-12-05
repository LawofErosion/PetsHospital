package com.dao;

import com.entity.DiscusschongwuyaopinEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DiscusschongwuyaopinVO;
import com.entity.view.DiscusschongwuyaopinView;


/**
 * 宠物药品评论
 * 
 * @author 
 * @email 
 * @date 2026-01-24 13:12:39
 */
public interface DiscusschongwuyaopinDao extends BaseMapper<DiscusschongwuyaopinEntity> {
	
	List<DiscusschongwuyaopinVO> selectListVO(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);
	
	DiscusschongwuyaopinVO selectVO(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);
	
	List<DiscusschongwuyaopinView> selectListView(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);

	List<DiscusschongwuyaopinView> selectListView(Pagination page,@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);

	
	DiscusschongwuyaopinView selectView(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);
	

}
