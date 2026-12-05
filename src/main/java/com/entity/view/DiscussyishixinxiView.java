package com.entity.view;

import com.entity.DiscussyishixinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 医师信息评论
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:39
 */
@TableName("discussyishixinxi")
public class DiscussyishixinxiView  extends DiscussyishixinxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public DiscussyishixinxiView(){
	}
 
 	public DiscussyishixinxiView(DiscussyishixinxiEntity discussyishixinxiEntity){
 	try {
			BeanUtils.copyProperties(this, discussyishixinxiEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
