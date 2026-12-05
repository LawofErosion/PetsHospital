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

import com.entity.ChongwuleixingEntity;
import com.entity.view.ChongwuleixingView;

import com.service.ChongwuleixingService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 宠物类型
 * 后端接口
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@RestController
@RequestMapping("/chongwuleixing")
public class ChongwuleixingController {
    @Autowired
    private ChongwuleixingService chongwuleixingService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ChongwuleixingEntity chongwuleixing,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ChongwuleixingEntity> ew = new EntityWrapper<ChongwuleixingEntity>();


        //查询结果
		PageUtils page = chongwuleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chongwuleixing), params), params));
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
    public R list(@RequestParam Map<String, Object> params,ChongwuleixingEntity chongwuleixing,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ChongwuleixingEntity> ew = new EntityWrapper<ChongwuleixingEntity>();

        //查询结果
		PageUtils page = chongwuleixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chongwuleixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ChongwuleixingEntity chongwuleixing){
       	EntityWrapper<ChongwuleixingEntity> ew = new EntityWrapper<ChongwuleixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( chongwuleixing, "chongwuleixing"));
        return R.ok().put("data", chongwuleixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ChongwuleixingEntity chongwuleixing){
        EntityWrapper< ChongwuleixingEntity> ew = new EntityWrapper< ChongwuleixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( chongwuleixing, "chongwuleixing"));
		ChongwuleixingView chongwuleixingView =  chongwuleixingService.selectView(ew);
		return R.ok("查询宠物类型成功").put("data", chongwuleixingView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ChongwuleixingEntity chongwuleixing = chongwuleixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(chongwuleixing,deSens);
        return R.ok().put("data", chongwuleixing);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ChongwuleixingEntity chongwuleixing = chongwuleixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(chongwuleixing,deSens);
        return R.ok().put("data", chongwuleixing);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增宠物类型")
    public R save(@RequestBody ChongwuleixingEntity chongwuleixing, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(chongwuleixingService.selectCount(new EntityWrapper<ChongwuleixingEntity>().eq("chongwuleixing", chongwuleixing.getChongwuleixing()))>0) {
            return R.error("宠物类型已存在");
        }
        //ValidatorUtils.validateEntity(chongwuleixing);
        chongwuleixingService.insert(chongwuleixing);
        return R.ok().put("data",chongwuleixing.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增宠物类型")
    @RequestMapping("/add")
    public R add(@RequestBody ChongwuleixingEntity chongwuleixing, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(chongwuleixingService.selectCount(new EntityWrapper<ChongwuleixingEntity>().eq("chongwuleixing", chongwuleixing.getChongwuleixing()))>0) {
            return R.error("宠物类型已存在");
        }
        //ValidatorUtils.validateEntity(chongwuleixing);
        chongwuleixingService.insert(chongwuleixing);
        return R.ok().put("data",chongwuleixing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改宠物类型")
    public R update(@RequestBody ChongwuleixingEntity chongwuleixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(chongwuleixing);
        //验证字段唯一性，否则返回错误信息
        if(chongwuleixingService.selectCount(new EntityWrapper<ChongwuleixingEntity>().ne("id", chongwuleixing.getId()).eq("chongwuleixing", chongwuleixing.getChongwuleixing()))>0) {
            return R.error("宠物类型已存在");
        }
        //全部更新
        chongwuleixingService.updateById(chongwuleixing);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除宠物类型")
    public R delete(@RequestBody Long[] ids){
        chongwuleixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
