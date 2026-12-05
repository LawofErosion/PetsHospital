-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: petshospital
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `petshospital`
--

/*!40000 DROP DATABASE IF EXISTS `petshospital`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `petshospital` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `petshospital`;

--
-- Table structure for table `binglixinxi`
--

DROP TABLE IF EXISTS `binglixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `binglixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `binglibianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '病例编号',
  `yishenggonghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `chongwunicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物昵称',
  `binglifengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '病历封面',
  `zhenduan` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '诊断',
  `zhiliaofangan` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '治疗方案',
  `yizhu` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '医嘱',
  `dianzibingli` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '电子病历',
  `jianchabaogao` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '检查报告',
  `dengjishijian` datetime DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `binglibianhao` (`binglibianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='病历信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `binglixinxi`
--

LOCK TABLES `binglixinxi` WRITE;
/*!40000 ALTER TABLE `binglixinxi` DISABLE KEYS */;
INSERT INTO `binglixinxi` VALUES (1,'2026-01-24 05:12:46','1111111111','104','赵伟','007','欧阳晨','小黑','upload/binglixinxi_狗狗过敏性皮炎治疗案例1.jpg,upload/binglixinxi_狗狗过敏性皮炎治疗案例2.jpg,upload/binglixinxi_狗狗过敏性皮炎治疗案例3.jpg','过敏性皮炎（花粉过敏）','1.口服抗组胺药（氯雷他定，按体重给药，每日1次）2.外用糖皮质激素药膏（涂抹患处，每日1次）3.每周药浴1次（抗过敏香波）4.避免接触花粉，外出后清洁体表','1.口服抗组胺药（氯雷他定，按体重给药，每日1次）2.外用糖皮质激素药膏（涂抹患处，每日1次）3.每周药浴1次（抗过敏香波）4.避免接触花粉，外出后清洁体表','','','2026-01-24 13:12:46'),(2,'2026-01-24 05:12:46','2222222222','101','李娜与','003','赵阳','豆豆','upload/binglixinxi_猫咪口炎治疗案例1.jpg,upload/binglixinxi_猫咪口炎治疗案例2.jpg,upload/binglixinxi_猫咪口炎治疗案例3.jpg','慢性溃疡性口炎','1.口腔冲洗（氯己定溶液，每日2次）2.口服抗生素（阿莫西林克拉维酸钾，12.5mg/kg，每日2次）3.口服抗炎药（泼尼松，按体重递减给药）4.喂食软烂处方粮，补充维生素B2','1.口腔冲洗（氯己定溶液，每日2次）2.口服抗生素（阿莫西林克拉维酸钾，12.5mg/kg，每日2次）3.口服抗炎药（泼尼松，按体重递减给药）4.喂食软烂处方粮，补充维生素B2','','','2026-01-24 13:12:46'),(3,'2026-01-24 05:12:46','3333333333','102','李娜','005','林小雨','圆圆','upload/binglixinxi_狗狗髋关节发育不良治疗案例1.jpg,upload/binglixinxi_狗狗髋关节发育不良治疗案例2.jpg,upload/binglixinxi_狗狗髋关节发育不良治疗案例3.jpg','髋关节发育不良（中度）','1.口服软骨素+葡萄糖胺（按体重给药，每日1次）2.口服非甾体抗炎药（疼痛时使用，按剂量给药）3.物理治疗（针灸+按摩，每周2次）4.控制体重，避免剧烈运动，使用防滑垫','1.口服软骨素+葡萄糖胺（按体重给药，每日1次）2.口服非甾体抗炎药（疼痛时使用，按剂量给药）3.物理治疗（针灸+按摩，每周2次）4.控制体重，避免剧烈运动，使用防滑垫','','','2026-01-24 13:12:46'),(4,'2026-01-24 05:12:46','4444444444','108','陈明','008','李思远','多多','upload/binglixinxi_猫咪泌尿系统感染治疗案例1.jpg,upload/binglixinxi_猫咪泌尿系统感染治疗案例2.jpg,upload/binglixinxi_猫咪泌尿系统感染治疗案例3.jpg','下泌尿道综合征（细菌感染）','1.口服阿莫西林克拉维酸钾（12.5mg/kg，每日2次，连服7天）2.皮下注射生理盐水50ml/次（每日1次，补充体液）3.喂食处方泌尿猫粮4.增加饮水量（湿粮+饮水喷泉）','1.口服阿莫西林克拉维酸钾（12.5mg/kg，每日2次，连服7天）2.皮下注射生理盐水50ml/次（每日1次，补充体液）3.喂食处方泌尿猫粮4.增加饮水量（湿粮+饮水喷泉）','','','2026-01-24 13:12:46'),(5,'2026-01-24 05:12:46','5555555555','105','孙俪','006','朱琳','京京','upload/binglixinxi_猫咪应激性膀胱炎治疗案例1.jpg,upload/binglixinxi_猫咪应激性膀胱炎治疗案例2.jpg,upload/binglixinxi_猫咪应激性膀胱炎治疗案例3.jpg','应激性膀胱炎','1.口服氟哌酸（5mg/kg，每日2次，连服5天）2.口服镇静抗应激药物（按体重给药，每日1次）3.环境安抚（安静环境+熟悉猫砂盆）4.喂食湿粮，增加饮水量，补充蔓越莓提取物','1.口服氟哌酸（5mg/kg，每日2次，连服5天）2.口服镇静抗应激药物（按体重给药，每日1次）3.环境安抚（安静环境+熟悉猫砂盆）4.喂食湿粮，增加饮水量，补充蔓越莓提取物','','','2026-01-24 13:12:46'),(6,'2026-01-24 05:12:46','6666666666','103','王静','002','王若曦','奶糖','upload/binglixinxi_猫咪哮喘治疗案例1.jpg,upload/binglixinxi_猫咪哮喘治疗案例2.jpg,upload/binglixinxi_猫咪哮喘治疗案例3.jpg','过敏性哮喘','1.雾化治疗（布地奈德混悬液，每日2次，每次15分钟）2.口服氨茶碱（5mg/kg，每日2次）3.避免接触过敏原（粉尘、香水、猫毛）4.保持室内通风，定期清洁猫窝','1.雾化治疗（布地奈德混悬液，每日2次，每次15分钟）2.口服氨茶碱（5mg/kg，每日2次）3.避免接触过敏原（粉尘、香水、猫毛）4.保持室内通风，定期清洁猫窝','','','2026-01-24 13:12:46'),(7,'2026-01-24 05:12:46','7777777777','106','刘洋','001','张嘉怡','来福','upload/binglixinxi_狗狗消化不良治疗案例1.jpg,upload/binglixinxi_狗狗消化不良治疗案例2.jpg,upload/binglixinxi_狗狗消化不良治疗案例3.jpg','消化不良（暴饮暴食诱发）','1.口服乳酶生片（0.3g/次，每日3次）2.口服健胃消食口服液（按体重给药，每日2次）3.禁食6小时后，喂食少量易消化食物（白粥+鸡胸肉）4.定时定量喂食，避免过量进食','1.口服乳酶生片（0.3g/次，每日3次）2.口服健胃消食口服液（按体重给药，每日2次）3.禁食6小时后，喂食少量易消化食物（白粥+鸡胸肉）4.定时定量喂食，避免过量进食','','','2026-01-24 13:12:46'),(8,'2026-01-24 05:12:46','8888888888','107','张雨','004','徐婷','布丁','upload/binglixinxi_猫咪角膜炎治疗案例1.jpg,upload/binglixinxi_猫咪角膜炎治疗案例2.jpg,upload/binglixinxi_猫咪角膜炎治疗案例3.jpg','细菌性角膜炎','1.外用左氧氟沙星滴眼液（每日6次，每次1滴）2.外用重组牛碱性成纤维细胞生长因子滴眼液（每日4次）3.口服抗生素（头孢克肟，5mg/kg，每日2次）4.佩戴伊丽莎白圈，避免抓挠眼部','1.外用左氧氟沙星滴眼液（每日6次，每次1滴）2.外用重组牛碱性成纤维细胞生长因子滴眼液（每日4次）3.口服抗生素（头孢克肟，5mg/kg，每日2次）4.佩戴伊丽莎白圈，避免抓挠眼部','','','2026-01-24 13:12:46');
/*!40000 ALTER TABLE `binglixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'chongwuyaopin' COMMENT '商品表名',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `buynumber` int(11) NOT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `goodtype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`),
  KEY `price` (`price`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`price`) REFERENCES `chongwuyaopin` (`price`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chargerecord`
--

DROP TABLE IF EXISTS `chargerecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chargerecord` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色',
  `amount` double NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='充值记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chargerecord`
--

LOCK TABLES `chargerecord` WRITE;
/*!40000 ALTER TABLE `chargerecord` DISABLE KEYS */;
INSERT INTO `chargerecord` VALUES (1,'2026-01-24 05:12:47',1,'用户名1','角色1',1),(2,'2026-01-24 05:12:47',2,'用户名2','角色2',2),(3,'2026-01-24 05:12:47',3,'用户名3','角色3',3),(4,'2026-01-24 05:12:47',4,'用户名4','角色4',4),(5,'2026-01-24 05:12:47',5,'用户名5','角色5',5),(6,'2026-01-24 05:12:47',6,'用户名6','角色6',6),(7,'2026-01-24 05:12:47',7,'用户名7','角色7',7),(8,'2026-01-24 05:12:47',8,'用户名8','角色8',8);
/*!40000 ALTER TABLE `chargerecord` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COLLATE utf8mb4_unicode_ci COMMENT '提问',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `isread` int(11) DEFAULT '0' COMMENT '已读/未读(1:已读,0:未读)',
  `uname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `uimage` longtext COLLATE utf8mb4_unicode_ci COMMENT '用户头像',
  `type` int(11) DEFAULT '1' COMMENT '内容类型(1:文本,2:图片,3:视频,4:文件,5:表情)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='在线反馈';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (1,'2026-01-24 05:12:47',1,1,'提问1','回复1',1,1,'用户名1','upload/chat_uimage1.jpg,upload/chat_uimage2.jpg,upload/chat_uimage3.jpg',1),(2,'2026-01-24 05:12:47',2,2,'提问2','回复2',2,2,'用户名2','upload/chat_uimage2.jpg,upload/chat_uimage3.jpg,upload/chat_uimage4.jpg',2),(3,'2026-01-24 05:12:47',3,3,'提问3','回复3',3,3,'用户名3','upload/chat_uimage3.jpg,upload/chat_uimage4.jpg,upload/chat_uimage5.jpg',3),(4,'2026-01-24 05:12:47',4,4,'提问4','回复4',4,4,'用户名4','upload/chat_uimage4.jpg,upload/chat_uimage5.jpg,upload/chat_uimage6.jpg',4),(5,'2026-01-24 05:12:47',5,5,'提问5','回复5',5,5,'用户名5','upload/chat_uimage5.jpg,upload/chat_uimage6.jpg,upload/chat_uimage7.jpg',5),(6,'2026-01-24 05:12:47',6,6,'提问6','回复6',6,6,'用户名6','upload/chat_uimage6.jpg,upload/chat_uimage7.jpg,upload/chat_uimage8.jpg',6),(7,'2026-01-24 05:12:47',7,7,'提问7','回复7',7,7,'用户名7','upload/chat_uimage7.jpg,upload/chat_uimage8.jpg,upload/chat_uimage1.jpg',7),(8,'2026-01-24 05:12:47',8,8,'提问8','回复8',8,8,'用户名8','upload/chat_uimage8.jpg,upload/chat_uimage1.jpg,upload/chat_uimage2.jpg',8);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chatmessage`
--

DROP TABLE IF EXISTS `chatmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chatmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `content` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `format` int(11) DEFAULT NULL COMMENT '格式(1:文字，2:图片)',
  `isread` int(11) DEFAULT '0' COMMENT '消息已读(0:未读，1:已读)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='消息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chatmessage`
--

LOCK TABLES `chatmessage` WRITE;
/*!40000 ALTER TABLE `chatmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `chatmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwuleixing`
--

DROP TABLE IF EXISTS `chongwuleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwuleixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `chongwuleixing` (`chongwuleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwuleixing`
--

LOCK TABLES `chongwuleixing` WRITE;
/*!40000 ALTER TABLE `chongwuleixing` DISABLE KEYS */;
INSERT INTO `chongwuleixing` VALUES (1,'2026-01-24 05:12:46','龟'),(2,'2026-01-24 05:12:46','松鼠'),(3,'2026-01-24 05:12:46','兔子'),(4,'2026-01-24 05:12:46','猫'),(5,'2026-01-24 05:12:46','鹦鹉'),(6,'2026-01-24 05:12:46','狗'),(7,'2026-01-24 05:12:46','宠物类型7'),(8,'2026-01-24 05:12:46','宠物类型8');
/*!40000 ALTER TABLE `chongwuleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwuxinxi`
--

DROP TABLE IF EXISTS `chongwuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwunicheng` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物昵称',
  `chongwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物图片',
  `chongwuleixing` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '宠物类型',
  `pinzhong` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '品种',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '性别',
  `nianling` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `tizhongkg` double DEFAULT NULL COMMENT '体重kg',
  `xixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '习性',
  `yimiaojilu` longtext COLLATE utf8mb4_unicode_ci COMMENT '疫苗记录',
  `chongwuxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物详情',
  `guowangbingshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '过往病史',
  `shifoujueyu` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '是否绝育',
  `faburiqi` date DEFAULT NULL COMMENT '发布日期',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwuxinxi`
--

LOCK TABLES `chongwuxinxi` WRITE;
/*!40000 ALTER TABLE `chongwuxinxi` DISABLE KEYS */;
INSERT INTO `chongwuxinxi` VALUES (1,'2026-01-24 05:12:46','胖胖','upload/chongwuxinxi_胖胖1.jpg,upload/chongwuxinxi_胖胖2.jpg,upload/chongwuxinxi_胖胖3.jpg','龟','巴西龟','公','5',0.6,'慵懒温顺喜暖怕寒行动缓慢','2024-02接种犬二联2024-08加强','原产泰国需多陪伴避免长期独处对温度敏感寿命12-15年叫声响亮','便秘','是','2026-01-24','007','欧阳晨',1),(2,'2026-01-24 05:12:46','跳跳','upload/chongwuxinxi_跳跳1.jpg,upload/chongwuxinxi_跳跳2.jpg,upload/chongwuxinxi_跳跳3.jpg','松鼠','魔王松鼠','母','1',0.3,'活泼好动警惕性高擅长攀爬','2024-03接种猫三联2024-09加强','原产荷兰适合室内饲养以提摩西草为主食寿命8-12年需定期清理兔笼','消化不良','是','2026-01-24','003','赵阳',2),(3,'2026-01-24 05:12:46','灰灰','upload/chongwuxinxi_灰灰1.jpg,upload/chongwuxinxi_灰灰2.jpg,upload/chongwuxinxi_灰灰3.jpg','兔子','安哥拉兔','公','2',3,'温顺慵懒爱干净喜欢被抚摸','2024-03接种兔瘟疫苗2024-09加强','原产荷兰怕冷体重0.9-1.5kg需提供磨牙棒寿命7-10年以提摩西草为主食','呼吸道轻微感染','是','2026-01-24','005','林小雨',3),(4,'2026-01-24 05:12:46','黑豹','upload/chongwuxinxi_黑豹1.jpg,upload/chongwuxinxi_黑豹2.jpg,upload/chongwuxinxi_黑豹3.jpg','猫','孟买猫','母','2',4.5,'高冷独立聪明机敏警惕性高','2024-04接种犬二联2024-10加强','原产法国适合城市饲养每4-6周修剪造型每日需半小时运动量','轻微外伤','是','2026-01-24','008','李思远',4),(5,'2026-01-24 05:12:46','煤球','upload/chongwuxinxi_煤球1.jpg,upload/chongwuxinxi_煤球2.jpg,upload/chongwuxinxi_煤球3.jpg','猫','英短黑猫','母','1',3,'温顺粘人贪吃嗜睡喜欢撒娇','2024-03接种犬二联2024-09加强','中国本土品种体重3-5kg适合新手寿命6-8年喂食提摩西草和兔粮','干眼症','是','2026-01-24','006','朱琳',5),(6,'2026-01-24 05:12:46','小白','upload/chongwuxinxi_小白1.jpg,upload/chongwuxinxi_小白2.jpg,upload/chongwuxinxi_小白3.jpg','兔子','垂耳兔','母','1',2.5,'胆小温顺爱干净喜欢安静','2024-01接种龙猫疫苗2024-07加强','原产英国适合家庭伴侣犬每日需1-2小时运动量幼犬45日龄接种疫苗','轻微肥胖','是','2026-01-24','002','王若曦',6),(7,'2026-01-24 05:12:46','橙橙','upload/chongwuxinxi_橙橙1.jpg,upload/chongwuxinxi_橙橙2.jpg,upload/chongwuxinxi_橙橙3.jpg','鹦鹉','玄凤鹦鹉','公','1',0.04,'胆小敏感喜欢鸣叫亲人粘人','2024-02接种犬四联2024-08加强','原产俄罗斯适合大空间饲养每日需2小时运动量换毛季需每日梳理毛发','腹泻','是','2026-01-24','001','张嘉怡',7),(8,'2026-01-24 05:12:46','金刚','upload/chongwuxinxi_金刚1.jpg,upload/chongwuxinxi_金刚2.jpg,upload/chongwuxinxi_金刚3.jpg','狗','德牧犬','公','4',35,'忠诚护主警惕性高服从性强','2024-02接种犬四联2024-08加强','原产英国适合公寓饲养体重建议4-6kg每日喂食50-80g猫粮','跳蚤感染','是','2026-01-24','004','徐婷',8);
/*!40000 ALTER TABLE `chongwuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chongwuyaopin`
--

DROP TABLE IF EXISTS `chongwuyaopin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chongwuyaopin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yaopinbianhao` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品编号',
  `yaopinmingcheng` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品名称',
  `yaopinfenlei` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品分类',
  `yaopintupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '药品图片',
  `yaopinguige` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品规格',
  `shengchanchangjia` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '生产厂家',
  `yongyaofangshi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用药方式',
  `yaopinxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '药品详情',
  `onelimittimes` int(11) DEFAULT '-1' COMMENT '单限',
  `alllimittimes` int(11) DEFAULT '-1' COMMENT '库存',
  `price` double NOT NULL DEFAULT '0' COMMENT '价格',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `onshelves` int(11) DEFAULT '1' COMMENT '是否上架',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yaopinbianhao` (`yaopinbianhao`),
  KEY `chongwuyaopin_price` (`price`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物药品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chongwuyaopin`
--

LOCK TABLES `chongwuyaopin` WRITE;
/*!40000 ALTER TABLE `chongwuyaopin` DISABLE KEYS */;
INSERT INTO `chongwuyaopin` VALUES (1,'2026-01-24 05:12:46','H1015','猫瘟热灭活疫苗','疫苗','upload/chongwuyaopin_猫瘟热灭活疫苗1.jpg,upload/chongwuyaopin_猫瘟热灭活疫苗2.jpg,upload/chongwuyaopin_猫瘟热灭活疫苗3.jpg','1ml/支','青岛易邦生物工程有限公司','皮下注射，由兽医操作','用于预防猫咪猫瘟热病毒感染，幼猫8周龄首次接种，间隔3-4周加强一次，成年猫每年加强免疫一次',1,32,23,'2026-01-24 13:12:46',0,1,1),(2,'2026-01-24 05:12:46','G1013','拜宠清体内驱虫片','体内驱虫药','upload/chongwuyaopin_拜宠清体内驱虫片1.jpg,upload/chongwuyaopin_拜宠清体内驱虫片2.jpg,upload/chongwuyaopin_拜宠清体内驱虫片3.jpg','0.2g/片（适用于2-10kg犬）','德国拜耳动物保健有限公司','口服，空腹或随少量食物喂食','针对犬只蛔虫、钩虫、绦虫等体内寄生虫，幼犬6周龄即可使用，每3个月驱虫一次，服药后若出现轻微呕吐属正常反应',2,39,8,'2026-01-24 13:12:46',0,1,2),(3,'2026-01-24 05:12:46','A1001','宠物专用碘伏','消毒药','upload/chongwuyaopin_宠物专用碘伏1.jpg,upload/chongwuyaopin_宠物专用碘伏2.jpg,upload/chongwuyaopin_宠物专用碘伏3.jpg','60ml/瓶','浙江海正动物保健品有限公司','外用，直接涂抹或用棉签蘸取擦拭','用于犬猫伤口、黏膜消毒，如抓伤、咬伤、术后消毒，刺激性小，比酒精更适合宠物，开封后需密封保存',3,92,26,'2026-01-24 13:12:46',0,1,3),(4,'2026-01-24 05:12:46','F1011','大宠爱体外驱虫滴剂','体外驱虫药','upload/chongwuyaopin_大宠爱体外驱虫滴剂1.jpg,upload/chongwuyaopin_大宠爱体外驱虫滴剂2.jpg,upload/chongwuyaopin_大宠爱体外驱虫滴剂3.jpg','1ml/支（适用于4-10kg猫）','美国硕腾动物保健品公司','外用，滴于猫咪后颈部皮肤','驱杀跳蚤、耳螨、疥螨及蛔虫、钩虫，内外同驱，无需单独体内驱虫，幼猫6周龄以上可使用，使用后避免猫咪舔舐',4,64,7,'2026-01-24 13:12:46',0,1,4),(5,'2026-01-24 05:12:46','J1017','宠物用布洛芬混悬液','止痛药','upload/chongwuyaopin_宠物用布洛芬混悬液1.jpg,upload/chongwuyaopin_宠物用布洛芬混悬液2.jpg,upload/chongwuyaopin_宠物用布洛芬混悬液3.jpg','100ml:2g','西安杨森动物保健品有限公司','口服，按体重精准服用，每日2次','用于犬猫术后疼痛、关节炎、发热，缓解疼痛和退烧，不可用于猫（猫代谢困难），严格控制剂量避免中毒',5,53,2,'2026-01-24 13:12:46',0,1,5),(6,'2026-01-24 05:12:46','C1005','宠物益生菌粉','肠胃调理药','upload/chongwuyaopin_宠物益生菌粉1.jpg,upload/chongwuyaopin_宠物益生菌粉2.jpg,upload/chongwuyaopin_宠物益生菌粉3.jpg','1g/袋','山东鲁抗动物药业有限公司','口服，混入食物或温水中','含双歧杆菌、乳酸菌等活菌，改善犬猫消化不良、食欲不振、便秘腹泻，幼宠、孕宠均可安全使用，长期服用可增强肠道免疫力',6,72,4,'2026-01-24 13:12:46',0,1,6),(7,'2026-01-24 05:12:46','B1003','宠物用葡萄糖注射液','能量补充药','upload/chongwuyaopin_宠物用葡萄糖注射液1.jpg,upload/chongwuyaopin_宠物用葡萄糖注射液2.jpg,upload/chongwuyaopin_宠物用葡萄糖注射液3.jpg','250ml:12.5g','安徽丰原动物药业有限公司','静脉注射或口服，由兽医操作','适用于犬猫低血糖、脱水、虚弱、术后恢复，可快速补充能量和水分，口服时需稀释，不可过量使用',7,78,9,'2026-01-24 13:12:46',0,1,7),(8,'2026-01-24 05:12:46','D1007','蒙脱石散（宠物专用）','肠胃药','upload/chongwuyaopin_蒙脱石散（宠物专用）1.jpg,upload/chongwuyaopin_蒙脱石散（宠物专用）2.jpg,upload/chongwuyaopin_蒙脱石散（宠物专用）3.jpg','3g/袋','南京仕必得动物药业有限公司','口服，用温水冲调后喂食','用于犬猫急慢性腹泻、肠炎，可吸附肠道内毒素和病菌，缓解腹泻症状，腹泻停止后需立即停药，避免便秘',8,25,18,'2026-01-24 13:12:46',0,1,8);
/*!40000 ALTER TABLE `chongwuyaopin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(200) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  `type` int(11) DEFAULT NULL COMMENT '参数类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL,1),(2,'picture2','upload/picture2.jpg',NULL,1),(3,'picture3','upload/picture3.jpg',NULL,1),(11,'baidu','{\"appId\":\"49214550\",\"apiKey\":\"7Otjpv2kn0ljQk45qXOXh5MO\",\"secretKey\":\"BMfbXRbTIVaB4C3SbRTtGqDv1wHDvyXS\"}',NULL,2),(21,'bLoginBackgroundImg','',NULL,3),(22,'bRegisterBackgroundImg','',NULL,3),(23,'bIndexBackgroundImg','',NULL,3),(24,'bTopLogo','',NULL,3),(25,'bHomeLogo','',NULL,3),(26,'fLoginBackgroundImg','',NULL,3),(27,'fRegisterBackgroudImg','',NULL,3),(28,'fTopLogo','',NULL,3);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discusschongwuyaopin`
--

DROP TABLE IF EXISTS `discusschongwuyaopin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discusschongwuyaopin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物药品评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discusschongwuyaopin`
--

LOCK TABLES `discusschongwuyaopin` WRITE;
/*!40000 ALTER TABLE `discusschongwuyaopin` DISABLE KEYS */;
/*!40000 ALTER TABLE `discusschongwuyaopin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussyishixinxi`
--

DROP TABLE IF EXISTS `discussyishixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussyishixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医师信息评论';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussyishixinxi`
--

LOCK TABLES `discussyishixinxi` WRITE;
/*!40000 ALTER TABLE `discussyishixinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussyishixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `friend`
--

DROP TABLE IF EXISTS `friend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `friend` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `uid` bigint(20) NOT NULL COMMENT '用户ID',
  `fid` bigint(20) NOT NULL COMMENT '好友用户ID',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `alias` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '别名',
  `type` int(11) DEFAULT '0' COMMENT '类型(0:好友申请，1:好友，2:消息)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='好友表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `friend`
--

LOCK TABLES `friend` WRITE;
/*!40000 ALTER TABLE `friend` DISABLE KEYS */;
/*!40000 ALTER TABLE `friend` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiuzhenjilu`
--

DROP TABLE IF EXISTS `jiuzhenjilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiuzhenjilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiuzhenbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '就诊编号',
  `yishenggonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `kanzhentupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '看诊图片',
  `zhenduanfeiyong` double NOT NULL COMMENT '诊断费用',
  `jiuzhenneirong` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '就诊内容',
  `zhenliaojihua` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '诊疗计划',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `chongwunicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物昵称',
  `dianzichufang` longtext COLLATE utf8mb4_unicode_ci COMMENT '电子处方',
  `yaopinshuoming` longtext COLLATE utf8mb4_unicode_ci COMMENT '药品说明',
  `yongfashuoming` longtext COLLATE utf8mb4_unicode_ci COMMENT '用法说明',
  `jiuzhenriqi` date DEFAULT NULL COMMENT '就诊日期',
  `ispay` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiuzhenbianhao` (`jiuzhenbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='就诊记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiuzhenjilu`
--

LOCK TABLES `jiuzhenjilu` WRITE;
/*!40000 ALTER TABLE `jiuzhenjilu` DISABLE KEYS */;
INSERT INTO `jiuzhenjilu` VALUES (1,'2026-01-24 05:12:46','1111111111','104','赵伟','upload/jiuzhenjilu_犬猫外科1.jpg,upload/jiuzhenjilu_犬猫外科2.jpg,upload/jiuzhenjilu_犬猫外科3.jpg',32,'消化系统疾病','定时定量喂食、避免高脂食物、控制零食摄入','007','欧阳晨','小黑','','磺胺嘧啶钠注射液','犬/猫50mg/kg，静脉注射，每日2次','2026-01-24','已支付'),(2,'2026-01-24 05:12:46','2222222222','101','李娜与','upload/jiuzhenjilu_宠物重症监护室1.jpg,upload/jiuzhenjilu_宠物重症监护室2.jpg,upload/jiuzhenjilu_宠物重症监护室3.jpg',39,'代谢性疾病','控制喂食量、增加运动量、选择低热量狗粮','003','赵阳','豆豆','','氯苯那敏片','犬/猫0.5mg/kg，每日2次','2026-01-24','已支付'),(3,'2026-01-24 05:12:46','3333333333','102','李娜','upload/jiuzhenjilu_宠物检验科1.jpg,upload/jiuzhenjilu_宠物检验科2.jpg,upload/jiuzhenjilu_宠物检验科3.jpg',92,'骨骼关节疾病','控制体重、避免过早剧烈运动、选择低脂狗粮','005','林小雨','圆圆','','氨茶碱注射液','犬/猫5mg/kg，静脉注射，每日1-2次','2026-01-24','已支付'),(4,'2026-01-24 05:12:46','4444444444','108','陈明','upload/jiuzhenjilu_宠物驱虫科1.jpg,upload/jiuzhenjilu_宠物驱虫科2.jpg,upload/jiuzhenjilu_宠物驱虫科3.jpg',64,'体温调节问题','避免正午外出、提供充足饮水、定时修剪脚垫毛发','008','李思远','多多','','维生素B族片','犬/猫每日1片，口服','2026-01-24','已支付'),(5,'2026-01-24 05:12:46','5555555555','105','孙俪','upload/jiuzhenjilu_宠物疫苗接种科1.jpg,upload/jiuzhenjilu_宠物疫苗接种科2.jpg,upload/jiuzhenjilu_宠物疫苗接种科3.jpg',53,'皮肤类疾病','定期驱虫、保持皮肤干燥、避免接触病犬','006','朱琳','京京','','葡萄糖酸钙注射液','犬/猫5-10ml/次，静脉注射','2026-01-24','已支付'),(6,'2026-01-24 05:12:46','6666666666','103','王静','upload/jiuzhenjilu_宠物眼科1.jpg,upload/jiuzhenjilu_宠物眼科2.jpg,upload/jiuzhenjilu_宠物眼科3.jpg',72,'消化系统疾病','循序渐进换粮、保持环境稳定、避免频繁搬家','002','王若曦','奶糖','','氟苯尼考注射液','猪/鸡20mg/kg，肌肉注射，每日1次，连用3日','2026-01-24','已支付'),(7,'2026-01-24 05:12:46','7777777777','106','刘洋','upload/jiuzhenjilu_宠物牙科1.jpg,upload/jiuzhenjilu_宠物牙科2.jpg,upload/jiuzhenjilu_宠物牙科3.jpg',78,'消化系统问题','定期梳毛、喂食化毛膏/猫草、增加饮水量','001','张嘉怡','来福','','头孢曲松钠注射液','犬/猫20mg/kg，肌肉注射，每日1次，疗程3-7日','2026-01-24','已支付'),(8,'2026-01-24 05:12:46','8888888888','107','张雨','upload/jiuzhenjilu_宠物骨科1.jpg,upload/jiuzhenjilu_宠物骨科2.jpg,upload/jiuzhenjilu_宠物骨科3.jpg',25,'代谢性疾病','控制体重、喂食低糖猫粮、定期监测血糖','004','徐婷','布丁','','酮康唑乳膏','每日2次，涂于患处，连用2-4周','2026-01-24','已支付');
/*!40000 ALTER TABLE `jiuzhenjilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `orderid` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单编号',
  `goodid` bigint(20) NOT NULL COMMENT '商品id',
  `goodname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品名称',
  `goodtype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '药品分类',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `buynumber` int(11) DEFAULT NULL COMMENT '购买数量',
  `price` double DEFAULT NULL COMMENT '单价',
  `total` double DEFAULT NULL COMMENT '总价',
  `type` int(11) DEFAULT NULL COMMENT '支付类型',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单状态',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `tel` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `consignee` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'chongwuyaopin' COMMENT '商品表名',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户角色',
  `returnreason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '退货原因',
  PRIMARY KEY (`id`),
  UNIQUE KEY `orderid` (`orderid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qingjiaxinxi`
--

DROP TABLE IF EXISTS `qingjiaxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qingjiaxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `qingjiabianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请假编号',
  `qingjialeixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请假类型',
  `yishenggonghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `qingjiatianshu` int(11) DEFAULT NULL COMMENT '请假天数',
  `kaishishijian` date DEFAULT NULL COMMENT '开始时间',
  `jieshushijian` date DEFAULT NULL COMMENT '结束时间',
  `qingjialiyou` longtext COLLATE utf8mb4_unicode_ci COMMENT '请假理由',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `qingjiabianhao` (`qingjiabianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='请假信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qingjiaxinxi`
--

LOCK TABLES `qingjiaxinxi` WRITE;
/*!40000 ALTER TABLE `qingjiaxinxi` DISABLE KEYS */;
INSERT INTO `qingjiaxinxi` VALUES (1,'2026-01-24 05:12:46','1111111111','年假','104','赵伟',1,'2026-01-24','2026-01-24','调休假','是',''),(2,'2026-01-24 05:12:46','2222222222','年假','101','李娜与',2,'2026-01-24','2026-01-24','丧假','是',''),(3,'2026-01-24 05:12:47','3333333333','年假','102','李娜',3,'2026-01-24','2026-01-24','护理假','是',''),(4,'2026-01-24 05:12:47','4444444444','年假','108','陈明',4,'2026-01-24','2026-01-24','考试假','是',''),(5,'2026-01-24 05:12:47','5555555555','年假','105','孙俪',5,'2026-01-24','2026-01-24','产假','是',''),(6,'2026-01-24 05:12:47','6666666666','年假','103','王静',6,'2026-01-24','2026-01-24','病假','是',''),(7,'2026-01-24 05:12:47','7777777777','年假','106','刘洋',7,'2026-01-24','2026-01-24','年假','是',''),(8,'2026-01-24 05:12:47','8888888888','年假','107','张雨',8,'2026-01-24','2026-01-24','路程假','是','');
/*!40000 ALTER TABLE `qingjiaxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quxiaoyuyue`
--

DROP TABLE IF EXISTS `quxiaoyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quxiaoyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '取消编号',
  `yishenggonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `appointmentdate` date DEFAULT NULL COMMENT '预约日期',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `chongwunicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物昵称',
  `quxiaoshuoming` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '取消说明',
  `quxiaoshijian` datetime DEFAULT NULL COMMENT '取消时间',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuyuebianhao` (`yuyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='取消预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quxiaoyuyue`
--

LOCK TABLES `quxiaoyuyue` WRITE;
/*!40000 ALTER TABLE `quxiaoyuyue` DISABLE KEYS */;
INSERT INTO `quxiaoyuyue` VALUES (1,'2026-01-24 05:12:46','1111111111','104','赵伟','2026-01-24','007','欧阳晨','小黑','取消说明1','2026-01-24 13:12:46','是',''),(2,'2026-01-24 05:12:46','2222222222','101','李娜与','2026-01-24','003','赵阳','豆豆','取消说明2','2026-01-24 13:12:46','是',''),(3,'2026-01-24 05:12:46','3333333333','102','李娜','2026-01-24','005','林小雨','圆圆','取消说明3','2026-01-24 13:12:46','是',''),(4,'2026-01-24 05:12:46','4444444444','108','陈明','2026-01-24','008','李思远','多多','取消说明4','2026-01-24 13:12:46','是',''),(5,'2026-01-24 05:12:46','5555555555','105','孙俪','2026-01-24','006','朱琳','京京','取消说明5','2026-01-24 13:12:46','是',''),(6,'2026-01-24 05:12:46','6666666666','103','王静','2026-01-24','002','王若曦','奶糖','取消说明6','2026-01-24 13:12:46','是',''),(7,'2026-01-24 05:12:46','7777777777','106','刘洋','2026-01-24','001','张嘉怡','来福','取消说明7','2026-01-24 13:12:46','是',''),(8,'2026-01-24 05:12:46','8888888888','107','张雨','2026-01-24','004','徐婷','布丁','取消说明8','2026-01-24 13:12:46','是','');
/*!40000 ALTER TABLE `quxiaoyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `syslog`
--

DROP TABLE IF EXISTS `syslog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `syslog` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `operation` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户操作',
  `method` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '请求方法',
  `params` longtext COLLATE utf8mb4_unicode_ci COMMENT '请求参数',
  `time` bigint(20) DEFAULT NULL COMMENT '请求时长(毫秒)',
  `ip` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'IP地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统日志';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `syslog`
--

LOCK TABLES `syslog` WRITE;
/*!40000 ALTER TABLE `syslog` DISABLE KEYS */;
/*!40000 ALTER TABLE `syslog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(255) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','4lhw1tq8bekgg5c72ez8usv5ygb4tel7','2026-01-24 05:13:17','2026-01-24 06:13:18');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `role` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '管理员' COMMENT '角色',
  `image` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2026-01-24 05:12:47','admin','admin','管理员','upload/image1.jpg');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yaopinfenlei`
--

DROP TABLE IF EXISTS `yaopinfenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yaopinfenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yaopinfenlei` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '药品分类',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yaopinfenlei` (`yaopinfenlei`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药品分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yaopinfenlei`
--

LOCK TABLES `yaopinfenlei` WRITE;
/*!40000 ALTER TABLE `yaopinfenlei` DISABLE KEYS */;
INSERT INTO `yaopinfenlei` VALUES (1,'2026-01-24 05:12:46','疫苗'),(2,'2026-01-24 05:12:46','体内驱虫药'),(3,'2026-01-24 05:12:46','消毒药'),(4,'2026-01-24 05:12:46','体外驱虫药'),(5,'2026-01-24 05:12:46','止痛药'),(6,'2026-01-24 05:12:46','肠胃调理药'),(7,'2026-01-24 05:12:46','能量补充药'),(8,'2026-01-24 05:12:46','肠胃药');
/*!40000 ALTER TABLE `yaopinfenlei` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yishi`
--

DROP TABLE IF EXISTS `yishi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yishi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yishenggonghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '医生工号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yishengxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '医生姓名',
  `lianxifangshi` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系方式',
  `zhuanyeshanzhang` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '专业擅长',
  `zhiyejingli` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '执业经历',
  `zizhiwenjian` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '资质文件',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yishenggonghao` (`yishenggonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yishi`
--

LOCK TABLES `yishi` WRITE;
/*!40000 ALTER TABLE `yishi` DISABLE KEYS */;
INSERT INTO `yishi` VALUES (21,'2026-01-24 05:12:46','104','123456','赵伟','13987654321','宠物老年病管理','开展骨折修复肿瘤切除软组织缝合等各类外科手术','','upload/yishi_touxiang1.jpg','是','',200),(22,'2026-01-24 05:12:46','101','123456','李娜与','13654321098','宠物牙科治疗','为病危病重宠物提供专业监护与集中治疗','','upload/yishi_touxiang2.jpg','是','',200),(23,'2026-01-24 05:12:46','102','123456','李娜','13187654321','宠物皮肤病诊疗','提供血常规生化尿常规病原学等各类检验服务','','upload/yishi_touxiang3.jpg','是','',200),(24,'2026-01-24 05:12:46','108','123456','陈明','13290123456','犬猫内科疾病诊疗','为宠物提供体内外驱虫服务及驱虫方案咨询','','upload/yishi_touxiang4.jpg','是','',200),(25,'2026-01-24 05:12:46','105','123456','孙俪','13765432109','宠物骨科修复','提供宠物疫苗接种抗体检测预防保健咨询','','upload/yishi_touxiang5.jpg','是','',200),(26,'2026-01-24 05:12:46','103','123456','王静','13023456789','宠物针灸理疗','诊治宠物结膜炎白内障青光眼等眼部疾病提供验光配镜服务','','upload/yishi_touxiang6.jpg','是','',200),(27,'2026-01-24 05:12:46','106','123456','刘洋','13276543210','异宠（仓鼠/龙猫）疾病诊治','处理宠物牙结石牙周炎牙齿损伤等问题提供洁牙补牙服务','','upload/yishi_touxiang7.jpg','是','',200),(28,'2026-01-24 05:12:46','107','123456','张雨','15012345678','犬猫外科手术','专攻犬猫骨折脱位关节损伤等骨科疾病诊治与康复','','upload/yishi_touxiang8.jpg','是','',200);
/*!40000 ALTER TABLE `yishi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yishixinxi`
--

DROP TABLE IF EXISTS `yishixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yishixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `yishenggonghao` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `zhuanyeshanzhang` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '专业擅长',
  `gongzuoshijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '工作时间',
  `reduciblenum` int(11) NOT NULL COMMENT '单时段可约',
  `jiuzhenyindao` longtext COLLATE utf8mb4_unicode_ci COMMENT '就诊引导',
  `yishengjieshao` longtext COLLATE utf8mb4_unicode_ci COMMENT '医生介绍',
  `onshelves` int(11) DEFAULT NULL COMMENT '工作状态',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yishenggonghao` (`yishenggonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医师信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yishixinxi`
--

LOCK TABLES `yishixinxi` WRITE;
/*!40000 ALTER TABLE `yishixinxi` DISABLE KEYS */;
INSERT INTO `yishixinxi` VALUES (1,'2026-01-24 05:12:46','upload/yishixinxi_touxiang1.jpg,upload/yishixinxi_touxiang2.jpg,upload/yishixinxi_touxiang3.jpg','104','赵伟','宠物老年病管理','8:00-18:00',1,'就诊引导1','医生介绍1',1,1,0,1),(2,'2026-01-24 05:12:46','upload/yishixinxi_touxiang2.jpg,upload/yishixinxi_touxiang3.jpg,upload/yishixinxi_touxiang4.jpg','101','李娜与','宠物牙科治疗','8:00-18:00',2,'就诊引导2','医生介绍2',1,2,0,2),(3,'2026-01-24 05:12:46','upload/yishixinxi_touxiang3.jpg,upload/yishixinxi_touxiang4.jpg,upload/yishixinxi_touxiang5.jpg','102','李娜','宠物皮肤病诊疗','8:00-18:00',3,'就诊引导3','医生介绍3',1,3,0,3),(4,'2026-01-24 05:12:46','upload/yishixinxi_touxiang4.jpg,upload/yishixinxi_touxiang5.jpg,upload/yishixinxi_touxiang6.jpg','108','陈明','犬猫内科疾病诊疗','8:00-18:00',4,'就诊引导4','医生介绍4',1,4,0,4),(5,'2026-01-24 05:12:46','upload/yishixinxi_touxiang5.jpg,upload/yishixinxi_touxiang6.jpg,upload/yishixinxi_touxiang7.jpg','105','孙俪','宠物骨科修复','8:00-18:00',5,'就诊引导5','医生介绍5',1,5,0,5),(6,'2026-01-24 05:12:46','upload/yishixinxi_touxiang6.jpg,upload/yishixinxi_touxiang7.jpg,upload/yishixinxi_touxiang8.jpg','103','王静','宠物针灸理疗','8:00-18:00',6,'就诊引导6','医生介绍6',1,6,0,6),(7,'2026-01-24 05:12:46','upload/yishixinxi_touxiang7.jpg,upload/yishixinxi_touxiang8.jpg,upload/yishixinxi_touxiang1.jpg','106','刘洋','异宠（仓鼠/龙猫）疾病诊治','8:00-18:00',7,'就诊引导7','医生介绍7',1,7,0,7),(8,'2026-01-24 05:12:46','upload/yishixinxi_touxiang8.jpg,upload/yishixinxi_touxiang1.jpg,upload/yishixinxi_touxiang2.jpg','107','张雨','犬猫外科手术','8:00-18:00',8,'就诊引导8','医生介绍8',1,8,0,8);
/*!40000 ALTER TABLE `yishixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `shoujihao` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `xingbie` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `money` double DEFAULT '0' COMMENT '余额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`),
  UNIQUE KEY `shoujihao` (`shoujihao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2026-01-24 05:12:46','007','123456','欧阳晨','upload/yonghu_touxiang1.jpg','13987654321','女',200),(12,'2026-01-24 05:12:46','003','123456','赵阳','upload/yonghu_touxiang2.jpg','13654321098','女',200),(13,'2026-01-24 05:12:46','005','123456','林小雨','upload/yonghu_touxiang3.jpg','13187654321','女',200),(14,'2026-01-24 05:12:46','008','123456','李思远','upload/yonghu_touxiang4.jpg','13290123456','女',200),(15,'2026-01-24 05:12:46','006','123456','朱琳','upload/yonghu_touxiang5.jpg','13765432109','女',200),(16,'2026-01-24 05:12:46','002','123456','王若曦','upload/yonghu_touxiang6.jpg','13023456789','女',200),(17,'2026-01-24 05:12:46','001','123456','张嘉怡','upload/yonghu_touxiang7.jpg','13276543210','男',200),(18,'2026-01-24 05:12:46','004','123456','徐婷','upload/yonghu_touxiang8.jpg','15012345678','男',200);
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyuejiuzhen`
--

DROP TABLE IF EXISTS `yuyuejiuzhen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyuejiuzhen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yuyuebianhao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '预约编号',
  `yishenggonghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生工号',
  `yishengxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '医生姓名',
  `appointmentdate` date DEFAULT NULL COMMENT '预约日期',
  `timeperiod` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间段',
  `jiuzhenzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '就诊状态',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `chongwunicheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物昵称',
  `yuyueshuoming` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '预约说明',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yuyuebianhao` (`yuyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预约就诊';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyuejiuzhen`
--

LOCK TABLES `yuyuejiuzhen` WRITE;
/*!40000 ALTER TABLE `yuyuejiuzhen` DISABLE KEYS */;
INSERT INTO `yuyuejiuzhen` VALUES (1,'2026-01-24 05:12:46','1111111111','104','赵伟','2026-01-24','08:00-10:00','已就诊','007','欧阳晨','小黑','消化系统疾病','2026-01-24 13:12:46','是',''),(2,'2026-01-24 05:12:46','2222222222','101','李娜与','2026-01-24','08:00-10:00','已就诊','003','赵阳','豆豆','代谢性疾病','2026-01-24 13:12:46','是',''),(3,'2026-01-24 05:12:46','3333333333','102','李娜','2026-01-24','08:00-10:00','已就诊','005','林小雨','圆圆','骨骼关节疾病','2026-01-24 13:12:46','是',''),(4,'2026-01-24 05:12:46','4444444444','108','陈明','2026-01-24','08:00-10:00','已就诊','008','李思远','多多','体温调节问题','2026-01-24 13:12:46','是',''),(5,'2026-01-24 05:12:46','5555555555','105','孙俪','2026-01-24','08:00-10:00','已就诊','006','朱琳','京京','皮肤类疾病','2026-01-24 13:12:46','是',''),(6,'2026-01-24 05:12:46','6666666666','103','王静','2026-01-24','08:00-10:00','已就诊','002','王若曦','奶糖','消化系统疾病','2026-01-24 13:12:46','是',''),(7,'2026-01-24 05:12:46','7777777777','106','刘洋','2026-01-24','08:00-10:00','已就诊','001','张嘉怡','来福','消化系统问题','2026-01-24 13:12:46','是',''),(8,'2026-01-24 05:12:46','8888888888','107','张雨','2026-01-24','08:00-10:00','已就诊','004','徐婷','布丁','代谢性疾病','2026-01-24 13:12:46','是','');
/*!40000 ALTER TABLE `yuyuejiuzhen` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-25 19:41:48
