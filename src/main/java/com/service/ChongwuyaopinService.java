package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ChongwuyaopinEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.ChongwuyaopinVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ChongwuyaopinView;


/**
 * 宠物药品
 *
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
public interface ChongwuyaopinService extends IService<ChongwuyaopinEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ChongwuyaopinVO> selectListVO(Wrapper<ChongwuyaopinEntity> wrapper);
   	
   	ChongwuyaopinVO selectVO(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);
   	
   	List<ChongwuyaopinView> selectListView(Wrapper<ChongwuyaopinEntity> wrapper);
   	
   	ChongwuyaopinView selectView(@Param("ew") Wrapper<ChongwuyaopinEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ChongwuyaopinEntity> wrapper);

   	

}

