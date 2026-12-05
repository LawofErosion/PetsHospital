package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscusschongwuyaopinEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscusschongwuyaopinVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscusschongwuyaopinView;


/**
 * 宠物药品评论
 *
 * @author 
 * @email 
 * @date 2026-01-24 13:12:39
 */
public interface DiscusschongwuyaopinService extends IService<DiscusschongwuyaopinEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscusschongwuyaopinVO> selectListVO(Wrapper<DiscusschongwuyaopinEntity> wrapper);
   	
   	DiscusschongwuyaopinVO selectVO(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);
   	
   	List<DiscusschongwuyaopinView> selectListView(Wrapper<DiscusschongwuyaopinEntity> wrapper);
   	
   	DiscusschongwuyaopinView selectView(@Param("ew") Wrapper<DiscusschongwuyaopinEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscusschongwuyaopinEntity> wrapper);

   	

}

