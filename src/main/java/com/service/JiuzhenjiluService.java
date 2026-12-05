package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.JiuzhenjiluEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.JiuzhenjiluVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.JiuzhenjiluView;


/**
 * 就诊记录
 *
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
public interface JiuzhenjiluService extends IService<JiuzhenjiluEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<JiuzhenjiluVO> selectListVO(Wrapper<JiuzhenjiluEntity> wrapper);
   	
   	JiuzhenjiluVO selectVO(@Param("ew") Wrapper<JiuzhenjiluEntity> wrapper);
   	
   	List<JiuzhenjiluView> selectListView(Wrapper<JiuzhenjiluEntity> wrapper);
   	
   	JiuzhenjiluView selectView(@Param("ew") Wrapper<JiuzhenjiluEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<JiuzhenjiluEntity> wrapper);

   	

    List<Map<String, Object>> selectValue(Map<String, Object> params,Wrapper<JiuzhenjiluEntity> wrapper);

    List<Map<String, Object>> selectTimeStatValue(Map<String, Object> params,Wrapper<JiuzhenjiluEntity> wrapper);

    List<Map<String, Object>> selectGroup(Map<String, Object> params,Wrapper<JiuzhenjiluEntity> wrapper);



}

