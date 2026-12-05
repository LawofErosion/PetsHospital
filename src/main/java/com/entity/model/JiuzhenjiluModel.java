package com.entity.model;

import com.entity.JiuzhenjiluEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 就诊记录
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
public class JiuzhenjiluModel  implements Serializable {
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
	 * 看诊图片
	 */
	
	private String kanzhentupian;
		
	/**
	 * 诊断费用
	 */
	
	private Double zhenduanfeiyong;
		
	/**
	 * 就诊内容
	 */
	
	private String jiuzhenneirong;
		
	/**
	 * 诊疗计划
	 */
	
	private String zhenliaojihua;
		
	/**
	 * 用户账号
	 */
	
	private String yonghuzhanghao;
		
	/**
	 * 用户姓名
	 */
	
	private String yonghuxingming;
		
	/**
	 * 宠物昵称
	 */
	
	private String chongwunicheng;
		
	/**
	 * 电子处方
	 */
	
	private String dianzichufang;
		
	/**
	 * 药品说明
	 */
	
	private String yaopinshuoming;
		
	/**
	 * 用法说明
	 */
	
	private String yongfashuoming;
		
	/**
	 * 就诊日期
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date jiuzhenriqi;
		
	/**
	 * 是否支付
	 */
	
	private String ispay;
				
	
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
	 * 设置：看诊图片
	 */
	 
	public void setKanzhentupian(String kanzhentupian) {
		this.kanzhentupian = kanzhentupian;
	}
	
	/**
	 * 获取：看诊图片
	 */
	public String getKanzhentupian() {
		return kanzhentupian;
	}
				
	
	/**
	 * 设置：诊断费用
	 */
	 
	public void setZhenduanfeiyong(Double zhenduanfeiyong) {
		this.zhenduanfeiyong = zhenduanfeiyong;
	}
	
	/**
	 * 获取：诊断费用
	 */
	public Double getZhenduanfeiyong() {
		return zhenduanfeiyong;
	}
				
	
	/**
	 * 设置：就诊内容
	 */
	 
	public void setJiuzhenneirong(String jiuzhenneirong) {
		this.jiuzhenneirong = jiuzhenneirong;
	}
	
	/**
	 * 获取：就诊内容
	 */
	public String getJiuzhenneirong() {
		return jiuzhenneirong;
	}
				
	
	/**
	 * 设置：诊疗计划
	 */
	 
	public void setZhenliaojihua(String zhenliaojihua) {
		this.zhenliaojihua = zhenliaojihua;
	}
	
	/**
	 * 获取：诊疗计划
	 */
	public String getZhenliaojihua() {
		return zhenliaojihua;
	}
				
	
	/**
	 * 设置：用户账号
	 */
	 
	public void setYonghuzhanghao(String yonghuzhanghao) {
		this.yonghuzhanghao = yonghuzhanghao;
	}
	
	/**
	 * 获取：用户账号
	 */
	public String getYonghuzhanghao() {
		return yonghuzhanghao;
	}
				
	
	/**
	 * 设置：用户姓名
	 */
	 
	public void setYonghuxingming(String yonghuxingming) {
		this.yonghuxingming = yonghuxingming;
	}
	
	/**
	 * 获取：用户姓名
	 */
	public String getYonghuxingming() {
		return yonghuxingming;
	}
				
	
	/**
	 * 设置：宠物昵称
	 */
	 
	public void setChongwunicheng(String chongwunicheng) {
		this.chongwunicheng = chongwunicheng;
	}
	
	/**
	 * 获取：宠物昵称
	 */
	public String getChongwunicheng() {
		return chongwunicheng;
	}
				
	
	/**
	 * 设置：电子处方
	 */
	 
	public void setDianzichufang(String dianzichufang) {
		this.dianzichufang = dianzichufang;
	}
	
	/**
	 * 获取：电子处方
	 */
	public String getDianzichufang() {
		return dianzichufang;
	}
				
	
	/**
	 * 设置：药品说明
	 */
	 
	public void setYaopinshuoming(String yaopinshuoming) {
		this.yaopinshuoming = yaopinshuoming;
	}
	
	/**
	 * 获取：药品说明
	 */
	public String getYaopinshuoming() {
		return yaopinshuoming;
	}
				
	
	/**
	 * 设置：用法说明
	 */
	 
	public void setYongfashuoming(String yongfashuoming) {
		this.yongfashuoming = yongfashuoming;
	}
	
	/**
	 * 获取：用法说明
	 */
	public String getYongfashuoming() {
		return yongfashuoming;
	}
				
	
	/**
	 * 设置：就诊日期
	 */
	 
	public void setJiuzhenriqi(Date jiuzhenriqi) {
		this.jiuzhenriqi = jiuzhenriqi;
	}
	
	/**
	 * 获取：就诊日期
	 */
	public Date getJiuzhenriqi() {
		return jiuzhenriqi;
	}
				
	
	/**
	 * 设置：是否支付
	 */
	 
	public void setIspay(String ispay) {
		this.ispay = ispay;
	}
	
	/**
	 * 获取：是否支付
	 */
	public String getIspay() {
		return ispay;
	}
			
}
