package com.entity.model;

import com.entity.YishixinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 医师信息
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
public class YishixinxiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 医生工号
	 */
	
	private String yishenggonghao;
		
	/**
	 * 医生姓名
	 */
	
	private String yishengxingming;
		
	/**
	 * 专业擅长
	 */
	
	private String zhuanyeshanzhang;
		
	/**
	 * 工作时间
	 */
	
	private String gongzuoshijian;
		
	/**
	 * 单时段可约
	 */
	
	private Integer reduciblenum;
		
	/**
	 * 就诊引导
	 */
	
	private String jiuzhenyindao;
		
	/**
	 * 医生介绍
	 */
	
	private String yishengjieshao;
		
	/**
	 * 工作状态
	 */
	
	private Integer onshelves;
		
	/**
	 * 点击次数
	 */
	
	private Integer clicknum;
		
	/**
	 * 评论数
	 */
	
	private Integer discussnum;
		
	/**
	 * 收藏数
	 */
	
	private Integer storeupnum;
				
	
	/**
	 * 设置：医生工号
	 */
	 
	public void setYishenggonghao(String yishenggonghao) {
		this.yishenggonghao = yishenggonghao;
	}
	
	/**
	 * 获取：医生工号
	 */
	public String getYishenggonghao() {
		return yishenggonghao;
	}
				
	
	/**
	 * 设置：医生姓名
	 */
	 
	public void setYishengxingming(String yishengxingming) {
		this.yishengxingming = yishengxingming;
	}
	
	/**
	 * 获取：医生姓名
	 */
	public String getYishengxingming() {
		return yishengxingming;
	}
				
	
	/**
	 * 设置：专业擅长
	 */
	 
	public void setZhuanyeshanzhang(String zhuanyeshanzhang) {
		this.zhuanyeshanzhang = zhuanyeshanzhang;
	}
	
	/**
	 * 获取：专业擅长
	 */
	public String getZhuanyeshanzhang() {
		return zhuanyeshanzhang;
	}
				
	
	/**
	 * 设置：工作时间
	 */
	 
	public void setGongzuoshijian(String gongzuoshijian) {
		this.gongzuoshijian = gongzuoshijian;
	}
	
	/**
	 * 获取：工作时间
	 */
	public String getGongzuoshijian() {
		return gongzuoshijian;
	}
				
	
	/**
	 * 设置：单时段可约
	 */
	 
	public void setReduciblenum(Integer reduciblenum) {
		this.reduciblenum = reduciblenum;
	}
	
	/**
	 * 获取：单时段可约
	 */
	public Integer getReduciblenum() {
		return reduciblenum;
	}
				
	
	/**
	 * 设置：就诊引导
	 */
	 
	public void setJiuzhenyindao(String jiuzhenyindao) {
		this.jiuzhenyindao = jiuzhenyindao;
	}
	
	/**
	 * 获取：就诊引导
	 */
	public String getJiuzhenyindao() {
		return jiuzhenyindao;
	}
				
	
	/**
	 * 设置：医生介绍
	 */
	 
	public void setYishengjieshao(String yishengjieshao) {
		this.yishengjieshao = yishengjieshao;
	}
	
	/**
	 * 获取：医生介绍
	 */
	public String getYishengjieshao() {
		return yishengjieshao;
	}
				
	
	/**
	 * 设置：工作状态
	 */
	 
	public void setOnshelves(Integer onshelves) {
		this.onshelves = onshelves;
	}
	
	/**
	 * 获取：工作状态
	 */
	public Integer getOnshelves() {
		return onshelves;
	}
				
	
	/**
	 * 设置：点击次数
	 */
	 
	public void setClicknum(Integer clicknum) {
		this.clicknum = clicknum;
	}
	
	/**
	 * 获取：点击次数
	 */
	public Integer getClicknum() {
		return clicknum;
	}
				
	
	/**
	 * 设置：评论数
	 */
	 
	public void setDiscussnum(Integer discussnum) {
		this.discussnum = discussnum;
	}
	
	/**
	 * 获取：评论数
	 */
	public Integer getDiscussnum() {
		return discussnum;
	}
				
	
	/**
	 * 设置：收藏数
	 */
	 
	public void setStoreupnum(Integer storeupnum) {
		this.storeupnum = storeupnum;
	}
	
	/**
	 * 获取：收藏数
	 */
	public Integer getStoreupnum() {
		return storeupnum;
	}
			
}
