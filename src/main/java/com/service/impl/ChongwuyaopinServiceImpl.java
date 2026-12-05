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


import com.dao.ChongwuyaopinDao;
import com.entity.ChongwuyaopinEntity;
import com.service.ChongwuyaopinService;
import com.entity.vo.ChongwuyaopinVO;
import com.entity.view.ChongwuyaopinView;

@Service("chongwuyaopinService")
public class ChongwuyaopinServiceImpl extends ServiceImpl<ChongwuyaopinDao, ChongwuyaopinEntity> implements ChongwuyaopinService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ChongwuyaopinEntity> page = this.selectPage(
                new Query<ChongwuyaopinEntity>(params).getPage(),
                new EntityWrapper<ChongwuyaopinEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ChongwuyaopinEntity> wrapper) {
		  Page<ChongwuyaopinView> page =new Query<ChongwuyaopinView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<ChongwuyaopinVO> selectListVO(Wrapper<ChongwuyaopinEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ChongwuyaopinVO selectVO(Wrapper<ChongwuyaopinEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ChongwuyaopinView> selectListView(Wrapper<ChongwuyaopinEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ChongwuyaopinView selectView(Wrapper<ChongwuyaopinEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
