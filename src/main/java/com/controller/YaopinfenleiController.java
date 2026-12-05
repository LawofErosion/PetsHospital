package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.utils.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;
import com.annotation.SysLog;

import com.entity.YaopinfenleiEntity;
import com.entity.view.YaopinfenleiView;

import com.service.YaopinfenleiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 药品分类
 * 后端接口
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@RestController
@RequestMapping("/yaopinfenlei")
public class YaopinfenleiController {
    @Autowired
    private YaopinfenleiService yaopinfenleiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YaopinfenleiEntity yaopinfenlei,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<YaopinfenleiEntity> ew = new EntityWrapper<YaopinfenleiEntity>();


        //查询结果
		PageUtils page = yaopinfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yaopinfenlei), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YaopinfenleiEntity yaopinfenlei,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<YaopinfenleiEntity> ew = new EntityWrapper<YaopinfenleiEntity>();

        //查询结果
		PageUtils page = yaopinfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yaopinfenlei), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YaopinfenleiEntity yaopinfenlei){
       	EntityWrapper<YaopinfenleiEntity> ew = new EntityWrapper<YaopinfenleiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yaopinfenlei, "yaopinfenlei"));
        return R.ok().put("data", yaopinfenleiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YaopinfenleiEntity yaopinfenlei){
        EntityWrapper< YaopinfenleiEntity> ew = new EntityWrapper< YaopinfenleiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yaopinfenlei, "yaopinfenlei"));
		YaopinfenleiView yaopinfenleiView =  yaopinfenleiService.selectView(ew);
		return R.ok("查询药品分类成功").put("data", yaopinfenleiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YaopinfenleiEntity yaopinfenlei = yaopinfenleiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yaopinfenlei,deSens);
        return R.ok().put("data", yaopinfenlei);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YaopinfenleiEntity yaopinfenlei = yaopinfenleiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yaopinfenlei,deSens);
        return R.ok().put("data", yaopinfenlei);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增药品分类")
    public R save(@RequestBody YaopinfenleiEntity yaopinfenlei, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(yaopinfenleiService.selectCount(new EntityWrapper<YaopinfenleiEntity>().eq("yaopinfenlei", yaopinfenlei.getYaopinfenlei()))>0) {
            return R.error("药品分类已存在");
        }
        //ValidatorUtils.validateEntity(yaopinfenlei);
        yaopinfenleiService.insert(yaopinfenlei);
        return R.ok().put("data",yaopinfenlei.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增药品分类")
    @RequestMapping("/add")
    public R add(@RequestBody YaopinfenleiEntity yaopinfenlei, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(yaopinfenleiService.selectCount(new EntityWrapper<YaopinfenleiEntity>().eq("yaopinfenlei", yaopinfenlei.getYaopinfenlei()))>0) {
            return R.error("药品分类已存在");
        }
        //ValidatorUtils.validateEntity(yaopinfenlei);
        yaopinfenleiService.insert(yaopinfenlei);
        return R.ok().put("data",yaopinfenlei.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改药品分类")
    public R update(@RequestBody YaopinfenleiEntity yaopinfenlei, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yaopinfenlei);
        //验证字段唯一性，否则返回错误信息
        if(yaopinfenleiService.selectCount(new EntityWrapper<YaopinfenleiEntity>().ne("id", yaopinfenlei.getId()).eq("yaopinfenlei", yaopinfenlei.getYaopinfenlei()))>0) {
            return R.error("药品分类已存在");
        }
        //全部更新
        yaopinfenleiService.updateById(yaopinfenlei);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除药品分类")
    public R delete(@RequestBody Long[] ids){
        yaopinfenleiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
