/**
 * @description 菜单
 * 每次初始化,更新菜单到localStorage,其它功能默认从localStorage读取
 */


export async function initMenus() {
  let menus = roleMenus
  addStatMenu(menus)
  localStorage.setItem('menus', JSON.stringify(menus))
}

// 添加新菜单
function addStatMenu(menus) {
  // 是否已经添加过
  let isInit = menus.some(roleMenu => roleMenu.isInit)
  if (isInit) {
    return
  }
  menus.forEach(roleMenu => {
    roleMenu.isInit = true
  })

  // 独立1 汇总到一个统计管理菜单
  let tableName_stat1 = ['yuyuejiuzhen','jiuzhenjilu','binglixinxi','orders']
  menus.forEach(roleMenu => {
    let menus_stat1 = []
    roleMenu.backMenu.forEach(menu => {
      let findItem = menu.child.find(item => tableName_stat1.includes(item.tableName))
      if (findItem) {
        menus_stat1.push({
          tableName: 'stat/' + findItem.tableName,
          menu: findItem.menu + '统计',
          icon: 'DataAnalysis',
        })
      }
    })

    roleMenu.backMenu.unshift({
      child: menus_stat1,
      menu: '统计管理',
      icon: 'DataAnalysis',
    })
  })




}

const roleMenus = [{"backMenu":[{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-medal","buttons":["新增","查看","修改","删除"],"menu":"宠物信息","menuJump":"列表","tableName":"chongwuxinxi"}],"menu":"宠物信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核","医师日预约量","首页统计","就诊","取消"],"appFrontIcon":"cuIcon-link","buttons":["查看","取消"],"menu":"预约就诊","menuJump":"列表","tableName":"yuyuejiuzhen"}],"menu":"预约就诊管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核"],"appFrontIcon":"cuIcon-similar","buttons":["查看"],"menu":"取消预约","menuJump":"列表","tableName":"quxiaoyuyue"}],"menu":"取消预约管理"},{"child":[{"allButtons":["新增","查看","修改","删除","支付","医师日收费统计","首页统计","添加病历"],"appFrontIcon":"cuIcon-attentionfavor","buttons":["查看","支付"],"menu":"就诊记录","menuJump":"列表","tableName":"jiuzhenjilu"}],"menu":"就诊记录管理"},{"child":[{"allButtons":["新增","查看","修改","删除","宠物病历统计","首页统计"],"appFrontIcon":"cuIcon-qrcode","buttons":["查看"],"menu":"病历信息","menuJump":"列表","tableName":"binglixinxi"}],"menu":"病历信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-favor","buttons":["查看"],"menu":"我的收藏","menuJump":"1","tableName":"storeup"}],"menu":"我的收藏管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-attentionfavor","buttons":["查看"],"menu":"我的评论","menuJump":"81","tableName":"storeup"}],"menu":"我的评论管理"}],"frontMenu":[{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论","私聊","预约"],"appFrontIcon":"cuIcon-taxi","buttons":["查看","私聊","预约"],"menu":"医师信息列表","menuJump":"列表","tableName":"yishixinxi"}],"menu":"医师信息模块"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论"],"appFrontIcon":"cuIcon-list","buttons":["查看"],"menu":"宠物药品列表","menuJump":"列表","tableName":"chongwuyaopin"}],"menu":"宠物药品模块"}],"hasBackLogin":"否","hasBackRegister":"否","hasFrontLogin":"是","hasFrontRegister":"是","roleName":"用户","tableName":"yonghu"},{"backMenu":[{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论","私聊","预约"],"appFrontIcon":"cuIcon-addressbook","buttons":["查看","修改"],"menu":"医师信息","menuJump":"列表","tableName":"yishixinxi"}],"menu":"医师信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核","医师日预约量","首页统计","就诊","取消"],"appFrontIcon":"cuIcon-link","buttons":["查看","审核","就诊","删除","医师日预约量","首页统计"],"menu":"预约就诊","menuJump":"列表","tableName":"yuyuejiuzhen"}],"menu":"预约就诊管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核"],"appFrontIcon":"cuIcon-similar","buttons":["查看","删除","审核"],"menu":"取消预约","menuJump":"列表","tableName":"quxiaoyuyue"}],"menu":"取消预约管理"},{"child":[{"allButtons":["新增","查看","修改","删除","支付","医师日收费统计","首页统计","添加病历"],"appFrontIcon":"cuIcon-attentionfavor","buttons":["查看","添加病历","医师日收费统计","首页统计"],"menu":"就诊记录","menuJump":"列表","tableName":"jiuzhenjilu"}],"menu":"就诊记录管理"},{"child":[{"allButtons":["新增","查看","修改","删除","宠物病历统计","首页统计"],"appFrontIcon":"cuIcon-qrcode","buttons":["查看","宠物病历统计","首页统计"],"menu":"病历信息","menuJump":"列表","tableName":"binglixinxi"}],"menu":"病历信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论"],"appFrontIcon":"cuIcon-pay","buttons":["查看"],"menu":"宠物药品","menuJump":"列表","tableName":"chongwuyaopin"}],"menu":"宠物药品管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核"],"appFrontIcon":"cuIcon-clothes","buttons":["新增","查看","删除"],"menu":"请假信息","menuJump":"列表","tableName":"qingjiaxinxi"}],"menu":"请假信息管理"}],"frontMenu":[{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论","私聊","预约"],"appFrontIcon":"cuIcon-taxi","buttons":["查看","私聊","预约"],"menu":"医师信息列表","menuJump":"列表","tableName":"yishixinxi"}],"menu":"医师信息模块"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论"],"appFrontIcon":"cuIcon-list","buttons":["查看"],"menu":"宠物药品列表","menuJump":"列表","tableName":"chongwuyaopin"}],"menu":"宠物药品模块"}],"hasBackLogin":"是","hasBackRegister":"是","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"医师","tableName":"yishi"},{"backMenu":[{"child":[{"allButtons":["新增","查看","修改","删除","私聊"],"appFrontIcon":"cuIcon-keyboard","buttons":["查看","修改","删除"],"menu":"用户","menuJump":"列表","tableName":"yonghu"}],"menu":"用户管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核","私聊"],"appFrontIcon":"cuIcon-goods","buttons":["查看","修改","删除","审核","排班信息"],"menu":"医师","menuJump":"列表","tableName":"yishi"}],"menu":"医师管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-skin","buttons":["新增","查看","修改","删除"],"menu":"宠物类型","menuJump":"列表","tableName":"chongwuleixing"}],"menu":"宠物类型管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-medal","buttons":["查看","修改","删除"],"menu":"宠物信息","menuJump":"列表","tableName":"chongwuxinxi"}],"menu":"宠物信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论","私聊","预约"],"appFrontIcon":"cuIcon-addressbook","buttons":["查看","修改","删除","查看评论","删除评论","新增"],"menu":"医师信息","menuJump":"列表","tableName":"yishixinxi"}],"menu":"医师信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核","医师日预约量","首页统计","就诊","取消"],"appFrontIcon":"cuIcon-link","buttons":["查看","修改","删除","审核","医师日预约量","首页统计"],"menu":"预约就诊","menuJump":"列表","tableName":"yuyuejiuzhen"}],"menu":"预约就诊管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核"],"appFrontIcon":"cuIcon-similar","buttons":["查看","修改","删除","审核"],"menu":"取消预约","menuJump":"列表","tableName":"quxiaoyuyue"}],"menu":"取消预约管理"},{"child":[{"allButtons":["新增","查看","修改","删除","支付","医师日收费统计","首页统计","添加病历"],"appFrontIcon":"cuIcon-attentionfavor","buttons":["查看","修改","删除","医师日收费统计","首页统计"],"menu":"就诊记录","menuJump":"列表","tableName":"jiuzhenjilu"}],"menu":"就诊记录管理"},{"child":[{"allButtons":["新增","查看","修改","删除","宠物病历统计","首页统计"],"appFrontIcon":"cuIcon-qrcode","buttons":["首页统计","宠物病历统计","删除","修改","查看"],"menu":"病历信息","menuJump":"列表","tableName":"binglixinxi"}],"menu":"病历信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-attentionfavor","buttons":["新增","查看","修改","删除"],"menu":"药品分类","menuJump":"列表","tableName":"yaopinfenlei"}],"menu":"药品分类管理"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论"],"appFrontIcon":"cuIcon-pay","buttons":["新增","查看","修改","删除","查看评论","删除评论"],"menu":"宠物药品","menuJump":"列表","tableName":"chongwuyaopin"}],"menu":"宠物药品管理"},{"child":[{"allButtons":["新增","查看","修改","删除","审核"],"appFrontIcon":"cuIcon-clothes","buttons":["查看","修改","删除","审核"],"menu":"请假信息","menuJump":"列表","tableName":"qingjiaxinxi"}],"menu":"请假信息管理"},{"child":[{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-service","buttons":["查看","删除"],"menu":"在线反馈","tableName":"chat"},{"allButtons":["新增","查看","修改","删除"],"appFrontIcon":"cuIcon-brand","buttons":["新增","查看","修改","删除"],"menu":"轮播图管理","tableName":"config/1"},{"allButtons":["查看","删除"],"appFrontIcon":"cuIcon-goods","buttons":["查看","删除"],"menu":"系统日志","tableName":"syslog"}],"menu":"系统管理"},{"child":[{"allButtons":["新增","查看","修改","删除","导出","日销量","月销量","季销量","年销量","品销量","类销量","日销额","月销额","季销额","年销额","品销额","类销额"],"appFrontIcon":"cuIcon-send","buttons":["查看"],"menu":"已取消订单","tableName":"orders/已取消"},{"allButtons":["新增","查看","修改","删除","导出","日销量","月销量","季销量","年销量","品销量","类销量","日销额","月销额","季销额","年销额","品销额","类销额","物流","退货审核"],"appFrontIcon":"cuIcon-paint","buttons":["查看","退货审核","首页统计","药品日销额统计","药品日销量统计"],"menu":"已完成订单","tableName":"orders/已完成"},{"allButtons":["新增","查看","修改","删除","导出","日销量","月销量","季销量","年销量","品销量","类销量","日销额","月销额","季销额","年销额","品销额","类销额","发货","物流","核销"],"appFrontIcon":"cuIcon-goods","buttons":["查看","核销"],"menu":"已支付订单","tableName":"orders/已支付"},{"allButtons":["新增","查看","修改","删除","导出","日销量","月销量","季销量","年销量","品销量","类销量","日销额","月销额","季销额","年销额","品销额","类销额"],"appFrontIcon":"cuIcon-clothes","buttons":["查看"],"menu":"未支付订单","tableName":"orders/未支付"},{"allButtons":["新增","查看","修改","删除","导出","日销量","月销量","季销量","年销量","品销量","类销量","日销额","月销额","季销额","年销额","品销额","类销额","物流"],"appFrontIcon":"cuIcon-news","buttons":["查看"],"menu":"已退款订单","tableName":"orders/已退款"}],"menu":"订单管理"}],"frontMenu":[{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论","私聊","预约"],"appFrontIcon":"cuIcon-taxi","buttons":["查看","私聊","预约"],"menu":"医师信息列表","menuJump":"列表","tableName":"yishixinxi"}],"menu":"医师信息模块"},{"child":[{"allButtons":["新增","查看","修改","删除","查看评论","删除评论"],"appFrontIcon":"cuIcon-list","buttons":["查看"],"menu":"宠物药品列表","menuJump":"列表","tableName":"chongwuyaopin"}],"menu":"宠物药品模块"}],"hasBackLogin":"是","hasBackRegister":"否","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"管理员","tableName":"users"}]
