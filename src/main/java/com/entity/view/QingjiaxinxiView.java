package com.entity.view;

import com.entity.QingjiaxinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 请假信息
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("qingjiaxinxi")
public class QingjiaxinxiView  extends QingjiaxinxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public QingjiaxinxiView(){
	}
 
 	public QingjiaxinxiView(QingjiaxinxiEntity qingjiaxinxiEntity){
 	try {
			BeanUtils.copyProperties(this, qingjiaxinxiEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
