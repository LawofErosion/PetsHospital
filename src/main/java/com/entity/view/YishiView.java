package com.entity.view;

import com.entity.YishiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 医师
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("yishi")
public class YishiView  extends YishiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YishiView(){
	}
 
 	public YishiView(YishiEntity yishiEntity){
 	try {
			BeanUtils.copyProperties(this, yishiEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
