/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80406
 Source Host           : localhost:3306
 Source Schema         : xm_car_rent

 Target Server Type    : MySQL
 Target Server Version : 80406
 File Encoding         : 65001

 Date: 11/11/2025 17:51:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'admin', 'admin', '管理员', 'http://localhost:9090/files/download/1761035018882-2.png', 'ADMIN', '18899990011', 'admin2@xm.com');

-- ----------------------------
-- Table structure for brand
-- ----------------------------
DROP TABLE IF EXISTS `brand`;
CREATE TABLE `brand`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '品牌图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '品牌信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of brand
-- ----------------------------
INSERT INTO `brand` VALUES (1, '奔驰', 'https://cdn.atzuche.com/pc/hotbrand/bc.jpg');
INSERT INTO `brand` VALUES (2, '宝马', 'https://cdn.atzuche.com/pc/hotbrand/bm.jpg');
INSERT INTO `brand` VALUES (3, '奥迪', 'https://cdn.atzuche.com/pc/hotbrand/ad.jpg');
INSERT INTO `brand` VALUES (4, '别克', 'https://cdn.atzuche.com/pc/hotbrand/bk.jpg');
INSERT INTO `brand` VALUES (5, '大众', 'https://cdn.atzuche.com/pc/hotbrand/dz.jpg');
INSERT INTO `brand` VALUES (6, '本田', 'https://cdn.atzuche.com/pc/hotbrand/bt.jpg');
INSERT INTO `brand` VALUES (7, '日产', 'https://cdn.atzuche.com/pc/hotbrand/rc.jpg');
INSERT INTO `brand` VALUES (8, '福特', 'https://cdn.atzuche.com/pc/hotbrand/ft.jpg');
INSERT INTO `brand` VALUES (9, '特斯拉', 'https://cdn.atzuche.com/pc/hotbrand/tsl.jpg');
INSERT INTO `brand` VALUES (10, '凯迪拉克', 'https://cdn.atzuche.com/pc/hotbrand/kdlk.jpg');
INSERT INTO `brand` VALUES (11, '雷克萨斯', 'https://cdn.atzuche.com/pc/hotbrand/lkss.jpg');
INSERT INTO `brand` VALUES (12, '保时捷', 'https://cdn.atzuche.com/pc/hotbrand/bsj.jpg');
INSERT INTO `brand` VALUES (17, 'Jeep', 'http://localhost:9090/files/download/1744586209445-Snipaste_2025-04-14_07-16-09.png');
INSERT INTO `brand` VALUES (18, '丰田', 'http://localhost:9090/files/download/1744590188979-202207204968.jpg');
INSERT INTO `brand` VALUES (19, '哈弗', 'http://localhost:9090/files/download/1744590355090-1672286133690.png');

-- ----------------------------
-- Table structure for car
-- ----------------------------
DROP TABLE IF EXISTS `car`;
CREATE TABLE `car`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `brand_id` int NULL DEFAULT NULL COMMENT '品牌id',
  `category_id` int NULL DEFAULT NULL COMMENT '分类id',
  `city_id` int NULL DEFAULT NULL COMMENT '城市id',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '汽车名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '汽车描述',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '描述',
  `seats` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '座位数',
  `year` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '年款',
  `volume` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '油箱容积',
  `displacement` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '排量',
  `fuel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '燃油型号',
  `price` int NULL DEFAULT NULL COMMENT '价格',
  `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '车辆颜色',
  `rent_count` int NULL DEFAULT NULL COMMENT '租车数量',
  `count` int NULL DEFAULT NULL COMMENT '剩余数量',
  `collect` int NULL DEFAULT NULL COMMENT '收藏量',
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '汽车信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of car
-- ----------------------------
INSERT INTO `car` VALUES (1, 3, 5, 8, 'http://localhost:9090/files/download/1744365153596-Snipaste_2025-04-11_17-52-24.png', '奥迪 A6L', '奥迪A6L是专为中国市场设计的加长版豪华中大型轿车，强调后排空间的舒适性和豪华感。', '<p><span style=\"color: rgb(0, 0, 0); background-color: rgb(255, 255, 255); font-size: 22px;\"><strong>奥迪A6</strong></span></p><p>奥迪生产的豪华汽车车型</p><p>奥迪A6（Audi A6）是一款由奥迪生产的豪华汽车，有轿车和旅行车两种车型。奥迪A6融入了奥迪在高科技独家技术，又进一步丰富了豪华的配置，并赋予其超强的运动特性。其特点是豪华、动感、成熟。</p><p>2024年7月31日，全新一代奥迪 A6 纯电轿车在正式发布。</p><p>2024年8月1日，奥迪正式发布了全新纯电车型 A6 e-tron。<sup> </sup></p><p><img src=\"http://localhost:9090/files/download/1744365336332-Snipaste_2025-04-11_10-16-22.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p>厂商：一汽-大众奥迪</p><p>级别：中大型车</p><p>油耗：6.8-8.0L</p><p>排量：2.0T / 3.0T<sup> [1]</sup></p><p><img src=\"http://localhost:9090/files/download/1744365341448-Snipaste_2025-04-11_17-48-38.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">奥迪A6L系一汽大众推出的国内生产的技术高档豪华商务车，奥迪A6融入了奥迪在全球最先进的高科技独家技术，进一步丰富了豪华的配置，并赋予其超强的运动特性，从设计到性能无不体现出其完美品质。其特点是更豪华、更动感、更成熟。更豪华主要体现在BOSE音响、电视/DVD和冰箱上，而且都是世界一流名牌产品。更动感体现在运动座椅、方向盘上；更成熟体现在奥迪A6</span><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\"><sup><em> [2]</em></sup></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">经过多次成功的升级，不仅达到了一个全新的标准，而且可靠性很强</span></p>', '5座', '2024', '73L', '2.0T', '95号', 300, '红色', 3, 8, 0, '不可租');
INSERT INTO `car` VALUES (5, 12, 5, 22, 'http://localhost:9090/files/download/1744365124288-Snipaste_2025-04-11_17-51-17.png', '保时捷911', '保时捷911是一款标志性的高性能跑车，以其独特的后置引擎布局、卓越的操控性能和经典的设计风格著称。', '<p>保时捷911是由德国保时捷公司所生产的跑车。由费迪南德·亚历山大·保时捷（Ferdinand Alexander Porsche）所设计的作品。</p><p>从1963年诞生以来，共经历了八代车型，因其独特的风格与极佳的耐用性享誉世界，保时捷911系列是整个保时捷乃至于整个德国整个世界最传奇的车型之一，同时也是中后置引擎跑车的代表作之一。</p><p>2024年5月28日，保时捷的经典跑车911系列迎来2025款全新升级，最低不到90万元，首款混动车型亮相。</p><p><img src=\"http://localhost:9090/files/download/1744365324489-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p>', '5座', '2024', '100L', '2.0T', '95号', 300, '银色', 6, 5, 0, '可租');
INSERT INTO `car` VALUES (7, 9, 2, 19, 'http://localhost:9090/files/download/1744709547194-R-C.jpg', '特斯拉Model 3', '特斯拉Model 3是一款纯电动中型轿车，以长续航里程、快速加速性能和先进的自动驾驶技术著称', '<p><img src=\"http://localhost:9090/files/download/1744365267614-Snipaste_2025-04-11_17-48-38.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p>特斯拉Model 3是特斯拉Model 系列的新品，北京时间2016年4月1日11点30分在美国发布，基础售价35000美元。在开放官网预订之前，仅靠门店排队预订，Model 3的订单数量已经超过11.5万辆。</p><p>2017年7月，特斯拉宣布，首批30辆Model3在2017年7月28日举办的庆典上交付给顾客。</p><p>截至2018年5月28日，该款车型只在美国和加拿大实现交付，特斯拉推迟Model 3的欧亚洲交付时间至2019年。<sup><em> [1]</em></sup> 2018年6月5日 特斯拉对Model 3车型进行了升级，提升了驾驶舒适度。公司不仅升级了车辆的悬架系统，还升级了后座的配置。<sup><em> [2]</em></sup></p><p>2021年9月30日，特斯拉Model 3被工信部列入第四十七批免征车辆购置税的新能源汽车车型目录。<sup><em> [18]</em></sup></p><p><br></p><p><img src=\"http://localhost:9090/files/download/1744093213184-d52a2834349b033b5bb59bacff9d21d3d539b6001733.webp\" alt=\"\" data-href=\"\" style=\"\"/><br></p>', '5座', '2022', '100L', '3.0T', '95号', 100, '蓝色', 5, 2, 0, '可租');
INSERT INTO `car` VALUES (8, 8, 1, 16, 'http://localhost:9090/files/download/1744364610927-Snipaste_2025-04-11_17-43-18.png', '福克斯两厢', '福克斯两厢是一款紧凑型家用轿车，以其灵活的操控性、实用的空间布局和时尚的设计受到欢迎。', '<p><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">福特（Ford）是世界著名的汽车品牌，为美国福特汽车公司（Ford Motor Company）旗下的众多品牌之一，2023年收入1762亿美元。</span><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\"><sup><em> [148]</em></sup></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">公司及品牌名“福特”来源于创始人亨利·福特（Henry Ford）的姓氏。福特汽车公司是世界上最大的汽车生产商之一，成立于1903年，旗下拥有福特（Ford）和林肯（Lincoln）汽车品牌，总部位于密歇根州 迪尔伯恩市（Dearborn）。公司核心业务包括设计、制造、销售高品质的轿车、SUV、卡车和电动车型以及林肯品牌豪华车型，并提供相关售后服务。与此同时，福特汽车公司还通过福特汽车金融信贷公司提供汽车信贷业务，并积极致力提升公司在电气化、自动驾驶以及智能移动出行方面的领先地位。</span><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\"><sup> [59-60]</sup></span></p><p><img src=\"http://localhost:9090/files/download/1744365250249-Snipaste_2025-04-09_14-32-13.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/><img src=\"http://localhost:9090/files/download/1744093601419-HDTSARVJ5M6R0008NOS (1).jpg\" alt=\"\" data-href=\"\" style=\"\"/></p>', '5座', '2022', '70L', '4.0T', '95号', 50, '黄色', 4, 3, 0, '可租');
INSERT INTO `car` VALUES (9, 5, 1, 16, 'http://localhost:9090/files/download/1744364568980-Snipaste_2025-04-11_17-42-15.png', '大众cc', '大众CC是一款兼具优雅与运动风格的中型轿车，以其流畅的线条和轿跑式设计而闻名', '<p><img src=\"http://localhost:9090/files/download/1744365218162-Snipaste_2025-04-11_17-42-15.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p>一汽-大众CC是一汽-大众旗下一款运动型的轿车。<sup><em> [1]</em></sup></p><p>一汽-大众CC将轿车的稳定性与跑车的灵敏度结合。它采用4门无框设计，内饰具有运动风格，延续了大众汽车商务轿车系列车型的风格，真皮跑车座椅以及真皮智能运动型方向盘。<sup><em> [1]</em></sup></p><p><img src=\"http://localhost:9090/files/download/1744365235192-Snipaste_2025-04-11_17-41-07.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p>', '5座', '2024', '100L', '2.0T', '95号', 80, '白色', 4, 8, 0, '可租');
INSERT INTO `car` VALUES (10, 2, 2, 13, 'http://localhost:9090/files/download/1744364480389-Snipaste_2025-04-11_17-41-07.png', '宝马3系', '宝马3系是宝马品牌中的中型豪华轿车，以其出色的操控性能、舒适的驾乘体验和精致的内饰设计著称。', '<p>宝马旗下轿车</p><p>宝马3系335LI是德国知名汽车品牌宝马旗下的一款4门5座的轿车，由中国汽车产商华晨宝马代理组装生产。车身规格为4753*1811*1455，配用3.0T发动机，马力可达306匹，官方公布的0-100km/h加速用时为5.7秒。<img src=\"http://localhost:9090/files/download/1744787891921-330854202_1661581349583.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p>宝马3系作为宝马集团最新一代产品，第五代BMW 3系再次为同级轿车设立了新标准，其美学设计、工程学设计、高科技内涵，以及豪华舒适性和安全性等方面都达到了全新的境界。宝马3系价格定位将体现其高档运动轿车的市场定位，并反映其高档产品内涵。</p><p><img src=\"http://localhost:9090/files/download/1744365189755-Snipaste_2025-04-11_17-41-07.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">3系的座椅并不似想象中那么运动，宝马还是坚持了实用性与运动性的结合，座椅在兼顾的舒适性的时候还具有不错的包裹性，在驾驶中能够提供足够的支撑，但又不会让你觉得整个座椅硬邦邦。</span></p><p><img src=\"http://localhost:9090/files/download/1744094166737-730e0cf3d7ca7bcb612625f9be096b63f724a883.webp\" alt=\"\" data-href=\"\" style=\"\"/></p>', '5座', '2024', '100L', '3.0T', '95号', 100, '白色', 11, 10, 0, '可租');
INSERT INTO `car` VALUES (11, 1, 5, 4, 'http://localhost:9090/files/download/1744709657451-1744365173203-Snipaste_2025-04-11_17-39-21.png', '奔驰AMG', '奔驰AMG是奔驰旗下的高性能车款系列，以强劲的动力、卓越的操控性能及豪华内饰著称', '<p><span style=\"color: rgb(0, 0, 0); font-size: 14px;\">奔驰C级AMG，一款极具性能的家用车。它在多种车型中拥有双门、四门、旅行版等选择，其中AMG C63 S最适合中国消费者。这款四门轿跑车油门过半之前表现温和平顺，外观不算激进，非常适合日常生活使用；而当油门过半之后，4.0T V8发动机爆发出强大的动力，让你在驾驶时感受到极致的快感。C级AMG，让你成为“孔过瘾”的主角，不仅能满足日常需求，还能让你在路上体验到无与伦比的驾驶乐趣。</span></p><p><img src=\"http://localhost:9090/files/download/1744709663853-202304101320108532576649037_3000x2000_w1.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/><img src=\"http://localhost:9090/files/download/1744094316542-20-2012221004153Z.webp\" alt=\"\" data-href=\"\" style=\"\"/></p>', '5座', '2024', '70L', '4.0T', '95号', 200, '黑色', 16, 3, 0, '可租');
INSERT INTO `car` VALUES (15, 17, 6, 23, 'http://localhost:9090/files/download/1744586219036-Snipaste_2025-04-14_07-16-09.png', 'Jeep牧马人', 'Jeep牧马人（Wrangler）是一款标志性的越野车，以其强大的越野能力、极高的离地间隙和可定制性著称。', '<p style=\"text-align: start;\">Jeep牧马人（Wrangler）是一款全球闻名的越野车型，以其卓越的越野能力、坚固耐用的设计和极高的可定制性而受到广泛赞誉。以下是对其更详细的描述：</p><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744586372602-OIP-C (1).jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">外观设计</h3><ul><li style=\"text-align: start;\"><strong>经典造型</strong>：牧马人继承了Jeep家族的经典设计语言，包括圆形前大灯、七孔进气格栅等标志性元素。</li><li style=\"text-align: start;\"><strong>可拆卸部件</strong>：其车门、车顶（硬顶或软顶）以及前挡风玻璃都是可以拆除的，提供给驾驶者一种与自然亲密接触的独特体验。</li><li style=\"text-align: start;\"><strong>坚固耐用</strong>：采用非承载式车身结构，具备极强的抗扭刚度，适合在极端条件下使用。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744586388591-OIP-C.jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">内饰配置</h3><ul><li style=\"text-align: start;\"><strong>实用主义</strong>：内饰设计注重实用性，同时近年来也在提升豪华感和舒适度，提供了多种材料选择。</li><li style=\"text-align: start;\"><strong>科技集成</strong>：配备了现代化的信息娱乐系统、导航功能及高级音响设备，增加了日常使用的便利性和娱乐性。</li></ul><h3 style=\"text-align: start;\">动力与性能</h3><ul><li style=\"text-align: start;\"><strong>强大动力</strong>：提供多款发动机选项，包括强劲的汽油发动机和高效的柴油发动机，满足不同用户的需求。</li><li style=\"text-align: start;\"><strong>四驱系统</strong>：搭载先进的四轮驱动系统，部分型号还配备了前后差速锁、电子防倾杆断开功能等专业级越野装备。</li><li style=\"text-align: start;\"><strong>通过性能</strong>：拥有较高的离地间隙、接近角、离去角和纵向通过角，确保了优异的越野通过性能。</li></ul><h3 style=\"text-align: start;\">适用场景</h3><p style=\"text-align: start;\">无论是沙漠穿越、岩石攀爬还是泥泞涉水，牧马人都能轻松应对，是户外探险爱好者的理想选择。它不仅是一辆车，更是一种生活方式的象征，代表着自由、冒险和探索未知的精神。</p>', '五座', '2022', '200L', '3.0T', '95号', 150, '黑色', 1, 4, 0, '可租');
INSERT INTO `car` VALUES (16, 3, 4, 3, 'http://localhost:9090/files/download/1744588688672-OIP-C (2).jfif', '奥迪A8L', '奥迪A8L是A8系列的加长版本，提供了更加宽敞的后排空间，专注于提升乘坐体验。', '<ul><li style=\"text-align: start;\">外观设计：奥迪A8L采用了家族式的设计语言，具有标志性的六边形进气格栅和锐利的大灯组（可选配矩阵LED或激光大灯）。其车身线条流畅且动感十足，而加长的轴距则进一步增强了车辆的气势和内部空间。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744588785745-2000_1500_20220913174500029869827614065.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">内饰与舒适性：车内装饰奢华，使用了高档材料如真皮、木材和金属等，营造出温馨舒适的氛围。后排座椅特别注重舒适度，提供了多种调节选项，包括加热、通风、按摩功能，并可能配备独立的娱乐系统和空调控制，确保乘客享受到最顶级的舒适体验。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744588797513-OIP-C (2).jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">科技配置：配备了奥迪最新的MMI触摸响应系统，包含中控台上的双触摸屏。此外，还拥有全液晶仪表盘、抬头显示等功能，提升了车内的科技感。安全技术方面，A8L搭载了先进的驾驶辅助系统，如自适应巡航控制、车道保持辅助、夜视系统等。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744588805168-202208267227150750804141771_3000x2000_w1.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">动力系统：提供多款发动机选择，包括高效的V6和强劲的V8引擎，部分市场还提供W12版本。所有车型均配备8速手自一体变速箱和quattro四驱系统，确保出色的驾驶性能和稳定性。</li><li style=\"text-align: start;\">适用场景：无论是作为高级管理层的日常用车，还是用于贵宾接待，奥迪A8L凭借其豪华内饰、先进技术和卓越的驾乘体验，都是高端商务场合的理想选择。它不仅代表了奥迪最先进的技术成就，也展示了品牌的顶级豪华形象。</li></ul>', '5座', '2024', '300L', '3.0T', '98号', 300, '黑色', 0, 9, 0, '可租');
INSERT INTO `car` VALUES (17, 18, 3, 17, 'http://localhost:9090/files/download/1744590207570-toyota_rav4_80.webp', '丰田RAV4荣放', '以其耐用性和可靠性著称，适合日常使用和轻度越野。2024款更新了动力系统，并保持了良好的燃油经济性。', '<h4 style=\"text-align: start;\">外观设计</h4><ul><li style=\"text-align: start;\">新款RAV4荣放延续了硬朗的设计风格，线条更加锐利，车身比例协调。</li><li style=\"text-align: start;\">提供了两种前脸造型以满足不同消费者的审美需求，并且有多种车身颜色可供选择，包括双色车身选项。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744590242033-202207204968.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h4 style=\"text-align: start;\">内饰与舒适性</h4><ul><li style=\"text-align: start;\">内饰设计注重实用性和舒适性，使用了高质量材料并提供多样的颜色和材质搭配。</li><li style=\"text-align: start;\">配备了大尺寸中控屏幕，支持语音助手、云端导航和OTA升级等功能。</li><li style=\"text-align: start;\">后排座椅空间宽敞，行李箱容积较大，适合家庭出行或长途旅行。</li></ul><h4 style=\"text-align: start;\">动力系统</h4><ul><li style=\"text-align: start;\">提供2.0L自然吸气发动机和2.5L混合动力系统两种动力选择。</li><li style=\"text-align: start;\">混合动力版本能够提供更好的燃油经济性和更平顺的动力输出。</li><li style=\"text-align: start;\">可选前轮驱动或全轮驱动配置，适应不同的路况需求。</li></ul><h4 style=\"text-align: start;\">安全性能</h4><p><img src=\"http://localhost:9090/files/download/1744590250411-toyota_rav4_80.webp\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><ul><li style=\"text-align: start;\">标配了丰田Safety Sense主动安全系统，包含自适应巡航控制、车道偏离预警、自动紧急刹车等高级功能。</li><li style=\"text-align: start;\">部分车型还配备了360度全景影像、盲点监测等辅助驾驶技术。</li></ul><h4 style=\"text-align: start;\">市场表现</h4><ul><li style=\"text-align: start;\">RAV4荣放在市场上一直保持着较高的销量，是紧凑型SUV中的佼佼者之一。</li><li style=\"text-align: start;\">在一些市场，该车型还有一定的价格优惠，提升了其性价比。</li></ul><p style=\"text-align: start;\">丰田RAV4荣放凭借其实用性、可靠性和多样化的配置选项，成为了很多家庭和个人用户的首选。无论是日常通勤还是周末出游，RAV4荣放都能提供一个既舒适又可靠的解决方案。</p>', '5座', '2024', '350L', '2.5T', '95号', 150, '白色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (18, 19, 3, 3, 'http://localhost:9090/files/download/1744590430459-2021032476.jpg', '哈弗H6', '哈弗H6是中国汽车制造商长城汽车旗下的一款非常成功的紧凑型SUV', '<h4 style=\"text-align: start;\">外观设计</h4><ul><li style=\"text-align: start;\">采用了家族最新的“星河美学”设计语言，前脸设计有“星盾式”前格栅和狭长犀利的LED大灯组，赋予车辆现代感和辨识度。</li><li style=\"text-align: start;\">车身尺寸为长4703mm、宽1886mm、高1730mm，轴距达到2738mm，提供了宽敞的车内空间。</li></ul><h4 style=\"text-align: start;\">内饰与科技配置</h4><p><img src=\"http://localhost:9090/files/download/1744590481740-202103201001.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><ul><li style=\"text-align: start;\">内饰方面，哈弗H6注重科技感和豪华感的营造，配备了一个10.25英寸的数字仪表盘和一个14.6英寸的中控触摸屏。</li><li style=\"text-align: start;\">提供了诸如50W高功率手机无线充电、HUAWEI HiCar/ICCOA Carlink互联、咖啡智能语音系统以及9英寸W-HUD抬头显示等先进功能。</li></ul><h4 style=\"text-align: start;\">动力系统</h4><ul><li style=\"text-align: start;\">动力方面，哈弗H6提供了1.5T和2.0T两种涡轮增压发动机选项，其中2.0T版本搭配了一款横置的9DCT湿式双离合变速箱，动力强劲且燃油经济性良好。</li><li style=\"text-align: start;\">还提供了多种驾驶模式，包括标准、经济、运动、雪地、沙地和越野模式，适应不同的驾驶需求和路况条件。</li></ul><h4 style=\"text-align: start;\">安全性能</h4><ul><li style=\"text-align: start;\">在安全配置上，哈弗H6配备了L2级别的驾驶辅助系统，包括ACC自适应巡航、AEB自动紧急制动、FCW前碰撞预警等功能，确保行车安全。</li></ul><h4 style=\"text-align: start;\">售后服务及优惠政策</h4><ul><li style=\"text-align: start;\">哈弗品牌对H6提供了一系列优惠政策，如购车即享现金优惠、置换补贴、金融礼遇等，并承诺首任车主享受核心零部件终身质保服务。</li><li style=\"text-align: start;\">哈弗在全国范围内拥有广泛的经销商网络，便于售后服务和保养。</li></ul><h4 style=\"text-align: start;\">销售表现与市场定位</h4><ul><li style=\"text-align: start;\">尽管哈弗H6在过去一段时间里面临来自新能源车型的竞争压力，其销量有所下滑，但通过不断的升级换代，该车型依然在市场上占据一席之地。</li><li style=\"text-align: start;\">对于那些寻求高性价比、丰富配置以及可靠品质的家庭用户来说，哈弗H6仍然是一个极具吸引力的选择。</li></ul><p style=\"text-align: start;\">以上就是关于哈弗H6的一些最新信息，可以看出这款车在设计、智能化和技术水平上都有了显著的进步，继续保持着竞争力。</p>', '7座', '2024', '300L', '2.5T', '92号', 80, '白色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (19, 2, 3, 7, 'http://localhost:9090/files/download/1744590576978-R-C.jfif', '宝马X5', '宝马X5是一款中大型豪华SUV，自1999年首次推出以来，它已经成为宝马品牌下的重要车型之一。', '<h4 style=\"text-align: start;\">外观设计</h4><ul><li style=\"text-align: start;\">经典的双肾型进气格栅依然是宝马X5的标志性特征，但可能会有主动式进气设计，有助于提高空气动力学性能和降低风阻。</li><li style=\"text-align: start;\">前大灯组采用最新的LED光源技术，具备智能功能如自适应远近光、自动头灯等。</li><li style=\"text-align: start;\">车身侧面线条流畅，高挑的腰线从前大灯延伸至车尾，增加了动感。车身还配备了专属充电接口，方便插电混动版充电。</li><li style=\"text-align: start;\">车尾部分则保留了宝马家族的设计语言，尾灯造型独特，排气布局双边共两出，彰显运动感。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744590610453-R-C (1).jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h4 style=\"text-align: start;\">内饰配置</h4><ul><li style=\"text-align: start;\">宝马X5内饰采用了高品质材料，提供了豪华舒适的驾乘氛围。</li><li style=\"text-align: start;\">配备了12.3英寸全液晶仪表盘与同样尺寸的中控触摸屏，搭载iDrive 7.0智能互联系统，支持手势控制、语音控制等多种操作方式。</li><li style=\"text-align: start;\">座椅方面，前排座椅具备多向电动调节、加热、通风、按摩等功能，后排座椅也支持加热功能，提升了乘坐舒适性。</li><li style=\"text-align: start;\">智能驾驶辅助系统包含自适应巡航、车道居中保持、主动刹车等功能，提高了驾驶的安全性和便利性。</li></ul><h4 style=\"text-align: start;\">动力性能</h4><ul><li style=\"text-align: start;\">插电式混合动力版本结合了2.0T涡轮增压发动机和电动机，提供强劲而高效的动力输出。</li><li style=\"text-align: start;\">插混系统的综合最大功率可达290kW，峰值扭矩为600N·m，百公里加速时间为5.6秒。</li><li style=\"text-align: start;\">配备了一块容量为24kWh的锂离子电池组，在纯电模式下续航里程可达97公里（WLTP工况），并支持快充功能，可以在短时间内快速补充电量。</li></ul><h4 style=\"text-align: start;\">特别版和限量版</h4><ul><li style=\"text-align: start;\">例如，宝马X5 Edition 25 Jahre是为了庆祝宝马X5诞生25周年推出的特别版车型，全球限量发售250辆，具有独特的外观涂装和纪念意义的颜色方案。</li></ul><p style=\"text-align: start;\">总之，宝马X5凭借其出色的外观设计、豪华内饰、先进的科技配置以及多种动力选择，继续在豪华SUV市场上占据一席之地。无论是对于追求环保节能还是高性能的消费者来说，宝马X5都提供了丰富的选择。</p>', '7座', '2023', '300L', '3.0T', '95号', 200, '白色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (20, 2, 1, 5, 'http://localhost:9090/files/download/1744591057751-R-C (2).jfif', '宝马i3', '宝马i3是宝马推出的一款紧凑型豪华电动车', '<ul><li style=\"text-align: start;\">动力系统：宝马i3搭载了电动机，早期版本的最大功率为170马力，而后续的eDrive35L等型号则拥有更强大的动力输出，如250千瓦（约340马力）的最大功率和430牛·米的峰值扭矩。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744591088997-R-C.jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">续航能力：根据不同的电池容量和技术进步，i3的续航里程有所提升。例如，较新的版本如eDrive35L提供约526公里的CLTC续航里程，而eDrive40L版本则可达到约592公里。</li><li style=\"text-align: start;\">智能科技：i3配备了宝马最新的iDrive系统，支持连续语音识别、远程控制等功能，并且车辆内部设计有强调高科技元素的一体式曲面屏。</li><li style=\"text-align: start;\">用户体验：一些用户报告称，i3在操控性、驾驶舒适性和充电经济性方面表现出色。此外，车主们还赞赏其静音性能以及较低的充电成本。</li><li style=\"text-align: start;\">市场表现与争议：尽管i3受到了部分用户的喜爱，但也有一些负面评价，比如提到“油改电”导致空间利用不佳、智能化配置落后等问题。另外，由于市场竞争激烈，i3的价格也经历了波动，甚至出现了较大的折扣。</li><li style=\"text-align: start;\">召回事件：在过去几年中，宝马因不同问题对i3进行了几次召回，以解决潜在的安全隐患。</li><li style=\"text-align: start;\">停产信息：值得注意的是，宝马i3（MegaCity车型）在2024年正式停产，但之后又有新款i3 eDrive40L等型号上市。</li></ul><p style=\"text-align: start;\">总体来看，宝马i3是一款具有特色的电动车型，旨在提供一种融合了豪华感与环保理念的城市出行解决方案。然而，随着市场上新能源汽车竞争的加剧，消费者对于车辆的要求也在不断提高，这使得i3需要不断地适应市场变化来维持竞争力。</p>', '5座', '2020', '200L', '2.0T', '电车', 70, '黑色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (21, 10, 2, 16, 'http://localhost:9090/files/download/1744601178353-20210811094450445037208_8912392_22.jpg', '凯迪拉克CT5', '凯迪拉克CT5是一款中型豪华轿车，旨在为驾驶者提供卓越的性能和舒适的驾乘体验。', '<ul><li style=\"text-align: start;\">外观设计：CT5采用了凯迪拉克最新的家族式设计语言，拥有犀利的线条和动感的姿态，展现出一种现代而优雅的美感。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744601246550-OIP-C.jfif\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">内饰与配置：车内配备了高级材料和精致工艺，提供了丰富的科技配置，包括一个大型触摸屏信息娱乐系统、多种安全辅助系统等，营造出既舒适又高科技的驾乘环境。</li><li style=\"text-align: start;\">动力系统：CT5通常配备有不同规格的发动机选项，以满足不同消费者的需求。例如，高性能版本可能会搭载一台强劲的V6发动机，同时提供后驱或四驱版本供选择。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744601254957-20210811094450445037208_8912392_22.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">驾驶体验：CT5不仅在动力上表现出色，在操控性方面也得到了精心调校，无论是城市道路还是高速公路都能提供平稳且响应迅速的驾驶体验。</li><li style=\"text-align: start;\">价格与市场定位：作为一款中型豪华车，CT5的价格定位使其成为奥迪A4、宝马3系以及奔驰C级等车型的直接竞争对手。</li><li style=\"text-align: start;\">特殊版本：凯迪拉克还推出了CT5-V等更高性能版本，这些版本进一步增强了车辆的动力输出和操控性能，吸引了更多追求极致驾驶乐趣的消费者。</li></ul><p style=\"text-align: start;\">凯迪拉克CT5凭借其独特的设计风格、豪华的内饰、先进的技术和出色的性能，在竞争激烈的中型豪华车市场中占据了一席之地。无论是对于追求日常舒适性的家庭用户，还是渴望激情驾驶体验的年轻人来说，CT5都是一个值得考虑的选择。</p>', '5座', '2024', '200L', '2.5T', '95号', 100, '蓝色', 5, 10, 0, '可租');
INSERT INTO `car` VALUES (22, 7, 1, 13, 'http://localhost:9090/files/download/1744615615635-93702EEF2689876295B34F6D5A572BE92B2C87A0_size240_w1500_h1000.jpg', '东风日产', '东风日产以其丰富的产品线、可靠的质量和良好的售后服务赢得了众多消费者的青睐。', '<h3 style=\"text-align: start;\">亮点车型</h3><ol><li style=\"text-align: start;\">轩逸（Sylphy）轩逸作为东风日产的明星产品，是一款非常受欢迎的紧凑型轿车。它以宽敞的空间、舒适的驾乘体验以及燃油经济性著称。</li><li style=\"text-align: start;\">天籁（Teana）天籁是一款中级轿车，以其优雅的设计、豪华的内饰和出色的舒适性受到市场的欢迎。适合那些追求高品质生活并需要一辆既适合家庭又能在商务场合使用的车辆。</li><li style=\"text-align: start;\">奇骏（X-Trail）奇骏是一款紧凑型SUV，因其强大的越野能力、良好的通过性和较高的性价比而广受好评。对于喜欢户外探险或需要更多空间的家庭来说是一个不错的选择。</li><li style=\"text-align: start;\">逍客（Qashqai）逍客定位为小型SUV，结合了轿车的舒适性和SUV的实用性。它的设计时尚，驾驶灵活，非常适合城市环境中的日常使用。</li><li style=\"text-align: start;\">劲客（Kicks）劲客是一款小型SUV，主要面向年轻消费者群体。其特点是外观动感、配置丰富且价格亲民，是年轻人首辆车的理想选择之一。</li></ol><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744615700593-20210811094450445037208_8912392_22.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">品牌特点</h3><ul><li style=\"text-align: start;\">技术领先：东风日产不断引入日产全球领先的技术，如智能驾驶辅助系统、高效节能发动机等，提升产品的竞争力。</li><li style=\"text-align: start;\">质量保证：依托日产全球统一的质量管理体系，东风日产确保每一辆出厂的汽车都达到高标准的质量要求。</li><li style=\"text-align: start;\">客户服务：东风日产注重客户体验，提供全面的售前咨询、销售服务及售后保障，致力于为客户创造更多的价值。</li><li style=\"text-align: start;\">绿色环保：随着新能源汽车的发展趋势，东风日产也在积极推进电动化战略，推出了如轩逸·纯电等新能源车型，响应国家节能减排号召。</li></ul><p style=\"text-align: start;\">综上所述，东风日产凭借其多样化的产品系列、先进的技术和优质的服务，在中国市场中占据了重要的位置，并持续满足不同层次消费者的需求。无论是寻求经济实用的小型车，还是希望拥有高性能SUV的用户，都可以在东风日产找到合适的选择。</p><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744615712124-93702EEF2689876295B34F6D5A572BE92B2C87A0_size240_w1500_h1000.jpg\" alt=\"\" data-href=\"\" style=\"\"></p>', '5座', '2020', '200L', '1.5T', '92号', 80, '黑色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (23, 6, 1, 2, 'http://localhost:9090/files/download/1744615812979-R-C.jpg', '本田思域', '本田思域（Honda Civic）是一款在全球范围内广受欢迎的紧凑型轿车。', '<h3 style=\"text-align: start;\">设计与外观</h3><ul><li style=\"text-align: start;\">思域的设计通常强调简洁流畅的线条和动感的姿态。新款车型在保持经典元素的同时，引入了更多现代化的设计理念，使其看起来既时尚又不失稳重。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744615842336-下载.jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">内饰与舒适性</h3><ul><li style=\"text-align: start;\">内饰方面，新款思域注重提升车内的质感和科技感。采用了更高质量的材料，并且配备了诸如全液晶仪表盘、大尺寸中控触摸屏等高科技配置。</li><li style=\"text-align: start;\">车内空间布局合理，乘坐舒适度高，尤其是后排腿部空间得到了优化，适合长途旅行或日常通勤使用。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744615850769-R-C.jpg\" alt=\"\" data-href=\"\" style=\"\"></p><h3 style=\"text-align: start;\">动力系统</h3><ul><li style=\"text-align: start;\">根据不同的市场和地区，思域提供多种动力选择，包括传统的汽油发动机版本以及混合动力版本。</li><li style=\"text-align: start;\">新款车型可能搭载了一台1.5升涡轮增压四缸发动机，提供了不错的动力输出和平顺的驾驶体验。</li></ul><h3 style=\"text-align: start;\">安全配置</h3><ul><li style=\"text-align: start;\">本田为思域配备了丰富的主动安全技术，如碰撞缓解制动系统、车道保持辅助系统、自适应巡航控制等，旨在提高行车安全性。</li></ul><h3 style=\"text-align: start;\">燃油经济性</h3><ul><li style=\"text-align: start;\">思域以其优异的燃油经济性闻名，尤其是在城市道路上的表现尤为突出，这使得它成为那些关注油耗成本消费者的理想选择。</li></ul><h3 style=\"text-align: start;\">市场定位与竞争</h3><ul><li style=\"text-align: start;\">思域定位于紧凑型轿车市场，直接竞争对手包括丰田卡罗拉、马自达3、大众速腾等同级别车型。凭借其全面的产品力，思域在市场上一直保持着较高的竞争力。</li></ul><p style=\"text-align: start;\">总的来说，本田思域不仅是一辆性价比极高的家用轿车，同时也因其运动化的外观设计和操控性能吸引了不少年轻消费者的目光。无论是对于追求实用性的家庭用户还是热爱驾驶乐趣的年轻人来说，思域都是一个非常值得考虑的选择。</p>', '五座', '2019', '200L', '2.0T', '92号', 80, '红色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (24, 4, 4, 8, 'http://localhost:9090/files/download/1744616055579-OIP-C (1).jpg', '别克GL8', '\n别克GL8是中国市场上非常受欢迎的一款豪华MPV（多用途车），由上汽通用汽车制造。', '<h3 style=\"text-align: start;\">车型特点</h3><ul><li style=\"text-align: start;\">外观设计：别克GL8拥有大气稳重的设计风格，车身线条流畅且富有力量感，前脸采用了别克家族式的飞翼式进气格栅，整体造型既体现了豪华感又不失现代气息。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744616077307-下载 (1).jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><ul><li style=\"text-align: start;\">内饰与空间：车内采用高级材质装饰，营造出温馨而豪华的氛围。座椅布局灵活多变，通常提供7座或更宽敞的4座版本，为乘客提供了极为舒适的乘坐环境。特别是第二排座椅，常被称为“航空级”座椅，配备了电动调节、加热、通风及按摩功能，极大地提升了长途旅行的舒适度。</li><li style=\"text-align: start;\">科技配置：别克GL8配备了丰富的高科技配置，如高清触摸屏娱乐系统、全景天窗、360度全景影像、智能语音助手等。此外，还搭载了多种主动安全技术，如自动紧急刹车系统、车道偏离预警系统等，提高了行车安全性。</li><li style=\"text-align: start;\">动力系统：根据不同版本，别克GL8提供了多种动力选项，包括高效节能的涡轮增压发动机，匹配9速手自一体变速箱，确保了强劲的动力输出和平顺的换挡体验。</li></ul><p style=\"text-align: start;\"><img src=\"http://localhost:9090/files/download/1744616087841-OIP-C (1).jpg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><h3 style=\"text-align: start;\">市场定位与优势</h3><ul><li style=\"text-align: start;\">别克GL8主要定位于中高端MPV市场，是许多企业和机构用于商务接待的首选车型之一。同时，由于其出色的舒适性和实用性，也受到了大家庭用户的喜爱。</li><li style=\"text-align: start;\">在中国市场，别克GL8几乎没有直接竞争对手能够匹敌其在豪华MPV领域的地位，这得益于其多年来积累的良好口碑和持续的产品升级。</li></ul><h3 style=\"text-align: start;\">最新动态</h3><p style=\"text-align: start;\">尽管没有具体提到最新款GL8的具体发布日期或详细改动，但可以预期的是，随着市场需求和技术进步，别克会不断更新GL8以保持其竞争力，比如通过引入更多智能化配置、提升燃油效率或是优化内部空间设计等方式来吸引消费者。</p><p style=\"text-align: start;\">总的来说，别克GL8是一款集豪华、舒适与实用于一身的MPV，无论是作为商务用途还是家庭使用都非常合适。如果你正在寻找一款既能满足工作需要又能照顾到家人出行需求的车辆，那么别克GL8无疑是一个值得考虑的选择。</p>', '七座', '2024', '400L', '2.5T', '95号', 300, '白色', 0, 10, 0, '可租');
INSERT INTO `car` VALUES (25, 11, 5, 18, 'http://localhost:9090/files/download/1744365052891-Snipaste_2025-04-11_17-50-44.png', '雷克萨斯LM', '雷克萨斯LM是一款豪华MPV，以其极致的舒适性、精致的内饰和高端配置闻名', '<p>一款雷克萨斯豪华的MPV</p><p>雷克萨斯中国于2019上海国际车展全球首发豪华MPV — 雷克萨斯LM。<sup><em> [1]</em></sup>这是继旗舰级豪华轿车LS、旗舰级豪华GT轿跑LC、全尺寸豪华SUV LX和豪华游艇LY之后<sup><em> [2]</em></sup>，雷克萨斯推出的第五款旗舰产品。<sup><em> [3]</em></sup></p><p>2023年4月18日，全新一代雷克萨斯LM于2023上海国际车展正式全球首发。<sup> [19]</sup></p><p><img src=\"http://localhost:9090/files/download/1744365292325-Snipaste_2025-04-11_17-50-44.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(51, 51, 51); background-color: rgb(255, 255, 255); font-size: 14px;\">雷克萨斯LM配有全系车型中最大的家族式纺锤形格栅，并首次采用镀铬装饰。标志性L型矩阵式LED前车灯令视野更为明晰开阔，融合B柱双箭头流线型设计，带来美学平衡，连同贯穿式组合尾灯，赋予雷克萨斯LM豪华质感</span></p>', '5座', '2023', '100L', '2.0T', '95号', 300, '银色', 2, 0, 1, '可租');

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '汽车类型' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (1, '经济型');
INSERT INTO `category` VALUES (2, '舒适型');
INSERT INTO `category` VALUES (3, 'SUV');
INSERT INTO `category` VALUES (4, '商务型');
INSERT INTO `category` VALUES (5, '豪华型');
INSERT INTO `category` VALUES (6, '越野型');

-- ----------------------------
-- Table structure for city
-- ----------------------------
DROP TABLE IF EXISTS `city`;
CREATE TABLE `city`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地点名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '城市信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of city
-- ----------------------------
INSERT INTO `city` VALUES (1, '上海');
INSERT INTO `city` VALUES (2, '北京');
INSERT INTO `city` VALUES (3, '深圳');
INSERT INTO `city` VALUES (4, '广州');
INSERT INTO `city` VALUES (5, '三亚');
INSERT INTO `city` VALUES (7, '杭州');
INSERT INTO `city` VALUES (8, '成都');
INSERT INTO `city` VALUES (9, '重庆');
INSERT INTO `city` VALUES (10, '武汉');
INSERT INTO `city` VALUES (13, '南京');
INSERT INTO `city` VALUES (14, '长沙');
INSERT INTO `city` VALUES (16, '西安');
INSERT INTO `city` VALUES (17, '郑州');
INSERT INTO `city` VALUES (18, '大理');
INSERT INTO `city` VALUES (19, '青岛');
INSERT INTO `city` VALUES (22, '合肥');
INSERT INTO `city` VALUES (23, '天津');

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID',
  `car_id` int NULL DEFAULT NULL COMMENT '汽车ID',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '收藏时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户收藏' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (10, 2, 25, '2025-11-11 17:32:16');

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '内容',
  `user_id` int NULL DEFAULT NULL COMMENT '评论人',
  `pid` int NULL DEFAULT NULL COMMENT '父级ID',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '评论时间',
  `forum_id` int NULL DEFAULT NULL COMMENT '帖子ID',
  `root_id` int NULL DEFAULT NULL COMMENT '根节点ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '评论信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------
INSERT INTO `comment` VALUES (11, '宁波，一座拥有传奇色彩的城市', 2, NULL, '2025-10-29 17:12:07', 8, NULL);
INSERT INTO `comment` VALUES (16, '44444', 2, 11, '2025-10-29 17:13:12', 8, 11);
INSERT INTO `comment` VALUES (18, '66666', 2, 16, '2025-10-29 17:13:18', 8, 11);
INSERT INTO `comment` VALUES (19, '非常好', 2, 11, '2025-11-11 17:24:27', 8, 11);
INSERT INTO `comment` VALUES (20, '凹凸租车建议使用其他GL8商用车、丰田海狮', 2, NULL, '2025-11-11 17:24:37', 8, NULL);

-- ----------------------------
-- Table structure for forum
-- ----------------------------
DROP TABLE IF EXISTS `forum`;
CREATE TABLE `forum`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '发布人id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '封面',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  `count` int NULL DEFAULT NULL COMMENT '阅读量',
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '状态',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '理由',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '帖子信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of forum
-- ----------------------------
INSERT INTO `forum` VALUES (1, 2, '订了元PLUS智驾版，开心', '<p style=\"text-align: justify;\">选元PLUS的原因是，比亚迪算是比较久，有历史的品牌，这是相对于新势力来说。比亚迪在设计、某些功能上，都是经过深思熟虑才上的，感觉新势力的宣传，噱头占大部分，严重偏科一些功能，甚至还做其它领域的东西，能用到的场景不多，相对来说其它配置就弱一些， 花一样的钱，我还是愿意选个各方面都成熟的。</p><p style=\"text-align: justify;\"><img src=\"http://localhost:9090/files/download/1744366736591-Snipaste_2025-04-11_17-43-18.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: justify;\">智驾方面，试驾过了，还是挺震惊的，29个传感器，相对于以前传感器比较少的带驾驶辅助的老车型，反应速度挺快，以前偶尔开车出个远门，手脚一直用，放松不了，挺累，有了智驾跑长途会非常惬意，还有自动紧急制动系统，这个功能是我买车的刚需，有次开朋友的车走神，就是自动紧急制动系统生效了，不怕一万就怕万一，然后就是自动泊车，试驾的时候演示了好几种泊车方式，对于我那个倒车不怎么样的媳妇，简直是救星，智驾还有好多功能，都挺重要的。感觉在以前算得上亮点的配置，在元PLUS上面都不算亮点了，都已经是基本配置了，然后是售后，到处都是比亚迪的店，也完全不用担心</p><p style=\"text-align: justify;\">比亚迪的e平台3.0和八合一电动力总成，百公里电耗很低，长期算下来非常省，有些车友对这个可能了解不多，或者也对比了，发现百公里其它车型也就比元PLUS多费个一两度，实际差距只会比这个更大，电池也很给力，动力电池用的自家电池，相比某些车型用一些小厂电池，可以说非常放心了，寿命等等都要好不少，CTB电池车身一体化技术，地盘不像其它车型那样，电池在底盘下面突出很多，通过性很好，并且因为CTB电池车身一体化技术，车内头部空间也很足，还有热泵空调，NFC车钥匙，手机无线充电和外放电功能也有</p><p style=\"text-align: justify;\"><img src=\"http://localhost:9090/files/download/1744366726813-Snipaste_2025-04-09_14-33-04.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: justify;\"><img src=\"http://localhost:9090/files/download/1744094778541-820_ChxknGfZKv2ALq8UAB1q_zDX9y4168.jpg\" alt=\"\" data-href=\"\" style=\"\"></p><p style=\"text-align: justify;\"><img src=\"http://localhost:9090/files/download/1744094783603-820_Chtk2GfZKv6AS1_5AB5xiuLGX08044.jpg\" alt=\"\" data-href=\"\" style=\"\"></p>', 'http://localhost:9090/files/download/1744366720441-Snipaste_2025-04-11_17-43-18.png', '2025-10-29 14:46:25', 3, '通过', NULL);
INSERT INTO `forum` VALUES (2, 2, '这唐L谁看了不模糊啊', '<p><span style=\"color: rgb(17, 30, 54); font-size: 16px;\">今天丈母娘让我去买酱油，顺便我就去了隔壁的王朝店看了最近很火的唐L了</span></p><p><img src=\"http://localhost:9090/files/download/1744366705986-Snipaste_2025-04-11_10-16-22.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(102, 109, 127); font-size: 16px;\">上手的感觉还是不错的，方向盘的回位很准确手感也挺不错的，就是他们给我套了个方向盘套子怕我弄脏吗？</span></p><p><img src=\"http://localhost:9090/files/download/1744366712615-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(102, 109, 127); font-size: 16px;\">看看这个大前脸还是十分的帅气的，封闭的前脸怎么看都是虎视眈眈的感觉，而且车灯很有线条的感觉运动感十足</span></p>', 'http://localhost:9090/files/download/1744592649968-202103201001.jpg', '2025-10-29 14:46:25', 0, '通过', NULL);
INSERT INTO `forum` VALUES (3, 2, '昊铂HL深度试驾的感受：好开、好用、好坐', '<p><span style=\"color: rgb(17, 30, 54); font-size: 16px;\">在快节奏的现代生活中，汽车已远超交通工具的原始定义，它代表着车主的喜好、情绪价值，甚至车主一种独特的生活态度。承蒙广汽昊铂领导的厚爱，我被推荐成为昊铂HL超凡品鉴官之一，能为昊铂HL上市尽一份绵薄之力，我倍感荣幸。</span><img src=\"http://localhost:9090/files/download/1744095087237-820_ChtlyGfi0ImAb4ZKAAbWImjByB4964.jpg\" alt=\"\" data-href=\"\" style=\"\"/></p><p>直观感受：大，亮，豪<img src=\"http://localhost:9090/files/download/1744095100003-820_ChxoHmfi0ImAfVz2ABXKPWuw_HI282.jpg\" alt=\"\" data-href=\"\" style=\"\"/></p><p>作为昊铂HT车主，第一眼看到昊铂HL，给了我不少惊喜，最直观的感受，简单概括为三个字，大，亮，豪。</p><p> “大”，昊铂HL的车身尺寸为5126×1990×1750mm，这一尺寸在同级别车型中具有明显优势。带全家去郊区玩，三排座放倒，帐篷、野餐垫、烧烤架全塞进去还有富余。最爽的是二排座椅一键就能调成127.5度的“太空躺”姿势，孩子上车就睡觉。</p><p><img src=\"http://localhost:9090/files/download/1744366382848-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p>', 'http://localhost:9090/files/download/1744366371772-Snipaste_2025-04-11_17-41-07.png', '2025-10-29 14:46:25', 2, '通过', NULL);
INSERT INTO `forum` VALUES (4, 2, '体验了新H5黑武士版本，说下真实感受', '<p><span style=\"color: rgb(17, 30, 54); font-size: 16px;\">网上选车的时候被新H5黑武士版本的颜值圈了粉，这次长城听劝了，刚好4S店离我们公司不远，昨天下午趁着公司不忙就去试驾了一把，本以为没预约试驾不上的，结果4S店的工作效率还挺高，到店后等了不到20分钟就给安排上了试驾。</span></p><p><img src=\"http://localhost:9090/files/download/1744366307744-Snipaste_2025-04-11_17-43-18.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p><span style=\"color: rgb(17, 30, 54); font-size: 16px;\">这车的真实观感要比网上看着更有压迫感，第一反应就是大，不过由于前脸轮毂和行李架都给做了黑化处理，底盘间隙又提高了29mm，车虽大，却不会显得笨重。大方盒子造型硬派越野范儿拿捏得死死的，我觉得这种车应该会符合绝大多数男车主的审美吧。</span></p><p><img src=\"http://localhost:9090/files/download/1744366314868-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p>', 'http://localhost:9090/files/download/1744366287427-Snipaste_2025-04-11_10-16-22.png', '2025-10-29 14:46:25', 5, '通过', NULL);
INSERT INTO `forum` VALUES (5, 5, '我放弃了宝马X5，选择了操控性更好的福特探险者', '<p>嘿，各位老铁，今儿个我来聊聊我的车——探险者昆仑巅峰版。说来也是自己懒惰，这车都提了这么长的时间了，我都还没好好谈谈这车如何，现在这车我也开了快7000公里了，各种路况都走过，之前还跟朋友一起去内蒙自驾过，算是对这车的有发言权了。<br><img src=\"http://localhost:9090/files/download/1744366259094-Snipaste_2025-04-09_14-31-27.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p><p>先说当初为啥买探险者吧，选车那会儿，我可是对比了不少车，眼睛都快挑花了。一开始相中的是我们本地一台二手宝马X5，22款尊享，3万公里出头，售价47个。买X5嘛，图的就是它的那种豪华感和纵置后驱布局带来的优秀操控。车我当时也去看了，确实挺新的，全车原版原漆，内饰质感看着也很好，开了一圈，加速不说多快但也勉强可以，操控是真的好，转向的时候悬架支撑性很足，就是临到掏钱的时候就有点犹豫了，毕竟花快50万买个别人开过的二手车，心里还是有点不能接受。正当我犹豫不决的时候，我一销售朋友给我推荐了探险者昆仑巅峰版，说这车的操控跟宝马X5一样优秀，落地也就四十来万，同样是纵置后驱，内饰还比X5还来得豪华。听他这么说，我赶紧找了个周末去看了看探险者实车，确实很帅，车身颜色特别亮眼，不是那种张扬的艳，而是带着点野性和运动感。车内的各种细节做得很好，皮质和翻毛皮混搭的座椅，摸着那叫一个舒服，橙色的缝线看着特有活力，还有这高清大连屏，独特的昆仑山专属LOGO、迎宾踏板、种种细节处理得相当到位，看着就高级。</p><p><img src=\"http://localhost:9090/files/download/1744366264717-Snipaste_2025-04-11_17-43-18.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/></p>', 'http://localhost:9090/files/download/1744366252499-Snipaste_2025-04-11_17-50-44.png', '2025-10-29 14:46:25', 20, '通过', NULL);
INSERT INTO `forum` VALUES (6, 5, '50元一天租车真的吗？便宜靠谱租车平台推荐', '<p><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">互联网时代中线上租车服务的呈现为诸多人带来了便利，然而租车是需要一定成本的。不同租车公司的租赁价格是截然不同的。在诸多的宣传推广当中，</span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\">50元一天租车真的吗？</span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">作为资深租客在此，不得不提醒大家一定不要盲目的根据价格的高低来选择，以免存在很多隐形消费而导致租车费用的增加。</span></p><p><img src=\"http://localhost:9090/files/download/1744587988748-image.png\" alt=\"\" data-href=\"\" style=\"width: 567.99px;height: 368.22px;\"/><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\">慎选租车平台<br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">价格战之下，呈现出的是难以保障的车辆品质以及服务。因此对于租客来说，首先需要关注的是选择哪一个租车平台比较可靠，慎选平台，才能够保障租赁价格的合理性以及可靠性。毕竟对于租车来说所产生的不仅仅是租赁费用，还涉及到其他的一些费用，比如押金，保险费用等。在众多的租车平台当中，凹凸租车租赁价格基础之上不存在隐形消费。这样的平台才是值得我们租客选择的，毕竟曾经我也因为贪图便宜选择了一些低价的租车平台，然而最终没想到后期涉及到很多的隐形费用，导致租车费用成倍增加。<br></span></p><p><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\">了解平台实力<br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">即使是同款车型，在不同平台当中的租赁费用也是不同的，之所以造成租赁价格的不同是有很多原因造成的，其中包括车型的品质以及租赁的时间长短等各种原因都会影响到租赁价格。在这里需要提醒大家不要盲目选择一些价格比较低的租车服务，而是要深入了解租车平台的实力。纵观众多的租车平台凹凸租车平台是占有一定优势的，在平台当中所有的车辆都是整合线下资源而来的，因此能够保障较低的成本。在低成本的优势之下，能够为租客提供比较合理价格的租车服务。<br></span></p><p><img src=\"https://at-images.oss-cn-hangzhou.aliyuncs.com/pcWebService/imageFile/1672286166908.png\" alt=\"\" data-href=\"\" style=\"\"/><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\">50元一天租车真的吗<br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">在凹凸租车平台当中有各种各样的车型，能够满足租车人的需求。不过在该平台当中，为了保障租客的权益以及驾驶的体验，所以不是所有的私家车都能够在该平台进行出租，而是有一定的限制，所以大家在租车时不用担心车辆会出现任何的问题而影响到驾驶体验。不同的车型所需要的租赁价格是不同的，50元是能够租一天的车辆，这关键要看你所要租赁的车辆是哪一种，凹凸租车APP有万款车型，不同车型有不同的报价，可根据自己的实际需求来选车；另外可查看这一篇《</span><a href=\"https://www.atzuche.com/news/310100-default-2848/\" target=\"_blank\" style=\"text-align: start;\">租车一天大概多少钱</a><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">》介绍比较详细的各个车型的报价。</span></p>', 'http://localhost:9090/files/download/1744588007466-1672286133690.png', '2025-10-29 14:46:25', 5, '通过', NULL);
INSERT INTO `forum` VALUES (7, 6, '广州租车婚车如何选择', '<p><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">婚车作为婚礼仪式的牌面，往往第一眼就能给人留下深刻的印象，因此婚车的选择是一个十分重要的决定，需要经过慎重的考虑。广州租车针对这一点总结了一些有关婚车方面的知识供大家参考，希望能够帮助到大家。<br></span><img src=\"https://at-images.oss-cn-hangzhou.aliyuncs.com/pcWebService/imageFile/1627033105989.jpeg\" alt=\"\" data-href=\"\" style=\"\"/><br><span style=\"color: rgb(51, 51, 51); font-size: 14px;\"> 首先是婚车的质量。<br><br> 新人租婚车要注意的条件之一就是婚车的质量。所以需要看租的婚车。如果真的看不到实体婚车，那么你的眼睛也要有亮点，不要被漂亮的婚车照片迷惑。那些漂亮的图片可能是从一些杂志上扫描出来的。所以好的办法就是让婚庆公司给你看真实的照片，因为只有从真实的照片你才能分辨出车辆的新旧程度，新人一定要注意！<br><br> 其次是计费标准。<br><br>与此同时，新人还应该注意的一点是，与你的租金直接相关的是婚车的收费标准。当你签订婚车租赁协议时，重要的是车的日限公里数和超过限数后的计费情况。为避免有临时事情而无法及时还车，我们还应了解续租规则和超过租赁时间的计费规则，以免与广州租车公司发生其他情况。拥有一份正式的租赁合同才是您的安全保障哦，这样在出现特殊情况后好有一份好的凭证，不会有太大的分歧。<br><br>上述是广州租车针对婚车选择这方面总结的一些知识，希望能够帮助到有需要的新人。婚车租赁的话可以选择凹凸租车，凹凸租车车型众多，价格透明，车况良好，无隐形消费，值得选择。</span></p>', 'http://localhost:9090/files/download/1744588073169-1627033105989.jpeg', '2025-10-29 14:46:25', 10, '通过', NULL);
INSERT INTO `forum` VALUES (8, 6, '成都租车去宁波如何选择车型', '<p><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">宁波，一座拥有传奇色彩的城市。这个城市有许多值得一看的地方，奉化溪口，河姆渡遗址，保国寺，天一阁，东钱湖，月湖等等，当然也有许多人从成都赶回宁波见家人或出差，所以有时从成都租车去宁波会更方便，为自己节省了不少时间和精力。所以，从成都租车到宁波，我们应该选择什么样的车型，他的价格是多少？咱们往下看。<br></span><img src=\"https://at-images.oss-cn-hangzhou.aliyuncs.com/pcWebService/imageFile/1626853429631.jpeg\" alt=\"\" data-href=\"\" style=\"width: 100%;\"/><br><span style=\"color: rgb(51, 51, 51); font-size: 14px;\"> 从成都租车到宁波有很多选择。凹凸租车建议使用其他GL8商用车、丰田海狮、丰田考斯特、公交车。车型的使用主要是根据人数或者对车辆的特殊要求来决定的。一般来说，6人以下的客户推荐使用别克GL8。别克GL8适合这种距离不远的路程，舒适豪华，价格合适。如果你对车辆要求高，可以租丰田埃尔法。丰田埃尔法在商务会议领导和明星活动租车中被更多的明星使用。丰田埃尔法档次高，适合高要求使用，深受明星喜爱。<br><br> 若人数稍多一点，成都租车公司建议使用丰田海狮和丰田考斯特，这两种车型的乘客人数一般在14-18人之间，而丰田考斯特的乘客人数则在19-23和26座之间，如果人数较多，这两种车型都比较适合。丰田海狮车型外观较高端，而丰田考斯特的外观较大气，丰田考斯特的车内活动空间较大，乘坐舒适度也差不多。</span></p>', 'http://localhost:9090/files/download/1744592632379-2021032476.jpg', '2025-10-29 14:46:25', 75, '通过', NULL);
INSERT INTO `forum` VALUES (9, 6, '汕头租车手续及注意事项', '<p style=\"text-align: start;\">汕头租车针对部分不太懂租车手续的，却又要租车需求的朋友，总结了一些租车的手续以及注意事项。</p><p style=\"text-align: start;\"><img src=\"https://at-images.oss-cn-hangzhou.aliyuncs.com/pcWebService/imageFile/1626253480959.jpeg\" alt=\"\" data-href=\"\" style=\"\"><br>　　一、租赁汽车需要以下手续：<br>　　1.证件要求：初次取车时，请出示有效身份证明文件、本人的国内有效驾驶证、信用卡(本人)；<br>　　2、因违反规定等后续处理，上述证件，有效期至少须在当次租期一个月以上；身份证须经公安机关及其他有关部门核实，确认结果与客户身份、头像相符；<br>　　3、信用卡担保：如果你没有达到要求的信用卡，可以请亲友为你提供担保，担保人对你租车期间发生的一切费用和责任承担无限连带责任。<br>　　4、担保人需要有足够信用额度的有效信用卡代您刷取租车预授权或定金，并须携带有效身份证原件与您共同签署租车合同；<br>　　二、汽车租赁注意事项：<br>　　1、提前试车。为保证安全，同时也避免交车时产生不必要的麻烦，试驾是必要的程序，通过试车，汕头租车公司可以检查租车人的驾驶技巧，租车人可以了解车辆的各项性能。<br>　　2、违章和事故处理。很多租车人开着汽车随意闯红灯、乱停乱停，以为租车公司会为自己的违法行为埋单，其实情况并非如此，按照规定，在租车期间违章的话，根据规定，直接将违章记录和罚款转到租车人的驾驶证上。<br>　　3、记住你租车的汕头租车公司的服务电话。如在驾驶过程中发生各种意外事故，建议租车人先报告交通警察，然后通知租车公司。<br>4、汽车租赁保险。基本险是在租车时购买的，是对较大费用的保险事故提供基本保障，有些小事故没有被包括在内，如果需要更全面的保障，最好同时购买不计免赔险。<br>上述是汕头租车的相关手续以及租车注意事项，如果依旧还有疑惑的话，可以在凹凸租车上进行相关信息的查询，实时更新一手信息。</p>', 'http://localhost:9090/files/download/1744687936402-93702EEF2689876295B34F6D5A572BE92B2C87A0_size240_w1500_h1000.jpg', '2025-10-29 14:46:25', 15, '违规', '有违禁内容');

-- ----------------------------
-- Table structure for information
-- ----------------------------
DROP TABLE IF EXISTS `information`;
CREATE TABLE `information`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布日期',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '图片',
  `read_count` int NULL DEFAULT NULL COMMENT '浏览量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '汽车资讯' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of information
-- ----------------------------
INSERT INTO `information` VALUES (2, '租车需要注意的事项,怎么样租车不踩坑？', '<p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">随着经济的发展和人民生活水平的提高，租车已成为人们出行的重要方式之一。租车不仅可以帮助我们解决临时出行需求，还可以节省时间和成本。然而，在租车过程中需要注意一些事项，以确保行程顺利、安全。本文将指导租车时需要注意的事项，包括车辆检查、保险条款、驾驶证件、油费和维修费用等方面。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366092876-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>一、车辆检查</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">在租车前，应对车辆进行仔细检查，以确保车辆状况良好。以下是需要注意的方面：<br>1. 车漆：检查车漆是否光滑、有无划痕或碰撞痕迹。<br>2. 轮胎：检查轮胎磨损程度和气压是否正常，确保行驶安全。<br>3. 刹车：检查刹车系统是否灵敏，制动距离是否符合标准。<br>4. 灯光：检查前后灯、转向灯、制动灯等是否正常工作。<br>5. 油水：检查机油、冷却液、玻璃水等是否充足，如有需要请及时添加。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366103925-Snipaste_2025-04-11_17-43-18.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>二、保险条款</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">租车时，应了解保险条款，以便在出现交通事故时可以及时处理。以下是需要注意的方面：<br>1. 保险种类：了解保险种类和保障范围，选择适合自己的保险。<br>2. 保险费用：确认保险费用和承担方，以免租车过程中产生不必要的纠纷。<br>3. 报案流程：熟悉报案流程和所需材料，以便在出现交通事故后及时报案并处理。<br></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>三、驾驶证件</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">驾驶证件是租车过程中必须携带的重要证件之一，否则将违反相关规定。以下是需要注意的方面：<br>1. 有效证件：请确保您携带有效的驾驶证件（身份证、驾驶证等），以便在租车和驾驶过程中使用。<br>2. 年龄限制：请注意租车公司对驾驶员年龄的限制，一般要求在18-60岁之间。<br>3. 驾驶证件：租车公司可能会要求您提供驾驶证副本或驾驶证件照片等材料，请提前准备。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366109777-Snipaste_2025-04-11_17-50-44.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>四、油费</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">在租车时，油费需要明确，并在行程结束后支付实际油费。以下是需要注意的方面：<br>1. 油量确认：在租车前，请确认车辆油量状况并拍照留证，以避免还车时产生不必要的纠纷。<br>2. 油耗计算：了解车辆的油耗情况，以便估算行程所需的油量。还车时，如果油量不足应及时补充油量至租车公司要求的标准。<br>3. 油费支付：在行程结束后，请将实际油费支付给租车公司或相关负责人，以免产生费用纠纷。<br></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>五、维修费用</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">在租车时，应了解车辆维修费用如何划分，避免在维修时出现纠纷。以下是需要注意的方面：<br>1. 维修责任：如果车辆在租期内出现故障或损坏，应先了解维修责任的划分情况。一般来说，租车公司会承担车辆因事故或人为损坏导致的维修费用，但对于自然磨损或本身存在的质量问题可能不负责。<br>2. 维修费用承担：如果车辆故障或损坏是由客户自身原因导致的，客户可能需要承担相应的维修费用。因此，在租车前应详细了解维修费用的承担情况。<br>3. 维修流程：熟悉维修流程和所需时间，以便在车辆出现故障或损坏时能够及时处理。如果需要维修服务，请联系租车公司或相关负责人，并按照指示进行操作。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366207829-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">总之，租车过程中需要注意的事项包括车辆检查、保险条款、驾驶证件、油费和维修费用等方面。只有全面了解这些事项，才能更好地保障我们的出行安全和顺利。希望本文能对大家租车时提供一些帮助。</span></p>', '2025-10-23 17:50:35', 'http://localhost:9090/files/download/1744535383108-news-6.jpg', 0);
INSERT INTO `information` VALUES (3, '商务车租赁公司哪家好？', '<p style=\"text-align: start; line-height: 2;\">随着商务车需求的增长，商务车租赁市场也日益繁荣。在众多商务车租赁公司中，凹凸租车以其独特的优势脱颖而出。本文将带您了解凹凸租车的优势，以及在选择商务车租赁公司时，如何充分利用这些优势做出明智的决策。</p><p style=\"text-align: start; line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366051174-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"><br><span style=\"color: inherit; background-color: transparent; font-size: 14px;\"><strong>一、轻松租车：专业可靠的商务车租赁品牌</strong></span><br>轻松租车自成立以来，不断发展壮大，成为国内商务车租赁行业的佼佼者。凭借其专业可靠的服务、丰富的车型和车辆优势，以及遍布全国的服务网络，凹凸租车赢得了众多客户的青睐</p><p style=\"text-align: start; line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366069749-Snipaste_2025-04-11_17-41-07.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>二、服务优势：凹凸租车为您提供多元化、高品质服务</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">1.车型丰富：凹凸租车提供从小型轿车到大型商务车等多种车型，满足您不同的商务出行需求。无论是小型会议还是大型活动，凹凸租车都能为您提供合适的车型。<br>2.服务态度：凹凸租车始终秉承客户至上的服务理念，为您提供热情、专业的服务。从预定到还车，我们的工作人员都会竭诚为您提供帮助。<br>3.车内设施：凹凸租车的商务车配置高端，车内空间宽敞，座椅舒适，为您提供舒适的乘坐体验。</span></p><p style=\"text-align: start; line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744366076477-Snipaste_2025-04-11_10-16-22.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><strong>三、客户点评：听听他们的声音，了解凹凸租车的服务优势</strong></span><span style=\"color: rgb(51, 51, 51); background-color: transparent; font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">为了让您更直观地了解凹凸租车的服务优势，我们随机选取了部分客户进行采访。以下是他们的点评：<br>1.李先生，某科技公司总经理：“凹凸租车的车型丰富，服务态度非常好，为我们公司的商务出行提供了很大便利。驾驶员也非常专业，让人感到安心。”<br>2.王女士，某广告公司策划经理：“我非常满意凹凸租车的服务。车内设施很豪华，为我们公司的客户提供了很好的印象。而且他们的预定和结算流程非常便捷，大大节省了我们的时间。”<br>3.张先生，某大型企业行政主管：“自从开始使用凹凸租车，我们的商务出行变得更加省心。在全国各地都有他们的服务网点，让我们出差在外地也不用担心找不到好的租车公司。”</span></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: inherit; background-color: transparent; font-size: 14px;\"><strong>四、结语：选择凹凸租车，让商务出行变得更简单、更便捷</strong></span><br>通过本文的介绍，您已经对凹凸租车的优势有了更深入的了解。作为一个专业可靠的商务车租赁公司，凹凸租车在车型、服务态度和车内设施等方面都具有明显的优势。不仅如此，我们还为您精选了部分客户点评，让您从真实的声音中感受凹凸租车的服务魅力。</p><p style=\"text-align: start; line-height: 2;\"><br>当您在选择商务车租赁公司时，不妨考虑凹凸租车。我们将竭诚为您提供高品质、多元化的服务，让您的商务出行变得更加简单、便捷。在凹凸租车的陪伴下，您的每一次商务出行都将变得更加愉快</p>', '2025-10-23 17:50:35', 'http://localhost:9090/files/download/1744535377433-news-5.jpg', 0);
INSERT INTO `information` VALUES (5, '租车需要什么手续以及费用？新手租车指南', '<p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">随着旅游业的不断发展，租车服务越来越受到人们的欢迎。对于许多旅行者来说，租车是一种灵活、方便的出行方式，可以自由安排行程，更好地享受旅途。本文将详细介绍租车需要的手续和费用，帮助您更好地了解租车行业。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365974829-Snipaste_2025-04-11_17-43-18.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>一、租车需要的手续</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">1. 租车证件要求<br>在租车前，您需要准备好以下证件：<br>• 有效身份证件（身份证、护照或驾驶证等）<br>• 有效驾驶证件（驾驶执照）<br>• 信用卡或借记卡，以支付租车费用<br>2. 租车手续流程<br>租车手续流程一般包括以下步骤：<br>（1）选择租车公司：首先需要选择一家信誉良好、价格合理的租车公司，可以在网上搜索租车公司，比较各家的价格、车型和口碑。<br>（2）预定车辆：在选好租车公司后，需要提前预定车辆，选择车型、取车时间和地点等。<br>（3）签订合同：在预定车辆后，需要与租车公司签订租赁合同，合同中会明确双方的权利和义务，以及租车费用、押金、保险等事项。<br>（4）取车：在合同签订后，需要在约定时间内到租车公司指定的地点取车。在取车时，需要对车辆进行仔细的检查，确保车辆状况良好。<br>（5）还车：在用完车辆后，需要按时将车辆归还到租车公司指定的地点。在还车时，需要对车辆进行清理和检查，确保车辆无损坏。<br>3. 注意事项<br>在租车时，需要注意以下几点：<br>• 在签订合同时，要仔细阅读合同条款，确保了解双方的权利和义务。<br>• 在取车时，要对车辆进行仔细检查，确保车辆状况良好。<br>• 在还车时，要仔细检查车辆是否有损坏，并及时与租车公司联系。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365982361-Snipaste_2025-04-11_17-42-15.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>二、租车的费用</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">1. 租金计算方式<br>租车的费用主要包括租金、押金、保险等。租金是根据车型、租赁时间和公里数等因素来计算的。一般来说，租车公司会提供每日租金和总租金两种方式，每日租金是按天数计算租金，总租金是按租赁时间计算租金。在签订合同时，要仔细了解租金计算方式，并确认租金金额是否合理。<br>2. 押金及退还方式<br>在租车时，通常需要支付一定数额的押金。押金的金额取决于车型、租赁时间和信用记录等因素。在归还车辆并确认无损坏后，租车公司会退还押金。需要注意的是，押金退还时间可能有所不同，需要仔细阅读合同中的相关条款。<br>3. 保险及赔付责任<br>在租车时，租车公司通常会提供基本的保险服务。最基本的保险是碰撞险，用于赔偿车辆损坏的维修费用。此外，还有第三者责任险等其他保险可供选择。在签订合同时，要仔细了解保险条款和赔付责任，确保自己了解保险的覆盖范围和赔付流程。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365990265-Snipaste_2025-04-11_17-52-24.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>三、其他注意事项</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">1. 异地还车是否需要额外费用<br>在租车时，如果选择异地还车，可能会产生额外的费用。因此，在选择租车公司时，需要询问异地还车的规定和费用情况。<br>2. 租车期间发生事故的责任划分<br>在租车期间发生事故时，要根据保险条款和合同约定来确定责任划分。一般来说，如果事故是由于承租人的过错造成的，承租人要承担相应的责任和费用。如果事故是由于租车公司的过错造成的，租车公司要承担相应的责任和费用。<br>3. 租车的安全性注意事项<br>在租车期间，要遵守交通规则和安全驾驶。要注意检查车辆的安全性能和刹车系统是否正常。此外，要保持车辆的清洁和整洁度，以确保行驶安全和车辆的完好。<br>总之，在租车前要了解相关手续和费用情况，选择正规的租车公司并签订租赁合同。在租赁期间要遵守合同条款和交通规则，确保自己和他人的安全。希望本文能帮助您更好地了解租车行业的相关事项，让您在旅途中更加愉快和安全！</span></p>', '2025-10-23 17:50:35', 'http://localhost:9090/files/download/1744535372661-news-3.jpg', 0);
INSERT INTO `information` VALUES (6, '新手租车攻略：第一次租车需要注意什么？', '<p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">随着经济的发展和人民生活水平的提高，越来越多的人选择租车作为出行方式。对于新手租车者来说，了解租车攻略和注意事项至关重要。本文将为你提供新手租车攻略，让你第一次租车也能轻松应对。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365931043-Snipaste_2025-04-09_14-33-32.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: inherit; background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>一、了解车辆情况</strong></span><br>在租车前，务必了解车辆的型号、性能、车况等信息。观察车辆外观，检查车身是否有刮擦、凹陷等痕迹。同时，检查车辆内部设施是否完善，如空调、音响、灯光等。确保所租车辆符合你的出行需求。<br><span style=\"color: inherit; background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>二、注意手续流程</strong></span><br>门店去租车需要提供相关手续，如身份证、驾驶证等证件。在租车前，务必提前了解租车公司的手续流程，以便顺利完成租车程序。此外，需要了解租车价格、押金、租赁期限等相关信息。</p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: inherit; background-color: transparent; font-size: 14px;\">另外可以直接线上租车，可以直接到凹凸租车APP上传 身份证、驾驶证信息，待系统认证通过后，可直接在APP内选车，根据自己的需求，选择车辆和租期，另外可用芝麻信用免押，确认订单可选择门店取车或送车上门。</span></p><p style=\"text-align: start; line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365940282-Snipaste_2025-04-11_17-52-24.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>三、车内装备及油量</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">检查车内装备是否齐全，如导航仪、倒车雷达等。在使用车辆前，要确保车辆油量充足，避免中途加油带来的麻烦和额外费用。同时，要掌握车辆基础操作，如起步、加速、减速、转弯等。<br></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>四、重点提示</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">作为新手租车者，需要注意以下几点：<br>1. 选择正规租车公司：在选择租车公司时，要选择正规、有资质的公司，避免遭遇不良商家的陷阱。<br>2. 仔细阅读合同：在签订租车合同时，要仔细阅读条款，了解自己的权利和义务，避免后期产生纠纷。<br>3. 遵守交通规则：驾驶租车时要遵守交通规则，避免违章驾驶带来的安全隐患和经济损失。<br>4. 爱护车辆：租车时需要爱护车辆，按要求使用，避免造成车辆损坏或遗失。<br>5. 及时沟通：在租车过程中遇到任何问题，要及时与租车公司沟通，寻求解决方案。</span></p><p style=\"text-align: start; line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365948252-Snipaste_2025-04-11_17-41-07.png\" alt=\"\" data-href=\"\" style=\"\"></p><p style=\"text-align: start; line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>五、防范措施</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">为了确保租车过程顺利和安全，新手租车者需要采取以下防范措施：<br>1. 购买保险：在租车前可购买相关保险，如车损险、第三者责任险等，以应对可能出现的车辆损坏或交通事故。<br>2. 了解路况：在出行前，要了解目的地的路况信息，避免遇到道路不通、交通管制等情况。<br>3. 检查轮胎：在出发前检查轮胎磨损情况，确保行车安全。<br>4. 预留备用油量：为防止油量不足，可提前估算行程所需的油量，并适当预留一些备用油量。<br>5. 准备必备物品：随身携带常用物品，如手机充电器、车载充电器、急救包等，以备不时之需。<br>6. 遵守还车时间：按照合同规定的时间按时归还车辆，避免产生额外费用。<br></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>总结：</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">本文为新手租车者提供了详细的攻略和注意事项。通过了解车辆情况、注意手续流程、车内装备检查等步骤，以及重点提示和防范措施的提醒，相信你在第一次租车时也能轻松应对各种情况，享受愉快的出行体验。在租车过程中，始终要遵守交通规则，尊重车辆，以确保行程的安全与顺利。</span></p>', '2025-10-23 17:50:35', 'http://localhost:9090/files/download/1744535367602-news-2.jpg', 1);
INSERT INTO `information` VALUES (7, '上海租车公司哪家好？便宜靠谱租车平台推荐', '<p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">随着经济的发展和人民生活水平的提高，租车行业在上海迅速崛起，成为了满足人们出行需求的重要方式之一。从家庭旅游、商务出差到婚礼庆典等场合，租车公司的车辆都发挥着不可或缺的作用。然而，对于消费者来说，选择一家好的租车公司并非易事。本文将对上海租车公司进行比较分析，并探讨影响租车体验的关键因素，最后提出选择靠谱租车平台的建议。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365640739-Snipaste_2025-04-09_14-33-32.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>一、上海租车公司比较分析</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">上海作为国内一线城市，租车市场非常活跃。众多租车公司纷纷涌现，经营策略、市场定位和服务标准等方面各有差异。以下选取几家具有代表性的租车公司进行比较：<br>1. 凹凸租车：凹凸租车作为上海本土的租车公司之一，提供全面的租车服务。他们主打的是共享租车模式，通过平台将车主和租客联系起来，以实现资源的优化配置。<br>2. 路尊租车：作为国内知名租车品牌，路尊租车在车型种类、车辆规模和覆盖范围方面都具有一定优势。路尊租车提供全国范围内的服务，并且价格相对亲民。<br>3. 尊宇租车：尊宇上海租车企业，其租车业务也备受关注。尊宇租车依托母公司强大的旅游资源，在车型种类和车辆规模方面较为突出。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365647431-Snipaste_2025-04-11_17-51-17.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\">二、凹凸租车的优势<br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">凹凸租车作为一家共享租车平台，具有独特的优势。首先，他们的车型丰富，满足不同客户的需求。从经济型轿车到豪华型SUV，凹凸租车都能为客户提供。其次，凹凸租车的价格相对合理，且客户可以享受灵活的租期和预定服务。此外，凹凸租车还通过平台将车主和租客联系起来，使得整个租车过程更加便捷。</span><img src=\"http://localhost:9090/files/download/1743925675794-1695189271171.jpeg\" alt=\"\" data-href=\"\" style=\"\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>三、服务品质与保障</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">1. 服务品质<br>凹凸租车的服务品质在业内得到了广泛认可。车辆整洁程度高，驾驶人员专业水平高，能够为客户提供舒适的行车体验。此外，凹凸租车还提供24小时客服服务，客户在租车过程中遇到任何问题都可以及时得到解决。<br>2. 车辆保障<br>凹凸租车对车辆的保障措施也十分完善。他们与多家保险公司合作，为每一辆出租车辆购买了全面的保险。同时，他们还提供专业的维修服务，确保每一辆车的车况都处于最佳状态。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365660176-Snipaste_2025-04-11_17-41-07.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>四、性价比比较</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">在性价比方面，凹凸租车与其他租车公司相比具有明显的优势。首先，他们的价格相对合理，且提供灵活的租期和预定服务，使得客户可以根据自己的需求调整预算。其次，凹凸租车的服务质量较高，能够为客户提供舒适的行车体验。因此，综合考虑价格和服务质量，凹凸租车具有较高的性价比。</span></p><p style=\"line-height: 2;\"><img src=\"http://localhost:9090/files/download/1744365676644-Snipaste_2025-04-11_17-40-16.png\" alt=\"\" data-href=\"\" style=\"width: 100%;\"></p><p style=\"line-height: 2;\"><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><strong>五、结论与建议</strong></span><span style=\"color: rgb(51, 51, 51); background-color: rgb(238, 236, 224); font-size: 14px;\"><br></span><span style=\"color: rgb(51, 51, 51); font-size: 14px;\">综上所述，凹凸租车作为一家共享租车平台，具有丰富的车型、便捷的预定和租期服务以及高性价比等优势。当然，任何租车公司都可能存在一定的问题和不足之处，客户在选择时应保持谨慎。建议客户在选择租车公司时，综合考虑多方面因素，例如车型、规模、服务质量、价格以及保障措施等。在本文所提到的几家租车公司中，凹凸租车公司在性价比和服务质量方面表现突出，值得考虑作为您的出行选择之一。</span></p>', '2025-10-23 17:50:35', 'http://localhost:9090/files/download/1744535362984-news-1.jpg', 7);

-- ----------------------------
-- Table structure for message
-- ----------------------------
DROP TABLE IF EXISTS `message`;
CREATE TABLE `message`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '时间',
  `is_read` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '是否已读',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '消息通知' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of message
-- ----------------------------
INSERT INTO `message` VALUES (2, 2, '<a style=\"text-decoration: underline\" href=\"/front/orders\">订单异常，请重新下单</a>', '2025-11-06 16:28:25', '是');
INSERT INTO `message` VALUES (3, 2, '<a style=\"text-decoration: underline\" href=\"/front/orders\">审核已通过，请携带身份证前往政务区汽车之家取车，联系电话13977665599</a>', '2025-11-06 16:44:18', '是');
INSERT INTO `message` VALUES (4, 2, '<a style=\"text-decoration: underline\" href=\"/front/orders\">审核已通过，请携带身份证前往政务区汽车之家取车，联系电话13988776699</a>', '2025-11-06 16:46:35', '是');
INSERT INTO `message` VALUES (6, 2, '<a style=\"text-decoration: underline\" href=\"/front/orders\">审核已通过，请携带身份证前往合肥市政务区汽车之家取车，联系电话13944556688</a>', '2025-11-11 17:29:26', '是');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '公告内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '今天天气真的不错', '今天好开心呀！因为天气很好，我又可以肆无忌惮的跟着武哥和青哥学习了！！真的好开心！', '2024-07-16 15:51:17');
INSERT INTO `notice` VALUES (2, '项目所有功能开发完毕！', '我的项目所有的功能都开发完啦！真的很有成就感！', '2024-07-16 15:52:22');
INSERT INTO `notice` VALUES (3, '汽车租赁大促销活动正式开启', '2025年11月11日开始进行汽车租赁促销活动，请大家踊跃参与', '2024-07-16 15:52:56');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '用户id',
  `car_id` int NULL DEFAULT NULL COMMENT '车辆id',
  `start_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取车时间',
  `end_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '还车时间',
  `actual_date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '实际还车时间',
  `total_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总价格',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '联系电话',
  `total_days` int NULL DEFAULT NULL COMMENT '租车时间',
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '状态',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单说明',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取车地点',
  `rent_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '取车联系电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '租车订单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (4, 2, 11, '2025-10-28', '2025-10-29', NULL, 200.00, '13988997788', 1, '已取消', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (5, 2, 25, '2025-10-28', '2025-10-29', NULL, 300.00, '13977886655', 1, '车辆异常', '爆胎了', NULL, NULL);
INSERT INTO `orders` VALUES (6, 2, 5, '2025-10-28', '2025-10-29', '2025-10-27 17:07:42', 300.00, '13766775566', 1, '已还车', NULL, '保时捷之家', '13988776699');
INSERT INTO `orders` VALUES (7, 2, 11, '2025-10-25', '2025-10-26', NULL, 200.00, '13877886677', 1, '已还车', NULL, '奔驰之家', '13988665599');
INSERT INTO `orders` VALUES (8, 2, 25, '2025-11-07', '2025-11-10', NULL, 900.00, '13988997766', 3, '车辆异常', '没油了', NULL, NULL);
INSERT INTO `orders` VALUES (9, 2, 24, '2025-11-07', '2025-11-08', NULL, 300.00, '13877886677', 1, '待取车', NULL, '政务区汽车之家', '13977665599');
INSERT INTO `orders` VALUES (10, 2, 23, '2025-11-07', '2025-11-08', NULL, 80.00, '13877668899', 1, '待取车', NULL, '政务区汽车之家', '13988776699');
INSERT INTO `orders` VALUES (11, 2, 5, '2025-11-12', '2025-11-13', NULL, 300.00, '13877886677', 1, '待发车', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (12, 2, 11, '2025-11-12', '2025-11-13', NULL, 200.00, '13899887788', 1, '待发车', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (13, 2, 11, '2025-11-13', '2025-11-14', NULL, 200.00, '13988997788', 1, '已取消', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (14, 2, 11, '2025-11-13', '2025-11-14', NULL, 200.00, '13988997788', 1, '待发车', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (15, 2, 25, '2025-11-12', '2025-11-13', NULL, 300.00, '13899887788', 1, '已取消', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (16, 2, 25, '2025-11-12', '2025-11-13', NULL, 300.00, '13988997788', 1, '待取车', NULL, '合肥市政务区汽车之家', '13944556688');

-- ----------------------------
-- Table structure for qa
-- ----------------------------
DROP TABLE IF EXISTS `qa`;
CREATE TABLE `qa`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int NULL DEFAULT NULL COMMENT '提问人id',
  `question` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '问题',
  `answer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '答案',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '回复状态',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '提问时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '租车问答' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qa
-- ----------------------------
INSERT INTO `qa` VALUES (16, 2, '租车需要哪些证件？', '身份证：大陆用户驾驶员二代身份证，年满18周岁，有效期需 超过当次租期一个月以上。\n驾驶证：本人国内有效驾驶证（正副本），有效期需超过当次租期一个月以上。\n港澳台客户准备澳港内地通行证或台湾居民来往大陆通行证，有效期超过当次租期一个月以上。\n外籍客户提供护照，有效期超过当次租期一个月以上。\n驾驶证：本人国内有效驾驶证（正副本），有效期需超过当次租期一个月以上。\n港澳台客户准备澳港内地通行证或台湾居民来往大陆通行证，有效期超过当次租期一个月以上。\n外籍客户提供护照，有效期超过当次租期一个月以上。', '已回复', '2025-10-28 17:25:00');
INSERT INTO `qa` VALUES (17, 5, '有哪些网络预订方式？', 'App：通过应用市场下载神州租车App进行预订。\n小程序：在微信和支付宝平台搜索“神州租车”关键词找到小程序进行预订。\n触屏版：浏览器中输入m.zuche.com预订。', '已回复', '2025-10-28 17:25:00');
INSERT INTO `qa` VALUES (18, 6, '有哪些预订流程？', '只需四步即可完成预订。\n第1步：确定需要取还的地址和时间。\n第2步：选择取还的网点和车型。\n第3步：选择承租人。\n第4步：订单确认，完成预订。', '已回复', '2025-10-28 17:25:00');
INSERT INTO `qa` VALUES (19, 5, '可以开哪些发票?', '国内租订单还车结算后以订单为单位，为您开具增值税发票；支持电子发票和纸质发票。', '已回复', '2025-10-28 17:25:00');
INSERT INTO `qa` VALUES (20, 2, '租车费用有哪些？', '必缴费用包括：车辆租赁及服务费、基础服务费、车辆整备费共三项。\n其他费用包括：送车上门服务费、上门取车服务费、跨网点还车服务费、异地还车服务费、加油服务费、超时服务费等。', '已回复', '2025-10-28 17:25:00');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '姓名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '电话',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '余额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (2, 'aaa', '123', '小张', 'http://localhost:9090/files/download/1759997396644-1.png', 'USER', '13655889966', 'xz@xm.com', 2549.67);
INSERT INTO `user` VALUES (5, 'bbb', '123', '小李', 'http://localhost:9090/files/download/1759997679213-2.png', 'USER', '13966558877', 'xl@xm.com', 0.00);
INSERT INTO `user` VALUES (6, 'ccc', '123', '小王', 'http://localhost:9090/files/download/1759997687671-3.jpeg', 'USER', NULL, NULL, 0.00);
INSERT INTO `user` VALUES (7, 'ddd', '123', '小花', 'http://localhost:9090/files/download/1759999909476-3.jpeg', 'USER', NULL, NULL, 0.00);

SET FOREIGN_KEY_CHECKS = 1;
