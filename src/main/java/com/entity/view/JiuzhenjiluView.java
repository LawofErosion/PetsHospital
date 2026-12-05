package com.entity.view;

import com.entity.JiuzhenjiluEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 就诊记录
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("jiuzhenjilu")
public class JiuzhenjiluView  extends JiuzhenjiluEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public JiuzhenjiluView(){
	}
 
 	public JiuzhenjiluView(JiuzhenjiluEntity jiuzhenjiluEntity){
 	try {
			BeanUtils.copyProperties(this, jiuzhenjiluEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
