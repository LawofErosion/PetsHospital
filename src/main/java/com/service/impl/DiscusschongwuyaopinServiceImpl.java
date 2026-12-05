package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.DiscusschongwuyaopinDao;
import com.entity.DiscusschongwuyaopinEntity;
import com.service.DiscusschongwuyaopinService;
import com.entity.vo.DiscusschongwuyaopinVO;
import com.entity.view.DiscusschongwuyaopinView;

@Service("discusschongwuyaopinService")
public class DiscusschongwuyaopinServiceImpl extends ServiceImpl<DiscusschongwuyaopinDao, DiscusschongwuyaopinEntity> implements DiscusschongwuyaopinService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscusschongwuyaopinEntity> page = this.selectPage(
                new Query<DiscusschongwuyaopinEntity>(params).getPage(),
                new EntityWrapper<DiscusschongwuyaopinEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscusschongwuyaopinEntity> wrapper) {
		  Page<DiscusschongwuyaopinView> page =new Query<DiscusschongwuyaopinView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DiscusschongwuyaopinVO> selectListVO(Wrapper<DiscusschongwuyaopinEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscusschongwuyaopinVO selectVO(Wrapper<DiscusschongwuyaopinEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscusschongwuyaopinView> selectListView(Wrapper<DiscusschongwuyaopinEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscusschongwuyaopinView selectView(Wrapper<DiscusschongwuyaopinEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
