package com.dao;

import com.entity.ChongwuyaopinEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.ChongwuyaopinVO;
import com.entity.view.ChongwuyaopinView;


/**
 * 宠物药品
 * 
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
public interface ChongwuyaopinDao extends BaseMapper<ChongwuyaopinEntity> {
	
	List<ChongwuyaopinVO> selectListVO(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);
	
	ChongwuyaopinVO selectVO(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);
	
	List<ChongwuyaopinView> selectListView(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);

	List<ChongwuyaopinView> selectListView(Pagination page,@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);

	
	ChongwuyaopinView selectView(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);
	

}
