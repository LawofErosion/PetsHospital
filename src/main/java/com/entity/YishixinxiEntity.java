package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 医师信息
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@TableName("yishixinxi")
public class YishixinxiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public YishixinxiEntity() {
		
	}
	
	public YishixinxiEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
	private Long id;
	/**
	 * 头像
	 */
					
	private String touxiang;
	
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
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：头像
	 */
	public void setTouxiang(String touxiang) {
		this.touxiang = touxiang;
	}
	/**
	 * 获取：头像
	 */
	public String getTouxiang() {
		return touxiang;
	}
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
