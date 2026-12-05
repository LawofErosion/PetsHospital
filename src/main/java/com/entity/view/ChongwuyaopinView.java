package com.entity.view;

import com.entity.ChongwuyaopinEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 宠物药品
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("chongwuyaopin")
public class ChongwuyaopinView  extends ChongwuyaopinEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ChongwuyaopinView(){
	}
 
 	public ChongwuyaopinView(ChongwuyaopinEntity chongwuyaopinEntity){
 	try {
			BeanUtils.copyProperties(this, chongwuyaopinEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
