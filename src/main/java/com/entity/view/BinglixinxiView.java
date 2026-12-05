package com.entity.view;

import com.entity.BinglixinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 病历信息
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("binglixinxi")
public class BinglixinxiView  extends BinglixinxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public BinglixinxiView(){
	}
 
 	public BinglixinxiView(BinglixinxiEntity binglixinxiEntity){
 	try {
			BeanUtils.copyProperties(this, binglixinxiEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
