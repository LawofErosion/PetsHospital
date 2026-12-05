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

import com.entity.YishixinxiEntity;
import com.entity.view.YishixinxiView;

import com.service.YishixinxiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;
import com.service.StoreupService;
import com.entity.StoreupEntity;

/**
 * 医师信息
 * 后端接口
 * @author 
 * @email 
 * @date 2026-01-24 13:12:38
 */
@RestController
@RequestMapping("/yishixinxi")
public class YishixinxiController {
    @Autowired
    private YishixinxiService yishixinxiService;

    @Autowired
    private StoreupService storeupService;









    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YishixinxiEntity yishixinxi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yishi")) {
			yishixinxi.setYishenggonghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<YishixinxiEntity> ew = new EntityWrapper<YishixinxiEntity>();


        //查询结果
		PageUtils page = yishixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yishixinxi), params), params));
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
    public R list(@RequestParam Map<String, Object> params,YishixinxiEntity yishixinxi,
                @RequestParam(required = false) Double reduciblenumstart,
                @RequestParam(required = false) Double reduciblenumend,
                @RequestParam(required = false) Double onshelvesstart,
                @RequestParam(required = false) Double onshelvesend,
                @RequestParam(required = false) Double clicknumstart,
                @RequestParam(required = false) Double clicknumend,
                @RequestParam(required = false) Double discussnumstart,
                @RequestParam(required = false) Double discussnumend,
                @RequestParam(required = false) Double storeupnumstart,
                @RequestParam(required = false) Double storeupnumend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<YishixinxiEntity> ew = new EntityWrapper<YishixinxiEntity>();
        if(reduciblenumstart!=null) ew.ge("reduciblenum", reduciblenumstart);
        if(reduciblenumend!=null) ew.le("reduciblenum", reduciblenumend);
        if(onshelvesstart!=null) ew.ge("onshelves", onshelvesstart);
        if(onshelvesend!=null) ew.le("onshelves", onshelvesend);
        if(clicknumstart!=null) ew.ge("clicknum", clicknumstart);
        if(clicknumend!=null) ew.le("clicknum", clicknumend);
        if(discussnumstart!=null) ew.ge("discussnum", discussnumstart);
        if(discussnumend!=null) ew.le("discussnum", discussnumend);
        if(storeupnumstart!=null) ew.ge("storeupnum", storeupnumstart);
        if(storeupnumend!=null) ew.le("storeupnum", storeupnumend);

        //查询结果
		PageUtils page = yishixinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yishixinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YishixinxiEntity yishixinxi){
       	EntityWrapper<YishixinxiEntity> ew = new EntityWrapper<YishixinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yishixinxi, "yishixinxi"));
        return R.ok().put("data", yishixinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YishixinxiEntity yishixinxi){
        EntityWrapper< YishixinxiEntity> ew = new EntityWrapper< YishixinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yishixinxi, "yishixinxi"));
		YishixinxiView yishixinxiView =  yishixinxiService.selectView(ew);
		return R.ok("查询医师信息成功").put("data", yishixinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YishixinxiEntity yishixinxi = yishixinxiService.selectById(id);
        if(null==yishixinxi.getClicknum()){
            yishixinxi.setClicknum(0);
        }
		yishixinxi.setClicknum(yishixinxi.getClicknum()+1);
		yishixinxiService.updateById(yishixinxi);
        yishixinxi = yishixinxiService.selectView(new EntityWrapper<YishixinxiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yishixinxi,deSens);
        return R.ok().put("data", yishixinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YishixinxiEntity yishixinxi = yishixinxiService.selectById(id);
        if(null==yishixinxi.getClicknum()){
            yishixinxi.setClicknum(0);
        }
		yishixinxi.setClicknum(yishixinxi.getClicknum()+1);
		yishixinxiService.updateById(yishixinxi);
        yishixinxi = yishixinxiService.selectView(new EntityWrapper<YishixinxiEntity>().eq("id", id));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(yishixinxi,deSens);
        return R.ok().put("data", yishixinxi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增医师信息")
    public R save(@RequestBody YishixinxiEntity yishixinxi, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(yishixinxiService.selectCount(new EntityWrapper<YishixinxiEntity>().eq("yishenggonghao", yishixinxi.getYishenggonghao()))>0) {
            return R.error("医生工号已存在");
        }
        //ValidatorUtils.validateEntity(yishixinxi);
        yishixinxiService.insert(yishixinxi);
        return R.ok().put("data",yishixinxi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增医师信息")
    @RequestMapping("/add")
    public R add(@RequestBody YishixinxiEntity yishixinxi, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(yishixinxiService.selectCount(new EntityWrapper<YishixinxiEntity>().eq("yishenggonghao", yishixinxi.getYishenggonghao()))>0) {
            return R.error("医生工号已存在");
        }
        //ValidatorUtils.validateEntity(yishixinxi);
        yishixinxiService.insert(yishixinxi);
        return R.ok().put("data",yishixinxi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改医师信息")
    public R update(@RequestBody YishixinxiEntity yishixinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yishixinxi);
        //验证字段唯一性，否则返回错误信息
        if(yishixinxiService.selectCount(new EntityWrapper<YishixinxiEntity>().ne("id", yishixinxi.getId()).eq("yishenggonghao", yishixinxi.getYishenggonghao()))>0) {
            return R.error("医生工号已存在");
        }
        //全部更新
        yishixinxiService.updateById(yishixinxi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除医师信息")
    public R delete(@RequestBody Long[] ids){
        yishixinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
