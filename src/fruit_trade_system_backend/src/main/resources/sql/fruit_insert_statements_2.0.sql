-- 水果商品数据插入语句
-- 生成时间: 2025-12-29 13:25:49
-- 图片数量决定数据量
-- 支持的水果类型: 橙子, 榴莲, 椰子, 西瓜, 柿子, 牛油果, 芒果, 草莓, 荔枝, 猕猴桃, 梨, 苹果, 樱桃, 香蕉, 火龙果, 菠萝, 石榴, 桃子, 哈密瓜, 蓝莓, 柠檬, 葡萄
-- 质量等级: bad, excellent, fair, good, poor
-- bad: 没办法再吃了完全坏掉了
-- poor: 里面部分还能吃，促销的


INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    176,
    'AP1766985949580834901',
    '处理品浙江杭州市红富士 苹果',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7e2de0c8-21be-4bca-af79-a91c0d5c1e5f.jpg',
    '产自浙江杭州市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.32,
    60,
    '斤',
    0.17,
    '红富士，单果重180-220g',
    25,
    '浙江杭州市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    1.5,
    20,
    200,
    10
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    177,
    'AP1766985949875754729',
    '加工用海南琼海市黄元帅 苹果特惠装',
    '即食装，轻微瑕疵，适合即时食用，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/22e29998-4d46-4cc9-85d7-8be9caa9c570.jpg',
    '宁夏吴忠市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.34,
    61,
    '斤',
    0.172,
    '冰糖心，单果重200-250g',
    30,
    '宁夏吴忠市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    1.6,
    37,
    223,
    39
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    178,
    'AP1766985950055515378',
    '即食湖南常德市嘎啦 苹果尝鲜装',
    '清仓处理，价格优惠，适合加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/86704a6a-1390-4441-aecc-b7bb5a94902b.jpg',
    '来自海南万宁市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.35,
    62,
    '斤',
    0.174,
    '高原苹果，单果重170-210g',
    28,
    '海南万宁市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    1.7,
    54,
    246,
    68
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    179,
    'AP1766985950221268099',
    '特惠内蒙古呼和浩特市阿克苏 苹果中果',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/22b67482-bb0e-4460-9356-3d4a731e1f24.jpg',
    '江西吉安市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.37,
    63,
    '斤',
    0.176,
    '有机苹果，单果重190-230g',
    35,
    '江西吉安市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    1.8,
    71,
    269,
    97
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    180,
    'AP1766985950415576902',
    '清仓贵州安顺市国光 苹果礼盒装',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/faee9dae-b6de-4e21-9a6f-ee4cbdc2f551.jpg',
    '精选湖南益阳市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.38,
    64,
    '斤',
    0.178,
    '红富士，单果重180-220g',
    25,
    '湖南益阳市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    1.9,
    88,
    292,
    35
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    181,
    'AP1766985950590525740',
    '尾货重庆沙坪坝区冰糖心 苹果节日装',
    '即食装，轻微瑕疵，适合即时食用，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dbc2f33d-a5fa-4a8d-8596-e59582ed48b9.jpg',
    '产自陕西西安市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.4,
    65,
    '斤',
    0.18,
    '冰糖心，单果重200-250g',
    30,
    '陕西西安市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    2,
    105,
    315,
    64
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    182,
    'AP1766985950783958615',
    '处理品福建福州市秦冠 苹果体验装',
    '清仓处理，价格优惠，适合加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6a4c08e6-6741-403c-89b7-fe6c35d9befd.jpg',
    '内蒙古赤峰市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.41,
    66,
    '斤',
    0.182,
    '高原苹果，单果重170-210g',
    28,
    '内蒙古赤峰市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    2.1,
    122,
    338,
    93
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    183,
    'AP1766985950978179242',
    '加工用安徽芜湖市红富士 苹果小果',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c614a0d7-a070-4a48-86e3-901ba591b403.jpg',
    '来自四川绵阳市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.42,
    67,
    '斤',
    0.184,
    '有机苹果，单果重190-230g',
    35,
    '四川绵阳市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    2.2,
    139,
    361,
    31
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    184,
    'AP1766985951171958193',
    '即食河南新乡市黄元帅 苹果家庭装',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7d560a0f-872e-4506-a294-c78e435efc92.jpg',
    '贵州黔东南州地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.44,
    68,
    '斤',
    0.186,
    '红富士，单果重180-220g',
    25,
    '贵州黔东南州',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    2.3,
    156,
    384,
    60
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    185,
    'AP1766985951341357634',
    '特惠辽宁营口市嘎啦 苹果商务装',
    '即食装，轻微瑕疵，适合即时食用，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7f97f82e-8b3b-46cf-83c0-1186a72712cc.jpg',
    '精选湖北恩施州高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.45,
    69,
    '斤',
    0.188,
    '冰糖心，单果重200-250g',
    30,
    '湖北恩施州',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    2.4,
    173,
    407,
    89
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    186,
    'BN1766985951610826941',
    '清仓广西百色市小米蕉 香蕉试用装',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7374dac1-e021-4a21-803c-d1b51d72c16b.jpg',
    '产自重庆重庆市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.87,
    49,
    '斤',
    0.142,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '重庆重庆市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    2.5,
    190,
    430,
    27
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    187,
    'BN1766985951770223572',
    '尾货江苏徐州市芝麻蕉 香蕉单果',
    '尾货处理，实惠之选，适合制作，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/60d1d9c0-ddd8-4606-a8f3-5936e38bc952.jpg',
    '甘肃天水市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.88,
    50,
    '斤',
    0.144,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '甘肃天水市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    1.5,
    26,
    453,
    56
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    188,
    'BN1766985951955464409',
    '处理品云南临沧市进口蕉 香蕉分享装',
    '加工专用，价格特惠，适合深加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f855a761-2244-436b-9a57-95665d413365.jpg',
    '福建南平市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.89,
    50,
    '斤',
    0.146,
    '进口蕉，单把重1.5-2kg',
    5,
    '福建南平市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    1.6,
    43,
    476,
    85
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    189,
    'BN1766985952136313558',
    '加工用浙江丽水市芭蕉 香蕉礼品装',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3c947e99-098f-40bb-a41a-2248519b9c7d.jpg',
    '来自吉林延边州热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.9,
    51,
    '斤',
    0.147,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '吉林延边州',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    1.7,
    60,
    499,
    23
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    190,
    'BN1766985952427100052',
    '即食海南文昌市牛奶蕉 香蕉精品装',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7c783b94-726b-4e4c-b386-552e398fd5b7.jpg',
    '安徽黄山市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.91,
    52,
    '斤',
    0.148,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '安徽黄山市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    1.8,
    77,
    522,
    52
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    191,
    'BN1766985952634694222',
    '特惠湖南岳阳市皇帝蕉 香蕉组合装',
    '尾货处理，实惠之选，适合制作，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0eeeff2d-fe13-4737-b59e-717209b40a75.jpg',
    '产自河北保定市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.91,
    52,
    '斤',
    0.15,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '河北保定市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    1.9,
    94,
    545,
    81
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    192,
    'BN1766985952833780129',
    '清仓内蒙古赤峰市小米蕉 香蕉大果',
    '加工专用，价格特惠，适合深加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c7e3e72e-c55c-462e-83b2-bbdade97939d.jpg',
    '河南开封市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.92,
    53,
    '斤',
    0.152,
    '进口蕉，单把重1.5-2kg',
    5,
    '河南开封市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    2,
    111,
    568,
    19
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    193,
    'BN1766985953034225042',
    '尾货贵州黔西南州芝麻蕉 香蕉',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/68241ddb-4e8b-47aa-95ca-1e9e3ca54851.jpg',
    '山东潍坊市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.93,
    54,
    '斤',
    0.153,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '山东潍坊市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    2.1,
    128,
    591,
    48
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    194,
    'BN1766985953207664819',
    '处理品重庆江北区进口蕉 香蕉特惠装',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/397d22b6-49ff-41a9-9516-6ea1a374d253.jpg',
    '来自辽宁锦州市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.94,
    55,
    '斤',
    0.154,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '辽宁锦州市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    2.2,
    145,
    614,
    77
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    195,
    'BN1766985953371204239',
    '加工用福建漳州市芭蕉 香蕉尝鲜装',
    '尾货处理，实惠之选，适合制作，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2dcdbe09-2ae5-4f9a-8cf8-9ad8ac05b48c.jpg',
    '黑龙江七台河市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.95,
    55,
    '斤',
    0.156,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '黑龙江七台河市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    2.3,
    162,
    637,
    15
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    196,
    'GP1766985953557519834',
    '即食安徽合肥市马奶子 葡萄中果',
    '加工专用，价格特惠，适合深加工，巨峰葡萄，酸甜可口',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4a7e43b2-d42a-4a4a-95c4-8d4e192099d2.jpg',
    '产自广西百色市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    2.28,
    56,
    '盒',
    0.525,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '广西百色市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    2.4,
    179,
    660,
    44
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    197,
    'GP1766985953743363378',
    '特惠河南安阳市玫瑰香 葡萄礼盒装',
    '即食装，轻微瑕疵，适合即时食用，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/762acc0a-1b12-40e8-8149-ffc5e81ee29d.jpg',
    '山西阳泉市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.86,
    57,
    '盒',
    0.53,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '山西阳泉市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    2.5,
    196,
    683,
    73
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    198,
    'GP1766985953933452694',
    '清仓辽宁锦州市阳光玫瑰 葡萄节日装',
    '清仓处理，价格优惠，适合加工，巨峰葡萄，酸甜可口',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a634bbb5-44ab-4877-8453-fcc13b734dd5.jpg',
    '来自江苏常州市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.88,
    57,
    '盒',
    0.535,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '江苏常州市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    1.5,
    32,
    706,
    11
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    199,
    'GP1766985954128125264',
    '尾货广西贵港市夏黑 葡萄体验装',
    '尾货处理，实惠之选，适合制作，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/27336491-1e06-424b-a49c-0e8bc983cc40.jpg',
    '广东中山市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.9,
    58,
    '盒',
    0.54,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '广东中山市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    1.6,
    49,
    729,
    40
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    200,
    'OG1766985954315950481',
    '处理品江苏苏州市脐橙 橙子小果',
    '加工专用，价格特惠，适合深加工，脐橙，鲜甜多汁',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ba45a483-af72-4ed9-9c5d-afa570d69ab2.jpg',
    '精选云南玉溪市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.09,
    84,
    '斤',
    0.196,
    '脐橙，单果重200-250g',
    18,
    '云南玉溪市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    1.7,
    66,
    752,
    69
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    201,
    'OG1766985954465304193',
    '加工用云南普洱市蜜橙 橙子家庭装',
    '即食装，轻微瑕疵，适合即时食用，冰糖橙，甜而不腻',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ca8f49a4-7b5c-44e0-9af5-82e7cfae011a.jpg',
    '产自新疆伊犁州的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.1,
    85,
    '斤',
    0.198,
    '血橙，单果重180-220g',
    21,
    '新疆伊犁州',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    1.8,
    83,
    775,
    98
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    202,
    'OG1766985954628151080',
    '即食浙江衢州市纽荷尔 橙子商务装',
    '清仓处理，价格优惠，适合加工，脐橙，鲜甜多汁',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fce0cb34-850d-4b00-8b52-73e2a467fc55.jpg',
    '浙江温州市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.11,
    86,
    '斤',
    0.2,
    '冰糖橙，单果重150-200g',
    20,
    '浙江温州市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    1.9,
    100,
    798,
    36
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    203,
    'LM1766985954810963745',
    '特惠海南海口市香水柠檬 柠檬试用装',
    '尾货处理，实惠之选，适合制作，青柠檬，酸爽开胃',
    '柠檬',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/edcc08fb-e880-4cab-b1da-2f5261f68198.jpg',
    '来自宁夏中卫市的柠檬柠檬，得益于独特的地理环境，柠檬香气特别浓郁。果肉细腻，酸度纯正，适合制作饮品和烹饪。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.83,
    87,
    '斤',
    0.112,
    '黄柠檬，单果重90-130g',
    35,
    '宁夏中卫市',
    '每100克含：能量31千卡、碳水化合物9.8克、维生素C56毫克、柠檬酸5.2克、钾145毫克',
    '切开的柠檬切口用保鲜膜包裹，冷藏2-3天内用完。',
    2,
    117,
    821,
    65
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    204,
    'LM1766985954958533855',
    '清仓湖南邵阳市青柠檬 柠檬单果',
    '加工专用，价格特惠，适合深加工，柠檬，香气浓郁',
    '柠檬',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a2a1be41-8543-4fd2-a47c-10316b0b7cf3.jpg',
    '海南乐东县有机柠檬园的柠檬柠檬，自然生长，不使用化学肥料。果皮光滑，果肉饱满，是健康的天然调味品。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.84,
    88,
    '斤',
    0.113,
    '柠檬，单果重80-120g',
    25,
    '海南乐东县',
    '每100克含：能量25千卡、碳水化合物8.5克、维生素C48毫克、柠檬酸4.5克、钾125毫克',
    '柠檬片可冷冻保存，使用时无需解冻。',
    2.1,
    134,
    844,
    94
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    205,
    'LM1766985955138823779',
    '尾货内蒙古呼伦贝尔市黄柠檬 柠檬分享装',
    '即食装，轻微瑕疵，适合即时食用，青柠檬，酸爽开胃',
    '柠檬',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a3db6222-8ba4-4ff0-a9b3-b635e85dfce4.jpg',
    '精选江西萍乡市核心产区的柠檬柠檬，经过人工挑选，确保每个柠檬都达到优质标准。香气清新，酸味纯正，用途广泛。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.85,
    89,
    '斤',
    0.114,
    '香水柠檬，单果重70-100g',
    30,
    '江西萍乡市',
    '每100克含：能量30千卡、碳水化合物9.5克、维生素C54毫克、柠檬酸5.1克、钾140毫克',
    '放在阴凉干燥处可短期保存，长期保存需冷藏。',
    2.2,
    151,
    867,
    32
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    206,
    'LM1766985955287330656',
    '处理品贵州贵阳市柠檬 柠檬礼品装',
    '清仓处理，价格优惠，适合加工，柠檬，香气浓郁',
    '柠檬',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ec6ad218-4dad-41ee-a7b7-a439298ddcbd.jpg',
    '产自湖南长沙市的优质柠檬柠檬，生长在阳光充足的山地，有机种植适宜，果实自然成熟。果形椭圆饱满，果皮鲜黄亮丽，油胞细密。果肉淡黄多汁，酸度适中，香气浓郁持久。富含维生素C、柠檬酸和类黄酮，有助于美白肌肤、促进新陈代谢、增强免疫力。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.86,
    90,
    '斤',
    0.115,
    '青柠檬，单果重60-90g',
    28,
    '湖南长沙市',
    '每100克含：能量29千卡、碳水化合物9.3克、维生素C53毫克、柠檬酸5克、钾138毫克',
    '冷藏保存，最佳保存温度4-8°C。也可切片冷冻保存。',
    2.3,
    168,
    890,
    61
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    207,
    'LM1766985955458345811',
    '加工用重庆渝中区尤力克 柠檬精品装',
    '尾货处理，实惠之选，适合制作，青柠檬，酸爽开胃',
    '柠檬',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e181ffa9-4501-4efe-961e-897656c113e2.jpg',
    '陕西宝鸡市柠檬产区的柠檬柠檬，采用温室种植种植技术，确保柠檬品质优良。果皮富含精油，果肉汁多味酸，是调味和美容的佳品。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.87,
    91,
    '斤',
    0.085,
    '黄柠檬，单果重90-130g',
    35,
    '陕西宝鸡市',
    '每100克含：能量27千卡、碳水化合物8.8克、维生素C50毫克、柠檬酸4.8克、钾130毫克',
    '完整柠檬用保鲜膜包裹后冷藏，可保存2-3周。',
    2.4,
    185,
    913,
    90
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    208,
    'PC1766985955621404518',
    '即食福建南平市毛桃 桃子组合装',
    '加工专用，价格特惠，适合深加工，水蜜桃，汁水丰富',
    '桃子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f43f8b3f-bad1-4c9a-a7a6-174f8631d20d.jpg',
    '来自内蒙古包头市的桃子桃子，得益于独特的气候条件，桃子风味独特。果肉细腻，汁液甘甜，回味悠长。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.48,
    64,
    '斤',
    0.155,
    '水蜜桃，单果重180-220g',
    4,
    '内蒙古包头市',
    '每100克含：能量41千卡、碳水化合物10.0克、维生素C6.2毫克、钾195毫克、铁0.35毫克',
    '成熟桃子用保鲜袋包装冷藏，3-5天内食用完毕。',
    2.5,
    21,
    936,
    28
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    209,
    'PC1766985955839489685',
    '特惠安徽阜阳市黄桃 桃子大果',
    '即食装，轻微瑕疵，适合即时食用，黄桃，果肉金黄',
    '桃子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0505d664-bf96-492d-848c-e9d892f44df8.jpg',
    '四川泸州市有机桃园的桃子桃子，自然生长，人工疏果，不使用农药。果肉饱满，香气浓郁，是真正的自然之味。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.5,
    65,
    '斤',
    0.157,
    '油桃，单果重150-180g',
    5,
    '四川泸州市',
    '每100克含：能量35千卡、碳水化合物8.8克、维生素C8.0毫克、钾180毫克、铁0.28毫克',
    '不要清洗后保存，表面水分会加速腐烂。',
    1.5,
    38,
    959,
    57
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    210,
    'PC1766985956041666741',
    '清仓河南开封市蟠桃 桃子',
    '清仓处理，价格优惠，适合加工，水蜜桃，汁水丰富',
    '桃子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2c886b49-65c3-49da-8004-4242fae7ffe8.jpg',
    '精选贵州铜仁市核心产区的桃子桃子，经过精心挑选，确保每个桃子都成熟适度。口感细腻，甜度高，适合直接食用或制作甜点。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.52,
    66,
    '斤',
    0.158,
    '黄桃，单果重200-250g',
    6,
    '贵州铜仁市',
    '每100克含：能量38千卡、碳水化合物9.2克、维生素C6.8毫克、钾188毫克、铁0.32毫克',
    '冷藏时用纸巾包裹，吸收多余水分。',
    1.6,
    55,
    982,
    86
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    211,
    'PR1766985956232548771',
    '尾货辽宁丹东市雪花梨 梨特惠装',
    '尾货处理，实惠之选，适合制作，鸭梨，汁多味甜',
    '梨',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fa5d6f6f-824b-4379-aa36-fdfe2b5f8f32.jpg',
    '产自湖北武汉市的优质梨梨，生长在昼夜温差大的地区，现代农艺充足，有利于糖分积累。果形端正美观，果皮薄而光滑，色泽黄绿自然。果肉雪白细腻，汁多味甜，石细胞少，口感清脆。富含维生素C、膳食纤维和多种矿物质，有助于润肺止咳、清热化痰。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.22,
    95,
    '斤',
    0.222,
    '丰水梨，单果重300-400g',
    25,
    '湖北武汉市',
    '每100克含：能量42千卡、碳水化合物10.6克、膳食纤维3.1克、维生素C4毫克、钾116毫克',
    '常温或冷藏保存，最佳保存温度0-5°C。避免与苹果等释放乙烯的水果混放。',
    1.7,
    72,
    1005,
    24
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    212,
    'PR1766985956403727561',
    '处理品广西北海市库尔勒香梨 梨尝鲜装',
    '加工专用，价格特惠，适合深加工，香梨，细腻无渣',
    '梨',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7fc69787-2325-4cbf-973d-80c7d026b5c1.jpg',
    '重庆涪陵区梨产区的梨梨，采用科学栽培种植技术，确保梨的品质优良。果肉细腻无渣，汁水充沛，甜度适中。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.23,
    96,
    '斤',
    0.225,
    '香梨，单果重100-120g',
    18,
    '重庆涪陵区',
    '每100克含：能量40千卡、碳水化合物10.2克、膳食纤维2.9克、维生素C5毫克、钾110毫克',
    '梨对乙烯敏感，应单独存放或与乙烯吸收剂一同保存。',
    1.8,
    89,
    1028,
    53
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    213,
    'PR1766985956582943564',
    '加工用江苏南京市水晶梨 梨中果',
    '即食装，轻微瑕疵，适合即时食用，鸭梨，汁多味甜',
    '梨',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/aee98604-82c8-4279-a9e6-37eede295535.jpg',
    '来自甘肃金昌市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.24,
    97,
    '斤',
    0.228,
    '雪花梨，单果重250-350g',
    21,
    '甘肃金昌市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    1.9,
    106,
    1051,
    82
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    214,
    'DR1766985956742956593',
    '即食智利圣地亚哥首都大区托曼尼 榴莲礼盒装',
    '清仓处理，价格优惠，适合加工，榴莲，浓郁香甜',
    '榴莲',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/915a4e7b-e12f-4f59-a8d4-b65611c8382b.jpg',
    '福建龙岩市有机榴莲园的榴莲榴莲，自然成熟掉落，不使用催熟剂。果肉金黄，口感绵密，是榴莲爱好者的首选。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    9.28,
    98,
    '个',
    1.84,
    '干尧，单果重2-3kg',
    4,
    '福建龙岩市',
    '每100克含：能量155千卡、蛋白质1.6克、脂肪5.8克、碳水化合物29克、维生素C25毫克',
    '冷冻保存可延长至1-2个月，解冻后尽快食用。',
    2,
    123,
    1074,
    20
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    215,
    'DR1766985956900844050',
    '特惠澳大利亚西澳大利亚州干尧 榴莲节日装',
    '尾货处理，实惠之选，适合制作，干尧榴莲，香味独特',
    '榴莲',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a9404b1b-08fa-42f7-83d2-d152e3a97db9.jpg',
    '精选新西兰北地大区核心产区的榴莲榴莲，经过专业挑选，确保每个榴莲都成熟适度。果肉饱满，香气浓郁，品质上乘。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    9.36,
    99,
    '个',
    1.86,
    '托曼尼，单果重1.2-1.8kg',
    5,
    '新西兰北地大区',
    '每100克含：能量148千卡、蛋白质1.4克、脂肪5.4克、碳水化合物27.5克、维生素C21毫克',
    '榴莲壳有天然防腐作用，去壳后应尽快处理。',
    2.1,
    140,
    1097,
    49
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    216,
    'DR1766985957082834426',
    '清仓泰国尖竹汶府苏丹王 榴莲体验装',
    '加工专用，价格特惠，适合深加工，榴莲，浓郁香甜',
    '榴莲',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3c22bc30-ed16-4db0-992f-89a68cc95e3e.jpg',
    '产自安徽合肥市的优质榴莲榴莲，生长在热带雨林气候中，有机种植充足，雨水充沛，有利于果实发育。果形饱满端正，果刺粗大均匀，果壳青黄自然。果肉金黄细腻，质地绵密，味道浓郁香甜，口感如奶油般顺滑。富含蛋白质、脂肪和多种维生素，营养价值极高，被誉为''水果之王''。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    9.45,
    100,
    '个',
    1.88,
    '金枕，单果重1.8-2.5kg',
    2,
    '安徽合肥市',
    '每100克含：能量147千卡、蛋白质1.5克、脂肪5.3克、碳水化合物27克、维生素C20毫克',
    '冷藏保存，去壳后用保鲜盒密封，可保存2-3天。也可冷冻保存更长时间。',
    2.2,
    157,
    1120,
    78
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    217,
    'CH1766985957251857466',
    '尾货湖南衡阳市红灯 樱桃小果',
    '即食装，轻微瑕疵，适合即时食用，红灯樱桃，色泽鲜艳',
    '樱桃',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/21cc7cf5-9950-4f77-a4c5-d6977eee7491.jpg',
    '河北唐山市樱桃产区的樱桃樱桃，采用温室种植栽培技术，确保樱桃品质优良。果粒饱满均匀，口感脆甜，是高档水果的代表。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    5.25,
    42,
    '盒',
    0.238,
    '美早樱桃，单果重10-12g，单盒250g',
    5,
    '河北唐山市',
    '每100克含：能量60千卡、碳水化合物15克、维生素C8毫克、铁0.35毫克、花青素85毫克',
    '樱桃娇嫩，应轻拿轻放，避免挤压。',
    2.3,
    174,
    1143,
    16
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    218,
    'CH1766985957406812786',
    '处理品内蒙古呼和浩特市美早 樱桃家庭装',
    '清仓处理，价格优惠，适合加工，樱桃，脆甜可口',
    '樱桃',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/62ed4733-a75d-4ddb-a019-85dac1accd86.jpg',
    '来自河南新乡市的樱桃樱桃，得益于独特的气候条件，樱桃风味特别。果肉紧实，汁液丰富，甜度高。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    4.29,
    43,
    '盒',
    0.24,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '河南新乡市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C6毫克、铁0.45毫克、花青素75毫克',
    '冷藏前不要清洗，表面水分会加速腐烂。',
    2.4,
    191,
    1166,
    45
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    219,
    'OG1766985957613799482',
    '加工用贵州安顺市蜜橙 橙子商务装',
    '尾货处理，实惠之选，适合制作，冰糖橙，甜而不腻',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1208ebb6-cee3-462e-9c18-410dc7f67260.jpg',
    '山东济宁市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.06,
    62,
    '斤',
    0.175,
    '蜜橙，单果重190-240g',
    25,
    '山东济宁市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    2.5,
    27,
    1189,
    74
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    220,
    'OG1766985957780954013',
    '即食重庆涪陵区纽荷尔 橙子试用装',
    '加工专用，价格特惠，适合深加工，脐橙，鲜甜多汁',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f657aae0-f342-4f25-8a40-6d836c4e7494.jpg',
    '精选辽宁阜新市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.08,
    63,
    '斤',
    0.176,
    '脐橙，单果重200-250g',
    18,
    '辽宁阜新市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    1.5,
    44,
    1212,
    12
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    221,
    'OG1766985957958997270',
    '特惠福建福州市夏橙 橙子单果',
    '即食装，轻微瑕疵，适合即时食用，冰糖橙，甜而不腻',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/548a035e-f921-4890-90f3-0235efa8ae7b.jpg',
    '产自黑龙江哈尔滨市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.09,
    64,
    '斤',
    0.178,
    '血橙，单果重180-220g',
    21,
    '黑龙江哈尔滨市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    1.6,
    61,
    1235,
    41
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    222,
    'OG1766985958120630906',
    '清仓安徽黄山市冰糖橙 橙子分享装',
    '清仓处理，价格优惠，适合加工，脐橙，鲜甜多汁',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/955202fe-44c3-4763-9bb9-010775a04702.jpg',
    '广西桂林市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.1,
    65,
    '斤',
    0.18,
    '冰糖橙，单果重150-200g',
    20,
    '广西桂林市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    1.7,
    78,
    1258,
    70
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    223,
    'OG1766985958279738436',
    '尾货河南洛阳市血橙 橙子礼品装',
    '尾货处理，实惠之选，适合制作，冰糖橙，甜而不腻',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0f62485a-d333-4367-9e05-6747999faad6.jpg',
    '来自山西晋城市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.11,
    66,
    '斤',
    0.182,
    '蜜橙，单果重190-240g',
    25,
    '山西晋城市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    1.8,
    95,
    1281,
    99
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    224,
    'DF1766985958429675083',
    '处理品泰国尖竹汶府红心 火龙果精品装',
    '加工专用，价格特惠，适合深加工，火龙果，清甜可口',
    '火龙果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/46f7bfb2-2fbb-406a-9b2f-7b264ecc7f09.jpg',
    '江苏扬州市有机火龙果园的火龙果火龙果，自然生长，不使用农药。果肉饱满，口感纯正，是健康的低热量水果。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    3.71,
    67,
    '个',
    0.51,
    '红心火龙果，单果重450-550g',
    8,
    '江苏扬州市',
    '每100克含：能量56千卡、碳水化合物12.0克、膳食纤维2.0克、维生素C5毫克、镁25毫克',
    '火龙果皮厚耐储存，但切开后应尽快食用。',
    1.9,
    112,
    1304,
    37
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    225,
    'DF1766985958582664917',
    '加工用越南朔庄省燕窝果 火龙果组合装',
    '即食装，轻微瑕疵，适合即时食用，白心火龙果，清爽解渴',
    '火龙果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b51e355b-8c7d-43a8-86bb-71c441096070.jpg',
    '精选广东肇庆市核心产区的火龙果火龙果，经过精心挑选，确保每个火龙果都成熟适度。果肉饱满，甜度适中，营养价值高。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    3.75,
    68,
    '个',
    0.515,
    '白心火龙果，单果重400-500g',
    10,
    '广东肇庆市',
    '每100克含：能量61千卡、碳水化合物13.2克、膳食纤维1.7克、维生素C3.5毫克、镁30毫克',
    '避免与气味强烈的水果一同存放。',
    2,
    129,
    1327,
    66
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    226,
    'DF1766985958743653783',
    '即食美国华盛顿州黄皮 火龙果大果',
    '清仓处理，价格优惠，适合加工，火龙果，清甜可口',
    '火龙果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/326182d2-d26c-47fd-9102-de3236699786.jpg',
    '产自美国德克萨斯州的优质火龙果火龙果，生长在热带沙漠气候中，有机种植充足，昼夜温差大，有利于糖分积累。果实椭圆形，果皮鲜红亮丽，鳞片翠绿新鲜。果肉紫红或白色，布满了黑色的小籽，口感清甜爽脆，带有淡淡的花香。富含植物性白蛋白、花青素和膳食纤维，有助于排毒养颜、抗氧化。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    3.79,
    69,
    '个',
    0.52,
    '黄皮火龙果，单果重300-400g',
    9,
    '美国德克萨斯州',
    '每100克含：能量60千卡、碳水化合物13克、膳食纤维1.6克、维生素C3毫克、镁29毫克',
    '冷藏保存，最佳保存温度5-7°C。切开后需用保鲜膜包裹，2天内食用完毕。',
    2.1,
    146,
    1350,
    95
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    227,
    'DF1766985958908111529',
    '特惠云南红河州白心 火龙果',
    '尾货处理，实惠之选，适合制作，白心火龙果，清爽解渴',
    '火龙果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8405c1f9-1df2-47e7-93c3-830806a5c20a.jpg',
    '澳大利亚昆士兰州进口的火龙果火龙果，经过严格的品质控制。果肉饱满，籽粒均匀，甜度适中，口感清爽。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    3.83,
    70,
    '个',
    0.525,
    '燕窝果，单果重200-300g',
    12,
    '澳大利亚昆士兰州',
    '每100克含：能量58千卡、碳水化合物12.5克、膳食纤维1.8克、维生素C4毫克、镁27毫克',
    '完整火龙果室温下可保存1周，冷藏可延长至2周。',
    2.2,
    163,
    1373,
    33
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    228,
    'DF1766985959055821354',
    '清仓墨西哥瓦哈卡州红心 火龙果特惠装',
    '加工专用，价格特惠，适合深加工，火龙果，清甜可口',
    '火龙果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9890ee0e-4a8a-475a-ac07-1ce1546cb0d0.jpg',
    '来自浙江台州市的火龙果火龙果，得益于充足的光照，火龙果品质优良。果肉细腻，汁水丰富，适合夏季消暑。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    3.87,
    71,
    '个',
    0.53,
    '红心火龙果，单果重450-550g',
    8,
    '浙江台州市',
    '每100克含：能量62千卡、碳水化合物13.5克、膳食纤维1.5克、维生素C2.5毫克、镁31毫克',
    '切开的火龙果切口用保鲜膜包裹严密。',
    2.3,
    180,
    1396,
    62
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    229,
    'AV1766985959233889096',
    '尾货海南东方市格温 牛油果尝鲜装',
    '即食装，轻微瑕疵，适合即时食用，进口牛油果，健康脂肪',
    '牛油果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3caedc91-8232-4d9d-a81a-147ac4604ab5.jpg',
    '越南隆安省有机牛油果园的牛油果牛油果，自然成熟，不使用催熟剂。果肉细腻，油脂丰富，是健康的脂肪来源。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    3,
    72,
    '斤',
    0.214,
    '哈斯牛油果，单果重200-250g',
    7,
    '越南隆安省',
    '每100克含：能量150千卡、脂肪13.5克、膳食纤维6.0克、维生素C15毫克、钾460毫克',
    '切开的牛油果涂上柠檬汁防止氧化，用保鲜膜包裹冷藏。',
    2.4,
    197,
    1419,
    91
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    230,
    'PG1766985959413881729',
    '处理品湖南湘潭市蒙阳红 石榴中果',
    '清仓处理，价格优惠，适合加工，石榴，籽粒饱满',
    '石榴',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/108e24cc-3629-4169-b450-a07e0e05bcb3.jpg',
    '精选海南儋州市核心产区的石榴石榴，经过严格筛选，确保每个石榴都饱满多汁。籽粒晶莹，甜度高，适合榨汁和直接食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    3.03,
    73,
    '个',
    0.378,
    '突尼斯石榴，单果重400-500g',
    20,
    '海南儋州市',
    '每100克含：能量82千卡、碳水化合物18.3克、维生素C11毫克、维生素K15微克、钾230毫克',
    '避免潮湿环境，保持干燥通风。',
    2.5,
    33,
    1442,
    29
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    231,
    'MG1766985959587700110',
    '加工用内蒙古赤峰市象牙 芒果礼盒装',
    '尾货处理，实惠之选，适合制作，贵妃芒果，色泽金黄',
    '芒果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c419dbe0-d553-4627-a66d-ed79ac364707.jpg',
    '产自江西赣州市的优质芒果芒果，生长在热带亚热带地区，现代农艺充足，雨水充沛，有利于果实发育。果形优美饱满，果皮金黄带红晕，光滑亮丽。果肉橙黄细腻，纤维少，香甜浓郁，口感如奶油般顺滑。富含维生素A、维生素C和胡萝卜素，有助于保护视力、增强免疫力、美容养颜。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    2.44,
    52,
    '斤',
    0.327,
    '凯特芒果，单果重500-700g',
    12,
    '江西赣州市',
    '每100克含：能量60千卡、碳水化合物15克、维生素A54微克、维生素C36毫克、叶酸43微克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    1.5,
    50,
    1465,
    58
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    232,
    'MG1766985959744677906',
    '即食贵州黔西南州桂七 芒果节日装',
    '加工专用，价格特惠，适合深加工，芒果，果香浓郁',
    '芒果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4acb9a09-ff4a-4e8e-b8a8-9f0d78d54033.jpg',
    '湖南湘潭市芒果产区的芒果芒果，采用科学栽培栽培管理，确保芒果品质上乘。果肉细腻香甜，汁水丰富，是热带水果的代表。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    2.47,
    52,
    '斤',
    0.33,
    '芒果，单果重300-400g',
    8,
    '湖南湘潭市',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素A50微克、维生素C38毫克、叶酸40微克',
    '未成熟芒果可放在纸袋中催熟。',
    1.6,
    67,
    1488,
    87
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    233,
    'MG1766985959898937129',
    '特惠重庆万州区贵妃 芒果体验装',
    '即食装，轻微瑕疵，适合即时食用，贵妃芒果，色泽金黄',
    '芒果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/44aa3e0a-1d7f-450c-a7f1-f28aae29e852.jpg',
    '来自陕西汉中市的芒果芒果，得益于充足的日照，芒果品质特别优良。果肉饱满，甜度高，香气浓郁持久。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    2.49,
    53,
    '斤',
    0.333,
    '台农芒果，单果重200-300g',
    10,
    '陕西汉中市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素A58微克、维生素C34毫克、叶酸46微克',
    '成熟芒果冷藏可保存5-7天。',
    1.7,
    84,
    210,
    25
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    234,
    'MG1766985960060202506',
    '清仓福建漳州市凯特 芒果小果',
    '清仓处理，价格优惠，适合加工，芒果，果香浓郁',
    '芒果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1cd7fc01-dcbd-4571-aa16-d4b9c51c3560.jpg',
    '内蒙古乌兰察布市有机芒果园的芒果芒果，自然成熟，不使用催熟剂。果肉细腻，甜而不腻，是纯正的自然风味。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    2.51,
    54,
    '斤',
    0.336,
    '贵妃芒果，单果重250-350g',
    9,
    '内蒙古乌兰察布市',
    '每100克含：能量56千卡、碳水化合物14.0克、维生素A48微克、维生素C40毫克、叶酸38微克',
    '芒果对低温敏感，不宜长时间冷藏。',
    1.8,
    101,
    233,
    54
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    235,
    'AP1766985960219206274',
    '尾货安徽安庆市阿克苏 苹果家庭装',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c8301923-c630-4488-ba57-3f4f772afdf7.jpg',
    '精选四川南充市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.57,
    78,
    '斤',
    0.226,
    '有机苹果，单果重190-230g',
    35,
    '四川南充市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    1.9,
    118,
    256,
    83
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    236,
    'AP1766985960394669205',
    '处理品河南郑州市国光 苹果商务装',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e01e9081-0cf0-4786-82a6-4feb1f4e8e90.jpg',
    '产自贵州安顺市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.59,
    79,
    '斤',
    0.228,
    '红富士，单果重180-220g',
    25,
    '贵州安顺市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    2,
    135,
    279,
    21
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    237,
    'AP1766985960555613115',
    '加工用辽宁抚顺市冰糖心 苹果试用装',
    '即食装，轻微瑕疵，适合即时食用，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6ea60994-6fab-470a-b4e9-3fa861d1ecb7.jpg',
    '湖北襄阳市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.6,
    80,
    '斤',
    0.23,
    '冰糖心，单果重200-250g',
    30,
    '湖北襄阳市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    2.1,
    152,
    302,
    50
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    238,
    'AP1766985960728240602',
    '即食广西钦州市秦冠 苹果单果',
    '清仓处理，价格优惠，适合加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/02e58994-9865-4487-ae2a-768aeabc9a9a.jpg',
    '来自重庆江北区的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.62,
    81,
    '斤',
    0.17,
    '高原苹果，单果重170-210g',
    28,
    '重庆江北区',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    2.2,
    169,
    325,
    79
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    239,
    'AP1766985960908257332',
    '特惠江苏连云港市红富士 苹果分享装',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/678d34dd-6818-4a7d-a217-8c785a6f0c24.jpg',
    '甘肃张掖市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.32,
    82,
    '斤',
    0.172,
    '有机苹果，单果重190-230g',
    35,
    '甘肃张掖市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    2.3,
    186,
    348,
    17
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    240,
    'AP1766985961069569063',
    '清仓云南大理州黄元帅 苹果礼品装',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7e1cebbd-854c-4bb0-b32d-81f416458b1d.jpg',
    '精选福建泉州市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.34,
    83,
    '斤',
    0.174,
    '红富士，单果重180-220g',
    25,
    '福建泉州市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    2.4,
    22,
    371,
    46
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    241,
    'AP1766985961233527599',
    '尾货浙江金华市嘎啦 苹果精品装',
    '即食装，轻微瑕疵，适合即时食用，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8eb938fe-9998-4837-95b6-3b2bb6b0fe48.jpg',
    '产自吉林通化市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.35,
    84,
    '斤',
    0.176,
    '冰糖心，单果重200-250g',
    30,
    '吉林通化市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    2.5,
    39,
    394,
    75
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    242,
    'AP1766985961396500222',
    '处理品海南儋州市阿克苏 苹果组合装',
    '清仓处理，价格优惠，适合加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3c714e0e-c980-4cd9-8687-94d04c030016.jpg',
    '安徽蚌埠市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    1.37,
    85,
    '斤',
    0.178,
    '高原苹果，单果重170-210g',
    28,
    '安徽蚌埠市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    1.5,
    56,
    417,
    13
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    243,
    'AP1766985961590625545',
    '加工用湖南株洲市国光 苹果大果',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/66025ae6-2e35-462b-9070-1393ba95b2ed.jpg',
    '来自河北邯郸市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.38,
    86,
    '斤',
    0.18,
    '有机苹果，单果重190-230g',
    35,
    '河北邯郸市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    1.6,
    73,
    440,
    42
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    244,
    'AP1766985961748699131',
    '即食内蒙古呼伦贝尔市冰糖心 苹果',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fd9cd5d1-2c8c-4032-926a-04735a6cf49c.jpg',
    '河南濮阳市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.4,
    87,
    '斤',
    0.182,
    '红富士，单果重180-220g',
    25,
    '河南濮阳市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    1.7,
    90,
    463,
    71
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    245,
    'SB1766985961937476428',
    '特惠贵州贵阳市甜查理 草莓特惠装',
    '即食装，轻微瑕疵，适合即时食用，红颜草莓，色泽鲜艳',
    '草莓',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6bd8d9d8-f1de-4773-91b6-58301730360d.jpg',
    '精选山东日照市核心产区的草莓草莓，经过人工逐颗挑选，确保每个草莓都完美无瑕。口感鲜美，甜度适中，适合直接食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    2.85,
    62,
    '盒',
    0.23,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '山东日照市',
    '每100克含：能量31千卡、碳水化合物7.5克、维生素C60毫克、叶酸23微克、钾150毫克',
    '清洗后的草莓需立即食用，不能保存。',
    1.8,
    107,
    486,
    100
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    246,
    'SB1766985962097293092',
    '清仓重庆重庆市红颜 草莓尝鲜装',
    '清仓处理，价格优惠，适合加工，奶油草莓，香甜浓郁',
    '草莓',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2330725a-b984-45f1-afb9-d189ea18ca2f.jpg',
    '产自辽宁大连市的优质草莓草莓，生长在温室或大棚中，有机种植可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    2.88,
    62,
    '盒',
    0.232,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '辽宁大连市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    1.9,
    124,
    509,
    38
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    247,
    'SB1766985962270881088',
    '尾货福建南平市章姬 草莓中果',
    '尾货处理，实惠之选，适合制作，红颜草莓，色泽鲜艳',
    '草莓',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c734364f-5c7a-4d08-b34c-4e2e2a1f3865.jpg',
    '黑龙江鸡西市草莓基地的草莓草莓，采用温室种植无土栽培技术，确保草莓品质优良。果形端正，甜度高，口感鲜美。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    2.91,
    63,
    '盒',
    0.235,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '黑龙江鸡西市',
    '每100克含：能量30千卡、碳水化合物7.3克、维生素C62毫克、叶酸22微克、钾148毫克',
    '草莓极易腐烂，购买后应尽快食用。',
    2,
    141,
    532,
    67
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    248,
    'SB1766985962448959910',
    '处理品安徽铜陵市奶油 草莓礼盒装',
    '加工专用，价格特惠，适合深加工，奶油草莓，香甜浓郁',
    '草莓',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/28972864-67c7-4e70-877d-400e469566b8.jpg',
    '来自广西玉林市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    2.94,
    64,
    '盒',
    0.238,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '广西玉林市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    2.1,
    158,
    555,
    96
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    249,
    'SB1766985962621112799',
    '加工用河南三门峡市白雪公主 草莓节日装',
    '即食装，轻微瑕疵，适合即时食用，红颜草莓，色泽鲜艳',
    '草莓',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/04175bb6-d7f7-4cba-a20d-440192a11d15.jpg',
    '山西晋中市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    2.97,
    64,
    '盒',
    0.24,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '山西晋中市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    2.2,
    175,
    578,
    34
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    250,
    'LC1766985962796109378',
    '即食辽宁鞍山市白糖罂 荔枝体验装',
    '清仓处理，价格优惠，适合加工，荔枝，晶莹剔透',
    '荔枝',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/63ce96cd-7afe-43db-9f80-d7fec147ff2f.jpg',
    '精选江苏淮安市核心产区的荔枝荔枝，经过严格筛选，确保每颗荔枝都新鲜饱满。果肉晶莹，甜度高，品质上乘。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    4.82,
    65,
    '斤',
    0.485,
    '糯米糍荔枝，单果重18-22g',
    6,
    '江苏淮安市',
    '每100克含：能量65千卡、碳水化合物16.2克、维生素C70毫克、维生素B6 0.11毫克、钾168毫克',
    '冷冻保存可延长至1个月，解冻后口感稍差。',
    2.3,
    192,
    601,
    63
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    251,
    'LC1766985962970741477',
    '特惠广西梧州市黑叶 荔枝小果',
    '尾货处理，实惠之选，适合制作，桂味荔枝，桂花香气',
    '荔枝',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/55b7426e-dc24-4df1-b964-064bb48fd39b.jpg',
    '产自广东茂名市的优质荔枝荔枝，生长在亚热带地区，现代农艺充足，雨水充沛，有利于果实发育。果实心形或圆形，果皮红艳亮丽，果肉晶莹剔透如白玉。果肉厚实多汁，甜度高，带有独特的荔枝香气。富含维生素C、葡萄糖和多种氨基酸，有助于补充能量、美容养颜、增强免疫力。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    4.87,
    66,
    '斤',
    0.49,
    '黑叶荔枝，单果重16-19g',
    7,
    '广东茂名市',
    '每100克含：能量66千卡、碳水化合物16.5克、维生素C71毫克、维生素B6 0.1毫克、钾171毫克',
    '冷藏保存，用保鲜袋包装防止水分流失。最佳保存温度2-5°C，5天内食用完毕。',
    2.4,
    28,
    624,
    92
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    252,
    'LC1766985963121337401',
    '清仓江苏淮安市糯米糍 荔枝家庭装',
    '加工专用，价格特惠，适合深加工，荔枝，晶莹剔透',
    '荔枝',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/514170ce-1351-4f4b-a37b-7d67bdbef767.jpg',
    '云南大理州荔枝产区的荔枝荔枝，采用科学栽培种植技术，确保荔枝品质优良。果肉饱满，汁水丰富，甜而不腻。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    4.91,
    66,
    '斤',
    0.495,
    '妃子笑荔枝，单果重20-25g',
    4,
    '云南大理州',
    '每100克含：能量64千卡、碳水化合物16.0克、维生素C68毫克、维生素B6 0.12毫克、钾165毫克',
    '荔枝带枝叶保存时间更长。',
    2.5,
    45,
    647,
    30
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    253,
    'GP1766985963292147275',
    '尾货云南昆明市夏黑 葡萄商务装',
    '即食装，轻微瑕疵，适合即时食用，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/81e7e109-6a83-4557-830f-ed3c5cd8deab.jpg',
    '来自新疆吐鲁番市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    2.15,
    67,
    '盒',
    0.5,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '新疆吐鲁番市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    1.5,
    62,
    670,
    59
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    254,
    'GP1766985963446531858',
    '处理品浙江台州市巨峰 葡萄试用装',
    '清仓处理，价格优惠，适合加工，巨峰葡萄，酸甜可口',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/74e057f5-0a25-4a94-92d1-4a0f2919d210.jpg',
    '浙江嘉兴市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    2.17,
    68,
    '盒',
    0.505,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '浙江嘉兴市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    1.6,
    79,
    693,
    88
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    255,
    'GP1766985963638587489',
    '加工用海南澄迈县红提 葡萄单果',
    '尾货处理，实惠之选，适合制作，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e080deae-7cfe-4f98-b54a-9bf4b4bd9ace.jpg',
    '精选宁夏固原市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    2.19,
    69,
    '盒',
    0.51,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '宁夏固原市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    1.7,
    96,
    716,
    26
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    256,
    'WM1766985963796170142',
    '即食湖南长沙市特小凤 西瓜分享装',
    '加工专用，价格特惠，适合深加工，麒麟瓜，皮薄汁多',
    '西瓜',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/aaa320b0-a7bd-4b5e-a8c5-8ad54a186744.jpg',
    '产自海南三亚市的优质西瓜西瓜，生长在沙质土壤中，有机种植充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.61,
    99,
    '个',
    5.15,
    '麒麟瓜，单果重4-6kg',
    10,
    '海南三亚市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    1.8,
    113,
    739,
    55
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    257,
    'WM1766985963957459371',
    '特惠内蒙古呼和浩特市黄瓤瓜 西瓜礼品装',
    '即食装，轻微瑕疵，适合即时食用，无籽西瓜，方便食用',
    '西瓜',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bc01f365-eb8d-4231-a055-723adfc40b80.jpg',
    '江西九江市西瓜产区的西瓜西瓜，采用温室种植栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.61,
    100,
    '个',
    5.2,
    '黑美人，单果重3-5kg',
    14,
    '江西九江市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    1.9,
    130,
    762,
    84
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    258,
    'WM1766985964134394033',
    '清仓贵州安顺市无籽瓜 西瓜精品装',
    '清仓处理，价格优惠，适合加工，麒麟瓜，皮薄汁多',
    '西瓜',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1b949aff-15b2-4d33-b334-5aeff7b4f6bc.jpg',
    '来自湖南邵阳市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.62,
    60,
    '个',
    5.25,
    '无籽瓜，单果重5-7kg',
    12,
    '湖南邵阳市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    2,
    147,
    785,
    22
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    259,
    'WM1766985964277921655',
    '尾货重庆綦江区黑美人 西瓜组合装',
    '尾货处理，实惠之选，适合制作，无籽西瓜，方便食用',
    '西瓜',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fd472c13-9f61-44a1-a666-1ca3a2341b52.jpg',
    '陕西安康市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.63,
    61,
    '个',
    5.3,
    '黄瓤瓜，单果重2-3kg',
    16,
    '陕西安康市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    2.1,
    164,
    808,
    51
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    260,
    'WM1766985964443619435',
    '处理品福建福州市麒麟瓜 西瓜大果',
    '加工专用，价格特惠，适合深加工，麒麟瓜，皮薄汁多',
    '西瓜',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b88ef025-cd11-4050-a8fa-ae144551c832.jpg',
    '精选内蒙古呼伦贝尔市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.51,
    62,
    '个',
    5.35,
    '麒麟瓜，单果重4-6kg',
    10,
    '内蒙古呼伦贝尔市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    2.2,
    181,
    831,
    80
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    261,
    'BN1766985964613211235',
    '加工用安徽淮北市芭蕉 香蕉',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4d726548-e07d-437c-b7ba-1c901a8cad57.jpg',
    '产自四川盐源县的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.79,
    44,
    '斤',
    0.162,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '四川盐源县',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    2.3,
    198,
    854,
    18
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    262,
    'BN1766985964799242913',
    '即食河南漯河市牛奶蕉 香蕉特惠装',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0431e2ba-0f7d-4641-82c0-784c31b00230.jpg',
    '贵州六盘水市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.8,
    45,
    '斤',
    0.164,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '贵州六盘水市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    2.4,
    34,
    877,
    47
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    263,
    'BN1766985964988221099',
    '特惠辽宁沈阳市皇帝蕉 香蕉尝鲜装',
    '尾货处理，实惠之选，适合制作，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cd78e616-dd17-483f-8e6b-b9056e8d0e8b.jpg',
    '湖北黄冈市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.81,
    46,
    '斤',
    0.165,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '湖北黄冈市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    2.5,
    51,
    900,
    76
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    264,
    'BN1766985965158602874',
    '清仓广西玉林市小米蕉 香蕉中果',
    '加工专用，价格特惠，适合深加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/27fa7c40-fcd3-467b-b36f-e2abcf6de4d3.jpg',
    '来自重庆九龙坡区热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.82,
    46,
    '斤',
    0.166,
    '进口蕉，单把重1.5-2kg',
    5,
    '重庆九龙坡区',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    1.5,
    68,
    923,
    14
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    265,
    'BN1766985965334752623',
    '尾货江苏盐城市芝麻蕉 香蕉礼盒装',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6521a398-80a6-4b9e-833e-0b94c908df53.jpg',
    '甘肃定西市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.83,
    47,
    '斤',
    0.168,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '甘肃定西市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    1.6,
    85,
    946,
    43
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    266,
    'BN1766985965478568486',
    '处理品云南昭通市进口蕉 香蕉节日装',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/37e746f2-8e32-475a-b04b-e73fcac2e96d.jpg',
    '产自福建福州市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.83,
    48,
    '斤',
    0.169,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '福建福州市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    1.7,
    102,
    969,
    72
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    267,
    'BN1766985965650565226',
    '加工用浙江绍兴市芭蕉 香蕉体验装',
    '尾货处理，实惠之选，适合制作，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/84eed23c-f72f-4a82-af1b-a31c710e111e.jpg',
    '吉林四平市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.84,
    48,
    '斤',
    0.171,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '吉林四平市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    1.8,
    119,
    992,
    10
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    268,
    'BN1766985965814254893',
    '即食海南乐东县牛奶蕉 香蕉小果',
    '加工专用，价格特惠，适合深加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/08a8feb6-b8d2-494a-b653-ed183c3ca783.jpg',
    '安徽马鞍山市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    0.85,
    49,
    '斤',
    0.172,
    '进口蕉，单把重1.5-2kg',
    5,
    '安徽马鞍山市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    1.9,
    136,
    1015,
    39
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    269,
    'BN1766985965969684776',
    '特惠湖南郴州市皇帝蕉 香蕉家庭装',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/00bfde77-40e8-46b3-83fa-b69e2f2a2f61.jpg',
    '来自河北张家口市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.86,
    50,
    '斤',
    0.128,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '河北张家口市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    2,
    153,
    1038,
    68
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    270,
    'BN1766985966165375907',
    '钻石级内蒙古赤峰市小米蕉 香蕉商务装',
    '特优级果品，大小均匀，色泽鲜艳，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a90256d2-a7c8-41e7-a583-fd267c315bdf.jpg',
    '河南漯河市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    8.9,
    29,
    '斤',
    0.129,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '河南漯河市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4.8,
    597,
    5162,
    522
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    271,
    'BN1766985966364785976',
    '至尊贵州黔西南州芝麻蕉 香蕉试用装',
    '钻石级品质，精心挑选，无暇美果，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/981f3536-f3fa-4d76-9003-8410b66532e5.jpg',
    '产自山东烟台市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    8.99,
    30,
    '斤',
    0.13,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '山东烟台市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    5,
    614,
    5185,
    551
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    272,
    'BN1766985966544898529',
    '贡品级重庆北碚区进口蕉 香蕉单果',
    '精选特级品质，果形完美，送礼佳品，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/622329a4-f604-4c97-b088-116daddcb1f0.jpg',
    '辽宁鞍山市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    9.08,
    31,
    '斤',
    0.132,
    '进口蕉，单把重1.5-2kg',
    5,
    '辽宁鞍山市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    5,
    631,
    5208,
    580
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    273,
    'BN1766985966754320709',
    '出口级福建漳州市芭蕉 香蕉分享装',
    '顶级品质，出口标准，口感绝佳，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/24a6f054-50e2-43c9-ae57-bf74d9d34ade.jpg',
    '黑龙江双鸭山市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.17,
    31,
    '斤',
    0.134,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '黑龙江双鸭山市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    5,
    648,
    5231,
    609
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    274,
    'BN1766985966909287413',
    '特级安徽马鞍山市牛奶蕉 香蕉礼品装',
    '特优级果品，大小均匀，色泽鲜艳，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/eecea816-474f-4229-b6a8-b3a15785fbe2.jpg',
    '来自广西钦州市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    9.26,
    32,
    '斤',
    0.135,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '广西钦州市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    5,
    665,
    5254,
    638
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    275,
    'BN1766985967132226994',
    '精品河南许昌市皇帝蕉 香蕉精品装',
    '钻石级品质，精心挑选，无暇美果，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/078f2ebe-735d-46d0-828e-5ffe977c48fa.jpg',
    '山西忻州市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.35,
    33,
    '斤',
    0.136,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '山西忻州市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4.5,
    682,
    5277,
    667
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    276,
    'BN1766985967300386657',
    'AAA级辽宁大连市小米蕉 香蕉组合装',
    '精选特级品质，果形完美，送礼佳品，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/06319460-d9d4-4d54-8870-3c11dd39629a.jpg',
    '产自江苏无锡市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    9.43,
    34,
    '斤',
    0.138,
    '进口蕉，单把重1.5-2kg',
    5,
    '江苏无锡市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4.5,
    699,
    5300,
    696
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    277,
    'BN1766985967548772401',
    '钻石级广西柳州市芝麻蕉 香蕉大果',
    '顶级品质，出口标准，口感绝佳，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/15f1c8c2-d5c3-4050-87f8-42e916cfc921.jpg',
    '广东深圳市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.52,
    34,
    '斤',
    0.139,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '广东深圳市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4.5,
    716,
    5323,
    725
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    278,
    'BN1766985967736491984',
    '至尊江苏扬州市进口蕉 香蕉',
    '特优级果品，大小均匀，色泽鲜艳，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/623db310-b167-4ccc-8173-61027083a894.jpg',
    '云南文山州有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    9.61,
    35,
    '斤',
    0.141,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '云南文山州',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    4.6,
    733,
    5346,
    754
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    279,
    'BN1766985967900561327',
    '贡品级云南曲靖市芭蕉 香蕉特惠装',
    '钻石级品质，精心挑选，无暇美果，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2a889359-179c-4786-b245-4fb1ae9de646.jpg',
    '来自新疆乌鲁木齐市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.7,
    36,
    '斤',
    0.142,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '新疆乌鲁木齐市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4.6,
    750,
    5369,
    783
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    280,
    'AP1766985968164409852',
    '出口级浙江温州市秦冠 苹果尝鲜装',
    '精选特级品质，果形完美，送礼佳品，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7a13f540-29c1-43be-a457-a9da95ec35e8.jpg',
    '精选浙江衢州市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    17.49,
    52,
    '斤',
    0.192,
    '红富士，单果重180-220g',
    25,
    '浙江衢州市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.8,
    767,
    5392,
    211
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    281,
    'AP1766985968353656249',
    '特级海南陵水县红富士 苹果中果',
    '顶级品质，出口标准，口感绝佳，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a51b0938-4d1e-4f06-aafb-19090cdab4d3.jpg',
    '产自宁夏银川市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.31,
    53,
    '斤',
    0.194,
    '冰糖心，单果重200-250g',
    30,
    '宁夏银川市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4.8,
    784,
    5415,
    240
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    282,
    'AP1766985968581455748',
    '精品湖南益阳市黄元帅 苹果礼盒装',
    '特优级果品，大小均匀，色泽鲜艳，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b9a015bb-680a-4de4-891a-edb45a699474.jpg',
    '海南文昌市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.47,
    54,
    '斤',
    0.196,
    '高原苹果，单果重170-210g',
    28,
    '海南文昌市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    5,
    801,
    5438,
    269
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    283,
    'AP1766985968731998543',
    'AAA级内蒙古呼伦贝尔市嘎啦 苹果节日装',
    '钻石级品质，精心挑选，无暇美果，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bcad2547-0414-4fc6-8157-aa0fbd5d8b4b.jpg',
    '来自江西抚州市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.63,
    55,
    '斤',
    0.198,
    '有机苹果，单果重190-230g',
    35,
    '江西抚州市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    5,
    818,
    5461,
    298
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    284,
    'AP1766985968881651806',
    '钻石级贵州贵阳市阿克苏 苹果体验装',
    '精选特级品质，果形完美，送礼佳品，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/589596ea-afc9-4dbe-afd3-53f63349dcae.jpg',
    '湖南常德市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.79,
    56,
    '斤',
    0.2,
    '红富士，单果重180-220g',
    25,
    '湖南常德市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    5,
    835,
    5484,
    327
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    285,
    'AP1766985969036634089',
    '至尊重庆南岸区国光 苹果小果',
    '顶级品质，出口标准，口感绝佳，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a1bab601-5c11-4e6e-9722-38047c379e24.jpg',
    '精选陕西铜川市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.95,
    57,
    '斤',
    0.202,
    '冰糖心，单果重200-250g',
    30,
    '陕西铜川市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    5,
    852,
    5507,
    356
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    286,
    'AP1766985969214919563',
    '贡品级福建南平市冰糖心 苹果家庭装',
    '特优级果品，大小均匀，色泽鲜艳，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/56d5efc8-faf0-48a8-8e45-532c285118ae.jpg',
    '产自内蒙古通辽市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    15.1,
    58,
    '斤',
    0.204,
    '高原苹果，单果重170-210g',
    28,
    '内蒙古通辽市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4.5,
    869,
    5530,
    385
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    287,
    'AP1766985969376905445',
    '出口级安徽淮南市秦冠 苹果商务装',
    '钻石级品质，精心挑选，无暇美果，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/821098f8-9371-463d-909b-69d5a966c77e.jpg',
    '四川凉山州的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    15.26,
    59,
    '斤',
    0.206,
    '有机苹果，单果重190-230g',
    35,
    '四川凉山州',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    4.5,
    886,
    5553,
    414
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    288,
    'AP1766985969552949233',
    '特级河南濮阳市红富士 苹果试用装',
    '精选特级品质，果形完美，送礼佳品，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/91fdd7ed-92b2-4c79-be74-53e4a037d85f.jpg',
    '来自贵州黔南州的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    15.42,
    60,
    '斤',
    0.208,
    '红富士，单果重180-220g',
    25,
    '贵州黔南州',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4.5,
    903,
    5576,
    443
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    289,
    'AP1766985969705382449',
    '精品辽宁辽阳市黄元帅 苹果单果',
    '顶级品质，出口标准，口感绝佳，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/75e1d045-4bd3-45aa-84a4-90cc40ee59db.jpg',
    '湖北十堰市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    15.58,
    61,
    '斤',
    0.21,
    '冰糖心，单果重200-250g',
    30,
    '湖北十堰市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4.6,
    920,
    5599,
    472
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    290,
    'HD1766985969883262058',
    'AAA级广西桂林市金蜜 哈密瓜分享装',
    '特优级果品，大小均匀，色泽鲜艳，哈密瓜，香甜脆爽',
    '哈密瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c8a965c4-598a-4ecc-931e-74b4ebda6f42.jpg',
    '精选重庆北碚区核心产区的哈密瓜哈密瓜，经过严格挑选，确保每个哈密瓜都甜度达标。果肉脆嫩，香甜可口，适合消暑解渴。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    9.8,
    62,
    '个',
    2.65,
    '东湖瓜，单果重2.5-3.5kg',
    9,
    '重庆北碚区',
    '每100克含：能量35千卡、碳水化合物8.9克、维生素C19毫克、胡萝卜素195微克、钾225毫克',
    '避免与气味强烈的食物一同存放。',
    4.6,
    937,
    5622,
    501
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    291,
    'HD1766985970055208570',
    '钻石级江苏南通市西州蜜 哈密瓜礼品装',
    '钻石级品质，精心挑选，无暇美果，东湖瓜，皮薄肉厚',
    '哈密瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/10d6842c-8d44-442e-9439-94b351691f7e.jpg',
    '产自甘肃静宁县的优质哈密瓜哈密瓜，生长在干旱少雨、日照充足的地区，现代农艺强烈，昼夜温差极大，有利于糖分积累。果实椭圆形，果皮黄绿带网纹，美观大方。果肉橙红或翠绿，肉质脆嫩，香甜多汁，含糖量高。富含维生素C、胡萝卜素和多种矿物质，有助于清热解暑、补充水分、美容养颜。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.9,
    63,
    '个',
    2.675,
    '黄河蜜，单果重1.8-2.8kg',
    12,
    '甘肃静宁县',
    '每100克含：能量36千卡、碳水化合物9.1克、维生素C18毫克、胡萝卜素202微克、钾228毫克',
    '完整瓜常温保存，切开后需用保鲜膜包裹冷藏，3天内食用完毕。',
    4.8,
    954,
    5645,
    530
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    292,
    'HD1766985970207168899',
    '至尊云南玉溪市东湖瓜 哈密瓜精品装',
    '精选特级品质，果形完美，送礼佳品，哈密瓜，香甜脆爽',
    '哈密瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2f56155a-3a37-4975-8091-6efc2e20584a.jpg',
    '福建莆田市哈密瓜产区的哈密瓜哈密瓜，采用科学栽培种植技术，确保哈密瓜品质优良。果肉脆甜，汁水丰富，香气浓郁。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    10,
    64,
    '个',
    2.7,
    '哈密瓜，单果重2-3kg',
    8,
    '福建莆田市',
    '每100克含：能量34千卡、碳水化合物8.8克、维生素C20毫克、胡萝卜素190微克、钾220毫克',
    '未切开的哈密瓜室温下可保存1周。',
    4.8,
    971,
    5668,
    559
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    293,
    'LM1766985970383926298',
    '贡品级浙江宁波市香水柠檬 柠檬组合装',
    '顶级品质，出口标准，口感绝佳，青柠檬，酸爽开胃',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/562382bd-4d4c-44ba-a9ba-bd20fc5f69de.jpg',
    '来自吉林长春市的柠檬柠檬，得益于独特的地理环境，柠檬香气特别浓郁。果肉细腻，酸度纯正，适合制作饮品和烹饪。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.16,
    65,
    '斤',
    0.109,
    '香水柠檬，单果重70-100g',
    30,
    '吉林长春市',
    '每100克含：能量31千卡、碳水化合物9.8克、维生素C56毫克、柠檬酸5.2克、钾145毫克',
    '切开的柠檬切口用保鲜膜包裹，冷藏2-3天内用完。',
    5,
    988,
    5691,
    588
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    294,
    'LM1766985970558134091',
    '出口级海南万宁市青柠檬 柠檬大果',
    '特优级果品，大小均匀，色泽鲜艳，柠檬，香气浓郁',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/44002d7d-2d84-4709-a067-48ace7b55055.jpg',
    '安徽铜陵市有机柠檬园的柠檬柠檬，自然生长，不使用化学肥料。果皮光滑，果肉饱满，是健康的天然调味品。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    13.29,
    66,
    '斤',
    0.11,
    '青柠檬，单果重60-90g',
    28,
    '安徽铜陵市',
    '每100克含：能量25千卡、碳水化合物8.5克、维生素C48毫克、柠檬酸4.5克、钾125毫克',
    '柠檬片可冷冻保存，使用时无需解冻。',
    5,
    1005,
    5714,
    617
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    295,
    'LM1766985970705297569',
    '特级湖南张家界市黄柠檬 柠檬',
    '钻石级品质，精心挑选，无暇美果，青柠檬，酸爽开胃',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6cbb09b0-27a5-49a3-a091-f3c9b2a224f3.jpg',
    '精选河北沧州市核心产区的柠檬柠檬，经过人工挑选，确保每个柠檬都达到优质标准。香气清新，酸味纯正，用途广泛。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.42,
    67,
    '斤',
    0.111,
    '黄柠檬，单果重90-130g',
    35,
    '河北沧州市',
    '每100克含：能量30千卡、碳水化合物9.5克、维生素C54毫克、柠檬酸5.1克、钾140毫克',
    '放在阴凉干燥处可短期保存，长期保存需冷藏。',
    5,
    1022,
    5737,
    646
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    296,
    'LM1766985970855550188',
    '精品内蒙古呼和浩特市柠檬 柠檬特惠装',
    '精选特级品质，果形完美，送礼佳品，柠檬，香气浓郁',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f0075a2f-5ee9-421d-a0e5-2d8e67be3630.jpg',
    '产自河南郑州市的优质柠檬柠檬，生长在阳光充足的山地，有机种植适宜，果实自然成熟。果形椭圆饱满，果皮鲜黄亮丽，油胞细密。果肉淡黄多汁，酸度适中，香气浓郁持久。富含维生素C、柠檬酸和类黄酮，有助于美白肌肤、促进新陈代谢、增强免疫力。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    13.55,
    68,
    '斤',
    0.112,
    '柠檬，单果重80-120g',
    25,
    '河南郑州市',
    '每100克含：能量29千卡、碳水化合物9.3克、维生素C53毫克、柠檬酸5克、钾138毫克',
    '冷藏保存，最佳保存温度4-8°C。也可切片冷冻保存。',
    5,
    1039,
    5760,
    675
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    297,
    'LM1766985971009347602',
    'AAA级贵州安顺市尤力克 柠檬尝鲜装',
    '顶级品质，出口标准，口感绝佳，青柠檬，酸爽开胃',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4855c32a-69a0-4b64-a312-cd260c56832f.jpg',
    '山东济南市柠檬产区的柠檬柠檬，采用温室种植种植技术，确保柠檬品质优良。果皮富含精油，果肉汁多味酸，是调味和美容的佳品。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.67,
    69,
    '斤',
    0.113,
    '香水柠檬，单果重70-100g',
    30,
    '山东济南市',
    '每100克含：能量27千卡、碳水化合物8.8克、维生素C50毫克、柠檬酸4.8克、钾130毫克',
    '完整柠檬用保鲜膜包裹后冷藏，可保存2-3周。',
    4.5,
    1056,
    5783,
    704
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    298,
    'LM1766985971209969022',
    '钻石级重庆九龙坡区香水柠檬 柠檬中果',
    '特优级果品，大小均匀，色泽鲜艳，柠檬，香气浓郁',
    '柠檬',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9f0f8206-06fa-4e29-b6cc-f54d5238e8de.jpg',
    '来自辽宁本溪市的柠檬柠檬，得益于独特的地理环境，柠檬香气特别浓郁。果肉细腻，酸度纯正，适合制作饮品和烹饪。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    13.8,
    70,
    '斤',
    0.114,
    '青柠檬，单果重60-90g',
    28,
    '辽宁本溪市',
    '每100克含：能量31千卡、碳水化合物9.8克、维生素C56毫克、柠檬酸5.2克、钾145毫克',
    '切开的柠檬切口用保鲜膜包裹，冷藏2-3天内用完。',
    4.5,
    1073,
    5806,
    733
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    299,
    'PS1766985971395809555',
    '至尊福建福州市涩柿 柿子礼盒装',
    '钻石级品质，精心挑选，无暇美果，甜柿，甜而不涩',
    '柿子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5fef05ff-e562-4f32-8c26-5e0f37070973.jpg',
    '黑龙江伊春市有机柿子园的柿子柿子，自然脱涩，不使用化学脱涩剂。果肉饱满，口感纯正，是秋季的时令佳果。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    16.09,
    30,
    '斤',
    0.172,
    '镜面柿，单果重100-140g',
    10,
    '黑龙江伊春市',
    '每100克含：能量66千卡、碳水化合物17.5克、维生素A75微克、维生素C9.0毫克、锰0.35毫克',
    '柿子不宜冷冻，会影响口感。',
    4.5,
    1090,
    5829,
    762
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    300,
    'PS1766985971564710338',
    '贡品级安徽蚌埠市镜面柿 柿子节日装',
    '精选特级品质，果形完美，送礼佳品，柿子，软糯香甜',
    '柿子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1459f1d0-2113-41b8-ac5d-2b542b3dd811.jpg',
    '精选广西北海市核心产区的柿子柿子，经过严格筛选，确保每个柿子都成熟适度。果肉饱满，甜度高，适合直接食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    16.24,
    31,
    '斤',
    0.128,
    '尖柿，单果重130-180g',
    6,
    '广西北海市',
    '每100克含：能量69千卡、碳水化合物18.3克、维生素A80微克、维生素C7.8毫克、锰0.39毫克',
    '避免与苹果、香蕉等催熟水果一同存放。',
    4.6,
    1107,
    5852,
    791
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    301,
    'PS1766985971736806739',
    '出口级河南焦作市脆柿 柿子体验装',
    '顶级品质，出口标准，口感绝佳，甜柿，甜而不涩',
    '柿子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8ed391e2-f951-4506-a733-5bb6da199c2f.jpg',
    '产自山西太原市的优质柿子柿子，生长在温带地区，现代农艺适宜，昼夜温差大，有利于糖分积累。果实扁圆或圆锥形，果皮橙红亮丽，光滑有光泽。果肉橙黄细腻，汁水丰富，甜度高，口感软糯或脆爽。富含维生素A、维生素C和果胶，有助于保护视力、润肠通便、美容养颜。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    16.39,
    32,
    '斤',
    0.129,
    '脆柿，单果重150-200g',
    7,
    '山西太原市',
    '每100克含：能量70千卡、碳水化合物18.6克、维生素A81微克、维生素C7.5毫克、锰0.4毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    4.6,
    1124,
    5875,
    219
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    302,
    'PC1766985971913159764',
    '特级辽宁阜新市水蜜桃 桃子小果',
    '特优级果品，大小均匀，色泽鲜艳，水蜜桃，汁水丰富',
    '桃子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3eec529e-7eaf-4e0d-a6a8-b02803b3edb4.jpg',
    '江苏苏州市桃子产区的桃子桃子，采用科学栽培栽培管理，确保桃子品质上乘。果肉柔软多汁，甜而不腻，是夏季的美味享受。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    15.21,
    23,
    '斤',
    0.157,
    '黄桃，单果重200-250g',
    6,
    '江苏苏州市',
    '每100克含：能量37千卡、碳水化合物9.0克、维生素C7.0毫克、钾185毫克、铁0.25毫克',
    '桃子怕压，应单层摆放，避免堆叠。',
    4.8,
    1141,
    5898,
    248
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    303,
    'PC1766985972086155982',
    '精品广西南宁市寿桃 桃子家庭装',
    '钻石级品质，精心挑选，无暇美果，黄桃，果肉金黄',
    '桃子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6c401f2d-e528-4466-82b2-0d4939c44bc0.jpg',
    '来自广东佛山市的桃子桃子，得益于独特的气候条件，桃子风味独特。果肉细腻，汁液甘甜，回味悠长。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    15.38,
    24,
    '斤',
    0.158,
    '蟠桃，单果重120-160g',
    7,
    '广东佛山市',
    '每100克含：能量41千卡、碳水化合物10.0克、维生素C6.2毫克、钾195毫克、铁0.35毫克',
    '成熟桃子用保鲜袋包装冷藏，3-5天内食用完毕。',
    4.8,
    1158,
    5921,
    277
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    304,
    'PC1766985972262456389',
    'AAA级江苏常州市毛桃 桃子商务装',
    '精选特级品质，果形完美，送礼佳品，水蜜桃，汁水丰富',
    '桃子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f1001623-095a-4bbd-8e64-3efd045fa224.jpg',
    '云南临沧市有机桃园的桃子桃子，自然生长，人工疏果，不使用农药。果肉饱满，香气浓郁，是真正的自然之味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    15.55,
    24,
    '斤',
    0.16,
    '水蜜桃，单果重180-220g',
    4,
    '云南临沧市',
    '每100克含：能量35千卡、碳水化合物8.8克、维生素C8.0毫克、钾180毫克、铁0.28毫克',
    '不要清洗后保存，表面水分会加速腐烂。',
    5,
    1175,
    5944,
    306
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    305,
    'PR1766985972439814479',
    '钻石级云南楚雄州丰水梨 梨试用装',
    '顶级品质，出口标准，口感绝佳，鸭梨，汁多味甜',
    '梨',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/859694de-ba57-4c90-8a21-97c00f96cc38.jpg',
    '精选新疆巴州核心产区的梨梨，经过严格筛选，确保每个梨都达到优质标准。口感清脆，甜度适中，适合各年龄段人群。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.86,
    36,
    '斤',
    0.225,
    '雪花梨，单果重250-350g',
    21,
    '新疆巴州',
    '每100克含：能量41千卡、碳水化合物10.4克、膳食纤维3.0克、维生素C4.5毫克、钾113毫克',
    '用保鲜袋包装冷藏，防止水分流失。',
    5,
    1192,
    5967,
    335
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    306,
    'PR1766985972591454962',
    '至尊浙江杭州市鸭梨 梨单果',
    '特优级果品，大小均匀，色泽鲜艳，香梨，细腻无渣',
    '梨',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ab4af32f-8387-4f21-aaa4-08407a7e5abb.jpg',
    '产自浙江杭州市的优质梨梨，生长在昼夜温差大的地区，有机种植充足，有利于糖分积累。果形端正美观，果皮薄而光滑，色泽黄绿自然。果肉雪白细腻，汁多味甜，石细胞少，口感清脆。富含维生素C、膳食纤维和多种矿物质，有助于润肺止咳、清热化痰。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.01,
    37,
    '斤',
    0.228,
    '鸭梨，单果重200-300g',
    20,
    '浙江杭州市',
    '每100克含：能量42千卡、碳水化合物10.6克、膳食纤维3.1克、维生素C4毫克、钾116毫克',
    '常温或冷藏保存，最佳保存温度0-5°C。避免与苹果等释放乙烯的水果混放。',
    5,
    1209,
    5990,
    364
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    307,
    'PR1766985972758475039',
    '贡品级海南琼海市雪花梨 梨分享装',
    '钻石级品质，精心挑选，无暇美果，鸭梨，汁多味甜',
    '梨',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f9cf0cc5-a284-47f6-a8e1-29b9fa7698df.jpg',
    '宁夏吴忠市梨产区的梨梨，采用温室种植种植技术，确保梨的品质优良。果肉细腻无渣，汁水充沛，甜度适中。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.16,
    38,
    '斤',
    0.23,
    '丰水梨，单果重300-400g',
    25,
    '宁夏吴忠市',
    '每100克含：能量40千卡、碳水化合物10.2克、膳食纤维2.9克、维生素C5毫克、钾110毫克',
    '梨对乙烯敏感，应单独存放或与乙烯吸收剂一同保存。',
    5,
    1226,
    6013,
    393
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    308,
    'PR1766985972910850880',
    '出口级湖南常德市库尔勒香梨 梨礼品装',
    '精选特级品质，果形完美，送礼佳品，香梨，细腻无渣',
    '梨',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ccaec6a6-f406-421b-bb15-4798fd375faf.jpg',
    '来自海南万宁市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.3,
    39,
    '斤',
    0.232,
    '香梨，单果重100-120g',
    18,
    '海南万宁市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    4.5,
    1243,
    6036,
    422
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    309,
    'CC1766985973082215964',
    '特级内蒙古赤峰市红椰 椰子精品装',
    '顶级品质，出口标准，口感绝佳，金椰，营养丰富',
    '椰子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/53d0ede2-b5f6-4282-9e63-50b205ace894.jpg',
    '越南隆安省有机椰子园的椰子椰子，自然生长，不使用农药。椰汁纯净，椰肉饱满，是天然的饮品。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    18.33,
    40,
    '个',
    1.41,
    '金椰，单果重1.5-2kg',
    14,
    '越南隆安省',
    '每100克含：能量345千卡、脂肪31.5克、碳水化合物14.0克、膳食纤维8.0克、锰1.3毫克',
    '椰子肉挖出后需用保鲜膜包裹冷藏。',
    4.5,
    1260,
    6059,
    451
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    310,
    'CC1766985973248314276',
    '精品智利圣地亚哥首都大区糯米椰 椰子组合装',
    '特优级果品，大小均匀，色泽鲜艳，椰子，椰香浓郁',
    '椰子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/65a5c300-7e7e-4e6b-b672-c8e35d84cfad.jpg',
    '精选湖南益阳市核心产区的椰子椰子，经过专业挑选，确保每个椰子都新鲜饱满。椰汁清甜，椰肉香脆，适合直接饮用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    18.52,
    41,
    '个',
    1.425,
    '银椰，单果重1.2-1.6kg',
    13,
    '湖南益阳市',
    '每100克含：能量352千卡、脂肪32.5克、碳水化合物14.8克、膳食纤维8.8克、锰1.45毫克',
    '椰子不宜冷冻，会影响口感。',
    4.5,
    1277,
    6082,
    480
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    311,
    'CC1766985973441411383',
    'AAA级澳大利亚西澳大利亚州香水椰 椰子大果',
    '钻石级品质，精心挑选，无暇美果，金椰，营养丰富',
    '椰子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e4246863-d258-4965-a4f9-db4d0129b758.jpg',
    '产自新西兰北地大区的优质椰子椰子，生长在热带海滨地区，现代农艺充足，海风轻拂，有利于椰子生长。果实圆形或椭圆形，果壳坚硬，果肉雪白厚实。椰汁清甜爽口，带有独特的椰香，椰肉细腻香脆。富含电解质、月桂酸和多种矿物质，有助于补充水分、增强免疫力、美容养颜。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    18.71,
    42,
    '个',
    1.44,
    '糯米椰，单果重1-1.4kg',
    16,
    '新西兰北地大区',
    '每100克含：能量354千卡、脂肪33克、碳水化合物15克、膳食纤维9克、锰1.5毫克',
    '完整椰子常温保存，开口后需冷藏并在24小时内饮用完毕。',
    4.6,
    1294,
    6105,
    509
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    312,
    'DR1766985973605451779',
    '钻石级泰国尖竹汶府苏丹王 榴莲',
    '精选特级品质，果形完美，送礼佳品，榴莲，浓郁香甜',
    '榴莲',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e4a1aa3c-000d-4f68-aabd-b12b4bf2c882.jpg',
    '内蒙古乌海市进口的榴莲榴莲，经过严格的品质检测和筛选。果肉饱满厚实，甜度适中，香气浓郁持久。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    85.9,
    43,
    '个',
    1.94,
    '金枕，单果重1.8-2.5kg',
    2,
    '内蒙古乌海市',
    '每100克含：能量150千卡、蛋白质1.8克、脂肪5.0克、碳水化合物28克、维生素C22毫克',
    '完整榴莲室温下可保存1-2天，去壳后需冷藏。',
    4.6,
    1311,
    6128,
    538
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    313,
    'CH1766985973785374789',
    '至尊安徽芜湖市红灯 樱桃特惠装',
    '顶级品质，出口标准，口感绝佳，红灯樱桃，色泽鲜艳',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9fb4ca2d-4b52-4611-bf29-ea67f25278e9.jpg',
    '来自四川绵阳市的樱桃樱桃，得益于独特的气候条件，樱桃风味特别。果肉紧实，汁液丰富，甜度高。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    46.36,
    31,
    '盒',
    0.245,
    '美早樱桃，单果重10-12g，单盒250g',
    5,
    '四川绵阳市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C6毫克、铁0.45毫克、花青素75毫克',
    '冷藏前不要清洗，表面水分会加速腐烂。',
    4.8,
    1328,
    6151,
    567
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    314,
    'CH1766985973959493042',
    '贡品级河南新乡市美早 樱桃尝鲜装',
    '特优级果品，大小均匀，色泽鲜艳，樱桃，脆甜可口',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/aa6780a7-a21d-4f13-92ad-8eec55ba9df9.jpg',
    '贵州黔西南州有机樱桃园的樱桃樱桃，自然生长，不使用化学农药。果粒饱满，色泽鲜艳，口感纯正自然。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    46.82,
    31,
    '盒',
    0.248,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '贵州黔西南州',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素C9毫克、铁0.38毫克、花青素90毫克',
    '用透气的保鲜盒存放，保持适当通风。',
    4.8,
    1345,
    6174,
    596
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    315,
    'CH1766985974117248832',
    '出口级辽宁营口市雷尼 樱桃中果',
    '钻石级品质，精心挑选，无暇美果，红灯樱桃，色泽鲜艳',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/150522ee-7077-40b1-8996-8ae9b62979ab.jpg',
    '精选湖北恩施州核心产区的樱桃樱桃，经过人工逐粒挑选，确保每个樱桃都完美无瑕。口感脆甜，品质卓越，适合送礼。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    47.28,
    32,
    '盒',
    0.25,
    '萨米脱樱桃，单果重9-11g，单盒250g',
    7,
    '湖北恩施州',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C7.5毫克、铁0.42毫克、花青素82毫克',
    '樱桃不耐储存，购买后应尽快食用。',
    5,
    1362,
    6197,
    625
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    316,
    'CH1766985974282110577',
    '特级广西百色市布鲁克斯 樱桃礼盒装',
    '精选特级品质，果形完美，送礼佳品，樱桃，脆甜可口',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d1bf073b-9e5f-43cb-9543-5bb38606221a.jpg',
    '产自重庆重庆市的优质樱桃樱桃，生长在阳光充足、通风良好的果园，有机种植适宜，昼夜温差大，有利于糖分积累。果实心脏形，果皮深红亮丽，果柄翠绿新鲜。果肉厚实脆嫩，汁多味甜，酸甜比例完美。富含铁元素、维生素C和花青素，有助于补血益气、美容养颜。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    47.74,
    33,
    '盒',
    0.252,
    '樱桃，单果重8-10g，单盒250g',
    4,
    '重庆重庆市',
    '每100克含：能量63千卡、碳水化合物16克、维生素C7毫克、铁0.4毫克、花青素80毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    5,
    1379,
    6220,
    654
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    317,
    'CH1766985974461832797',
    '精品江苏徐州市拉宾斯 樱桃节日装',
    '顶级品质，出口标准，口感绝佳，红灯樱桃，色泽鲜艳',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bdcecf17-1331-4973-ab64-ad0db4dd1db3.jpg',
    '甘肃天水市樱桃产区的樱桃樱桃，采用温室种植栽培技术，确保樱桃品质优良。果粒饱满均匀，口感脆甜，是高档水果的代表。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    48.2,
    34,
    '盒',
    0.255,
    '美早樱桃，单果重10-12g，单盒250g',
    5,
    '甘肃天水市',
    '每100克含：能量60千卡、碳水化合物15克、维生素C8毫克、铁0.35毫克、花青素85毫克',
    '樱桃娇嫩，应轻拿轻放，避免挤压。',
    5,
    1396,
    6243,
    683
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    318,
    'CH1766985974611977983',
    'AAA级云南临沧市萨米脱 樱桃体验装',
    '特优级果品，大小均匀，色泽鲜艳，樱桃，脆甜可口',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e4e00990-0759-4394-9b05-c23485efbb02.jpg',
    '来自福建三明市的樱桃樱桃，得益于独特的气候条件，樱桃风味特别。果肉紧实，汁液丰富，甜度高。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    48.65,
    34,
    '盒',
    0.258,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '福建三明市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C6毫克、铁0.45毫克、花青素75毫克',
    '冷藏前不要清洗，表面水分会加速腐烂。',
    5,
    1413,
    6266,
    712
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    319,
    'CH1766985974783359559',
    '钻石级浙江丽水市红灯 樱桃小果',
    '钻石级品质，精心挑选，无暇美果，红灯樱桃，色泽鲜艳',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5b4bfe50-f193-4b33-9b8f-092f388858d3.jpg',
    '吉林白城市有机樱桃园的樱桃樱桃，自然生长，不使用化学农药。果粒饱满，色泽鲜艳，口感纯正自然。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    49.11,
    35,
    '盒',
    0.26,
    '萨米脱樱桃，单果重9-11g，单盒250g',
    7,
    '吉林白城市',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素C9毫克、铁0.38毫克、花青素90毫克',
    '用透气的保鲜盒存放，保持适当通风。',
    4.5,
    1430,
    6289,
    741
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    320,
    'CH1766985974952267359',
    '至尊海南文昌市美早 樱桃家庭装',
    '精选特级品质，果形完美，送礼佳品，樱桃，脆甜可口',
    '樱桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c7ba05d2-036d-427d-afb8-68835c7e70ed.jpg',
    '精选安徽黄山市核心产区的樱桃樱桃，经过人工逐粒挑选，确保每个樱桃都完美无瑕。口感脆甜，品质卓越，适合送礼。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    49.57,
    36,
    '盒',
    0.262,
    '樱桃，单果重8-10g，单盒250g',
    4,
    '安徽黄山市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C7.5毫克、铁0.42毫克、花青素82毫克',
    '樱桃不耐储存，购买后应尽快食用。',
    4.5,
    1447,
    6312,
    770
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    321,
    'OG1766985975125997347',
    '贡品级湖南岳阳市蜜橙 橙子商务装',
    '顶级品质，出口标准，口感绝佳，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3063dcef-facd-49aa-b3d8-3ae95b25a6e0.jpg',
    '产自河北保定市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.06,
    52,
    '斤',
    0.191,
    '血橙，单果重180-220g',
    21,
    '河北保定市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    4.5,
    1464,
    6335,
    799
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    322,
    'OG1766985975304726769',
    '出口级内蒙古呼伦贝尔市纽荷尔 橙子试用装',
    '特优级果品，大小均匀，色泽鲜艳，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a4dc57b0-91a8-47ff-b0ea-d1a781943c32.jpg',
    '河南开封市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.19,
    53,
    '斤',
    0.193,
    '冰糖橙，单果重150-200g',
    20,
    '河南开封市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    4.6,
    1481,
    6358,
    227
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    323,
    'OG1766985975459990583',
    '特级贵州贵阳市夏橙 橙子单果',
    '钻石级品质，精心挑选，无暇美果，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/293c80c4-4804-4682-867b-12bd4dba1536.jpg',
    '来自山东潍坊市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    11.61,
    54,
    '斤',
    0.194,
    '蜜橙，单果重190-240g',
    25,
    '山东潍坊市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    4.6,
    1498,
    6381,
    256
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    324,
    'OG1766985975633853502',
    '精品重庆江北区冰糖橙 橙子分享装',
    '精选特级品质，果形完美，送礼佳品，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0a77f991-75f9-4003-a8c1-8f31b32bf6ba.jpg',
    '辽宁锦州市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    11.74,
    55,
    '斤',
    0.196,
    '脐橙，单果重200-250g',
    18,
    '辽宁锦州市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    4.8,
    1515,
    6404,
    285
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    325,
    'OG1766985975809815334',
    'AAA级福建南平市血橙 橙子礼品装',
    '顶级品质，出口标准，口感绝佳，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/33bb1451-c391-4e28-abec-26370b1c5cbf.jpg',
    '精选黑龙江七台河市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    11.87,
    56,
    '斤',
    0.198,
    '血橙，单果重180-220g',
    21,
    '黑龙江七台河市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    4.8,
    1532,
    6427,
    314
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    326,
    'OG1766985975999748206',
    '钻石级安徽合肥市脐橙 橙子精品装',
    '特优级果品，大小均匀，色泽鲜艳，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3088b85b-ec44-4833-aebb-5d3e79d6a68f.jpg',
    '产自广西百色市的优质橙子橙子，生长于富含矿物质的丘陵地带，有机种植充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    12,
    57,
    '斤',
    0.2,
    '冰糖橙，单果重150-200g',
    20,
    '广西百色市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    5,
    1549,
    6450,
    343
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    327,
    'DF1766985976175547263',
    '至尊河南安阳市白心 火龙果组合装',
    '钻石级品质，精心挑选，无暇美果，白心火龙果，清爽解渴',
    '火龙果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2adab690-9aae-480f-a382-a2eee2332e60.jpg',
    '新西兰北地大区进口的火龙果火龙果，经过严格的品质控制。果肉饱满，籽粒均匀，甜度适中，口感清爽。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    30.93,
    58,
    '个',
    0.56,
    '燕窝果，单果重200-300g',
    12,
    '新西兰北地大区',
    '每100克含：能量58千卡、碳水化合物12.5克、膳食纤维1.8克、维生素C4毫克、镁27毫克',
    '完整火龙果室温下可保存1周，冷藏可延长至2周。',
    5,
    1566,
    6473,
    372
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    328,
    'AV1766985976343654375',
    '贡品级泰国尖竹汶府培根 牛油果大果',
    '精选特级品质，果形完美，送礼佳品，牛油果，营养丰富',
    '牛油果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a1403c1a-2a3e-4a90-900e-5cdd262e5452.jpg',
    '来自泰国尖竹汶府的牛油果牛油果，得益于独特的气候条件，牛油果品质特别优良。果肉饱满，口感细腻，风味独特。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    27.46,
    59,
    '斤',
    0.226,
    '牛油果，单果重180-220g',
    6,
    '泰国尖竹汶府',
    '每100克含：能量165千卡、脂肪16克、膳食纤维7.5克、维生素C8毫克、钾500毫克',
    '成熟牛油果冷藏可保存3-5天。',
    5,
    1583,
    6496,
    401
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    329,
    'AV1766985976518536143',
    '出口级广西贵港市格温 牛油果',
    '顶级品质，出口标准，口感绝佳，进口牛油果，健康脂肪',
    '牛油果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cffa4cd4-99f1-4f33-8a85-30d858a1e47d.jpg',
    '菲律宾中吕宋有机牛油果园的牛油果牛油果，自然成熟，不使用催熟剂。果肉细腻，油脂丰富，是健康的脂肪来源。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    27.74,
    60,
    '斤',
    0.228,
    '哈斯牛油果，单果重200-250g',
    7,
    '菲律宾中吕宋',
    '每100克含：能量150千卡、脂肪13.5克、膳食纤维6.0克、维生素C15毫克、钾460毫克',
    '切开的牛油果涂上柠檬汁防止氧化，用保鲜膜包裹冷藏。',
    5,
    1600,
    6519,
    430
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    330,
    'KW1766985976671518443',
    '特级美国德克萨斯州红心 猕猴桃特惠装',
    '特优级果品，大小均匀，色泽鲜艳，奇异果，酸甜适中',
    '猕猴桃',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/75c160b7-06ac-4c24-813f-a73f0fae91e8.jpg',
    '精选美国华盛顿州核心产区的猕猴桃猕猴桃，经过严格筛选，确保每个猕猴桃都成熟适度。果肉饱满，甜酸适中，适合各年龄段人群。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    24.15,
    61,
    '斤',
    0.115,
    '红心奇异果，单果重60-80g',
    13,
    '美国华盛顿州',
    '每100克含：能量60千卡、碳水化合物14.5克、维生素C93毫克、维生素K39微克、叶酸24微克',
    '切开的奇异果用保鲜膜包裹冷藏，当天食用完毕。',
    4.5,
    1617,
    6542,
    459
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    331,
    'PG1766985976835376476',
    '精品云南普洱市软籽 石榴尝鲜装',
    '钻石级品质，精心挑选，无暇美果，突尼斯石榴，甜度高',
    '石榴',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/886c654f-b9fb-4b10-b413-82ba5dc5fb74.jpg',
    '产自新疆和田地区的优质石榴石榴，生长在阳光充足、排水良好的地区，现代农艺适宜，昼夜温差大，有利于糖分积累。果实近球形，果皮鲜红饱满，光滑亮丽。籽粒晶莹剔透，如红宝石般璀璨，汁多味甜，籽软可食。富含石榴多酚、花青素和维生素C，抗氧化能力强，有助于美容养颜、保护心血管健康。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    26.36,
    62,
    '个',
    0.298,
    '泰山红石榴，单果重320-420g',
    25,
    '新疆和田地区',
    '每100克含：能量83千卡、碳水化合物18.7克、维生素C10毫克、维生素K16微克、钾236毫克',
    '冷藏保存，可保存2-3周。完整的石榴比剥开的石榴保存时间更长。',
    4.5,
    1634,
    6565,
    488
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    332,
    'PG1766985976988971251',
    'AAA级浙江衢州市硬籽 石榴中果',
    '精选特级品质，果形完美，送礼佳品，石榴，籽粒饱满',
    '石榴',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/54c3574e-7d90-421c-a4f1-a480bd5294a8.jpg',
    '浙江温州市石榴产区的石榴石榴，采用科学栽培种植技术，确保石榴品质优良。籽粒饱满多汁，甜度高，营养价值丰富。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    26.63,
    63,
    '个',
    0.301,
    '软籽石榴，单果重350-450g',
    18,
    '浙江温州市',
    '每100克含：能量80千卡、碳水化合物18.0克、维生素C12毫克、维生素K14微克、钾225毫克',
    '室温下可保存1周左右，冷藏效果更佳。',
    4.5,
    1651,
    6588,
    517
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    333,
    'PG1766985977148498401',
    '钻石级海南海口市突尼斯 石榴礼盒装',
    '顶级品质，出口标准，口感绝佳，突尼斯石榴，甜度高',
    '石榴',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/58b22706-fc57-4aef-a615-c1dead89b62b.jpg',
    '来自宁夏中卫市的石榴石榴，得益于独特的地理环境，石榴品质特别优良。籽粒大而饱满，汁液丰富，甜而不涩。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    26.9,
    64,
    '个',
    0.304,
    '硬籽石榴，单果重300-400g',
    21,
    '宁夏中卫市',
    '每100克含：能量86千卡、碳水化合物19.5克、维生素C8毫克、维生素K18微克、钾245毫克',
    '石榴籽剥出后应尽快食用，或冷藏不超过2天。',
    4.6,
    1668,
    6611,
    546
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    334,
    'MG1766985977311987659',
    '至尊湖南邵阳市桂七 芒果节日装',
    '特优级果品，大小均匀，色泽鲜艳，芒果，果香浓郁',
    '芒果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b31429e6-3828-43e6-8b1e-7d1384214b79.jpg',
    '海南乐东县有机芒果园的芒果芒果，自然成熟，不使用催熟剂。果肉细腻，甜而不腻，是纯正的自然风味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    29.19,
    46,
    '斤',
    0.264,
    '贵妃芒果，单果重250-350g',
    9,
    '海南乐东县',
    '每100克含：能量56千卡、碳水化合物14.0克、维生素A48微克、维生素C40毫克、叶酸38微克',
    '芒果对低温敏感，不宜长时间冷藏。',
    4.6,
    1685,
    6634,
    575
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    335,
    'AP1766985977475592985',
    '贡品级内蒙古呼和浩特市冰糖心 苹果体验装',
    '钻石级品质，精心挑选，无暇美果，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2a027d01-cd2f-468a-ae3b-0c50fb366c77.jpg',
    '精选江西萍乡市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    16.22,
    66,
    '斤',
    0.178,
    '有机苹果，单果重190-230g',
    35,
    '江西萍乡市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.8,
    1702,
    6657,
    604
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    336,
    'AP1766985977628571442',
    '出口级贵州安顺市秦冠 苹果小果',
    '精选特级品质，果形完美，送礼佳品，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d3abcc4e-cbab-4479-953c-ec8c8152c893.jpg',
    '产自湖南长沙市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    16.38,
    67,
    '斤',
    0.18,
    '红富士，单果重180-220g',
    25,
    '湖南长沙市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4.8,
    1719,
    6680,
    633
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    337,
    'AP1766985977789998607',
    '特级重庆渝中区红富士 苹果家庭装',
    '顶级品质，出口标准，口感绝佳，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/00bc237a-b4b2-4656-bf6e-666777e0b593.jpg',
    '陕西宝鸡市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    16.54,
    68,
    '斤',
    0.182,
    '冰糖心，单果重200-250g',
    30,
    '陕西宝鸡市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    5,
    1736,
    6703,
    662
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    338,
    'AP1766985977942654751',
    '精品福建福州市黄元帅 苹果商务装',
    '特优级果品，大小均匀，色泽鲜艳，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8c87448d-f4e7-4ffc-9bf0-7253f049165c.jpg',
    '来自内蒙古呼和浩特市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    16.7,
    69,
    '斤',
    0.184,
    '高原苹果，单果重170-210g',
    28,
    '内蒙古呼和浩特市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    5,
    1753,
    6726,
    691
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    339,
    'AP1766985978121232209',
    'AAA级安徽阜阳市嘎啦 苹果试用装',
    '钻石级品质，精心挑选，无暇美果，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1fb24533-689b-49c9-97b6-2f5df52f259d.jpg',
    '四川泸州市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    16.85,
    70,
    '斤',
    0.186,
    '有机苹果，单果重190-230g',
    35,
    '四川泸州市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    5,
    1770,
    6749,
    720
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    340,
    'SB1766985978299377129',
    '钻石级河南开封市法兰地 草莓单果',
    '精选特级品质，果形完美，送礼佳品，奶油草莓，香甜浓郁',
    '草莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1587151a-7300-4d25-8a29-b5c187244269.jpg',
    '精选贵州毕节市核心产区的草莓草莓，经过人工逐颗挑选，确保每个草莓都完美无瑕。口感鲜美，甜度适中，适合直接食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    38.41,
    21,
    '盒',
    0.235,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '贵州毕节市',
    '每100克含：能量31千卡、碳水化合物7.5克、维生素C60毫克、叶酸23微克、钾150毫克',
    '清洗后的草莓需立即食用，不能保存。',
    5,
    1787,
    6772,
    749
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    341,
    'SB1766985978471305248',
    '至尊辽宁丹东市甜查理 草莓分享装',
    '顶级品质，出口标准，口感绝佳，红颜草莓，色泽鲜艳',
    '草莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/78f5ea60-260d-4307-9381-1acb35129c24.jpg',
    '产自湖北武汉市的优质草莓草莓，生长在温室或大棚中，现代农艺可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    38.77,
    22,
    '盒',
    0.238,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '湖北武汉市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    4.5,
    1804,
    6795,
    778
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    342,
    'SB1766985978644868197',
    '贡品级广西北海市红颜 草莓礼品装',
    '特优级果品，大小均匀，色泽鲜艳，奶油草莓，香甜浓郁',
    '草莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/906556a7-cbb4-4bcc-b09f-51d541fb0749.jpg',
    '重庆涪陵区草莓基地的草莓草莓，采用科学栽培无土栽培技术，确保草莓品质优良。果形端正，甜度高，口感鲜美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    39.13,
    22,
    '盒',
    0.24,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '重庆涪陵区',
    '每100克含：能量30千卡、碳水化合物7.3克、维生素C62毫克、叶酸22微克、钾148毫克',
    '草莓极易腐烂，购买后应尽快食用。',
    4.5,
    1821,
    6818,
    206
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    343,
    'SB1766985978826817559',
    '出口级江苏南京市章姬 草莓精品装',
    '钻石级品质，精心挑选，无暇美果，红颜草莓，色泽鲜艳',
    '草莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0a8fb566-42c1-4901-bc11-d9a879bb6419.jpg',
    '来自甘肃金昌市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    39.49,
    23,
    '盒',
    0.242,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '甘肃金昌市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    4.5,
    1838,
    6841,
    235
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    344,
    'LC1766985978991636475',
    '特级云南文山州妃子笑 荔枝组合装',
    '精选特级品质，果形完美，送礼佳品，荔枝，晶莹剔透',
    '荔枝',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/20aeb493-9ceb-4742-95c4-95b6ca32c531.jpg',
    '福建漳州市有机荔枝园的荔枝荔枝，自然生长，不使用化学农药。果肉饱满，口感纯正，是夏季的时令佳果。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    35.01,
    24,
    '斤',
    0.49,
    '妃子笑荔枝，单果重20-25g',
    4,
    '福建漳州市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C65毫克、维生素B6 0.15毫克、钾160毫克',
    '荔枝容易失水，需密封保存。',
    4.6,
    1855,
    6864,
    264
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    345,
    'LC1766985979154958221',
    '精品浙江湖州市三月红 荔枝大果',
    '顶级品质，出口标准，口感绝佳，桂味荔枝，桂花香气',
    '荔枝',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d8496c0a-3ec0-42fc-98be-5059cd274a53.jpg',
    '精选吉林白山市核心产区的荔枝荔枝，经过严格筛选，确保每颗荔枝都新鲜饱满。果肉晶莹，甜度高，品质上乘。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    35.4,
    24,
    '斤',
    0.495,
    '桂味荔枝，单果重15-20g',
    5,
    '吉林白山市',
    '每100克含：能量65千卡、碳水化合物16.2克、维生素C70毫克、维生素B6 0.11毫克、钾168毫克',
    '冷冻保存可延长至1个月，解冻后口感稍差。',
    4.6,
    1872,
    6887,
    293
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    346,
    'LC1766985979322730738',
    'AAA级海南三亚市白糖罂 荔枝',
    '特优级果品，大小均匀，色泽鲜艳，荔枝，晶莹剔透',
    '荔枝',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3d37b908-3f11-40a9-8165-dc9065f401c8.jpg',
    '产自安徽合肥市的优质荔枝荔枝，生长在亚热带地区，有机种植充足，雨水充沛，有利于果实发育。果实心形或圆形，果皮红艳亮丽，果肉晶莹剔透如白玉。果肉厚实多汁，甜度高，带有独特的荔枝香气。富含维生素C、葡萄糖和多种氨基酸，有助于补充能量、美容养颜、增强免疫力。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    35.79,
    25,
    '斤',
    0.5,
    '糯米糍荔枝，单果重18-22g',
    6,
    '安徽合肥市',
    '每100克含：能量66千卡、碳水化合物16.5克、维生素C71毫克、维生素B6 0.1毫克、钾171毫克',
    '冷藏保存，用保鲜袋包装防止水分流失。最佳保存温度2-5°C，5天内食用完毕。',
    4.8,
    1889,
    6910,
    322
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    347,
    'PP1766985979475134770',
    '钻石级湖南衡阳市牛奶 菠萝特惠装',
    '钻石级品质，精心挑选，无暇美果，牛奶菠萝，奶香十足',
    '菠萝',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a6776a4b-f9e4-44b9-820f-a2e39d9bf19a.jpg',
    '河北唐山市菠萝产区的菠萝菠萝，采用温室种植种植技术，确保菠萝品质优良。果肉细腻，甜度高，香气浓郁。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    21.3,
    37,
    '个',
    1.212,
    '香水菠萝，单果重1.3-1.7kg',
    10,
    '河北唐山市',
    '每100克含：能量48千卡、碳水化合物12.7克、维生素C45毫克、锰0.85毫克、蛋白酶92单位',
    '完整菠萝室温下可保存3-5天。',
    4.8,
    1906,
    6933,
    351
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    348,
    'PP1766985979709398461',
    '至尊内蒙古赤峰市香水 菠萝尝鲜装',
    '精选特级品质，果形完美，送礼佳品，菠萝，香甜不涩',
    '菠萝',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9ca3bba2-a214-45cd-b759-bd35921a12e4.jpg',
    '来自河南新乡市的菠萝菠萝，得益于充足的光照，菠萝品质特别优良。果肉饱满，汁液丰富，适合直接食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    21.53,
    38,
    '个',
    1.224,
    '菠萝，单果重1-1.5kg',
    6,
    '河南新乡市',
    '每100克含：能量52千卡、碳水化合物13.5克、维生素C51毫克、锰0.95毫克、蛋白酶86单位',
    '切开的菠萝用保鲜膜包裹，冷藏不超过48小时。',
    5,
    1923,
    6956,
    380
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    349,
    'GP1766985979874322574',
    '贡品级贵州黔西南州夏黑 葡萄中果',
    '顶级品质，出口标准，口感绝佳，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/676cea4d-2a69-46f0-bb3b-06490d8d9233.jpg',
    '山东济宁市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    24.6,
    27,
    '盒',
    0.515,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '山东济宁市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    5,
    1940,
    6979,
    409
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    350,
    'GP1766985980057213616',
    '出口级重庆涪陵区巨峰 葡萄礼盒装',
    '特优级果品，大小均匀，色泽鲜艳，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/56c10def-a493-4545-8ed8-8d25783b55e3.jpg',
    '精选辽宁阜新市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    24.86,
    28,
    '盒',
    0.52,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '辽宁阜新市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    5,
    1957,
    7002,
    438
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    351,
    'GP1766985980235123105',
    '特级福建漳州市红提 葡萄节日装',
    '钻石级品质，精心挑选，无暇美果，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9475bd59-4f60-4e38-8c07-fd0fc7069d01.jpg',
    '产自黑龙江哈尔滨市的优质葡萄葡萄，生长在阳光充足的葡萄园中，现代农艺的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    25.12,
    29,
    '盒',
    0.525,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '黑龙江哈尔滨市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    5,
    1974,
    7025,
    467
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    352,
    'GP1766985980390219853',
    '精品安徽黄山市马奶子 葡萄体验装',
    '精选特级品质，果形完美，送礼佳品，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f49195b3-7ed1-4426-8bf8-21e9abf9ffaa.jpg',
    '广西桂林市葡萄产区的葡萄葡萄，采用科学栽培栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    25.38,
    29,
    '盒',
    0.53,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '广西桂林市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4.5,
    1991,
    7048,
    496
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    353,
    'GP1766985980558235305',
    'AAA级河南洛阳市玫瑰香 葡萄小果',
    '顶级品质，出口标准，口感绝佳，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e647056f-a27a-4575-85c2-41e7982bad78.jpg',
    '来自山西晋城市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    25.64,
    30,
    '盒',
    0.535,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '山西晋城市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    4.5,
    507,
    7071,
    525
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    354,
    'GP1766985980717840770',
    '钻石级辽宁本溪市阳光玫瑰 葡萄家庭装',
    '特优级果品，大小均匀，色泽鲜艳，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/422bcedf-b7e2-4d2d-aa1d-03873f8e7c5b.jpg',
    '江苏扬州市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    25.9,
    31,
    '盒',
    0.54,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '江苏扬州市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4.5,
    524,
    7094,
    554
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    355,
    'GP1766985980877773242',
    '至尊广西防城港市夏黑 葡萄商务装',
    '钻石级品质，精心挑选，无暇美果，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/68e7d110-87f1-4f5e-acf4-9e85c85954b5.jpg',
    '精选广东肇庆市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    26.16,
    31,
    '盒',
    0.545,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '广东肇庆市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    4.6,
    541,
    7117,
    583
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    356,
    'BB1766985981051139278',
    '贡品级江苏无锡市北高丛 蓝莓试用装',
    '精选特级品质，果形完美，送礼佳品，蓝莓，果实饱满',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/79c9c08b-b011-4578-b523-02ae4e9abbf2.jpg',
    '产自墨西哥米却肯州的优质蓝莓蓝莓，生长在酸性土壤中，有机种植适宜，昼夜温差大，有利于花青素积累。果实圆球形，果皮深蓝带白霜，美观诱人。果肉细腻，酸甜可口，皮薄无籽，带有淡淡的清香。富含花青素、维生素C和多种抗氧化物质，花青素含量极高，有助于保护视力、改善记忆力、延缓衰老。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    60.08,
    32,
    '盒',
    0.138,
    '蓝莓，果粒直径14-18mm，单盒125g',
    6,
    '墨西哥米却肯州',
    '每100克含：能量57千卡、碳水化合物14.5克、维生素C9.7毫克、花青素163毫克、锰0.3毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，7天内食用完毕。',
    4.6,
    558,
    7140,
    612
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    357,
    'BB1766985981202724614',
    '出口级菲律宾棉兰老岛南高丛 蓝莓单果',
    '顶级品质，出口标准，口感绝佳，南高丛蓝莓，果粒大',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c96c2405-5012-4127-a86c-5c6512ecc651.jpg',
    '越南隆安省蓝莓产区的蓝莓蓝莓，采用温室种植种植技术，确保蓝莓品质优良。果粒饱满均匀，甜酸适中，营养价值高。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    60.67,
    33,
    '盒',
    0.139,
    '北高丛蓝莓，果粒直径12-16mm，单盒125g',
    7,
    '越南隆安省',
    '每100克含：能量55千卡、碳水化合物14.0克、维生素C10.5毫克、花青素170毫克、锰0.28毫克',
    '蓝莓表面有天然果粉，不要清洗，有助于保鲜。',
    4.8,
    575,
    7163,
    641
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    358,
    'BB1766985981376311402',
    '特级智利圣地亚哥首都大区兔眼 蓝莓分享装',
    '特优级果品，大小均匀，色泽鲜艳，蓝莓，果实饱满',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f82f6195-437c-4d26-91c6-bd876685a05d.jpg',
    '来自浙江台州市的蓝莓蓝莓，得益于独特的气候条件，蓝莓品质特别优良。果粒大而饱满，风味浓郁，抗氧化能力强。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    61.26,
    34,
    '盒',
    0.14,
    '南高丛蓝莓，果粒直径16-20mm，单盒125g',
    8,
    '浙江台州市',
    '每100克含：能量59千卡、碳水化合物15.0克、维生素C8.9毫克、花青素155毫克、锰0.32毫克',
    '冷藏前检查并去除腐烂的蓝莓。',
    4.8,
    592,
    7186,
    670
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    359,
    'BB1766985981557319040',
    '精品澳大利亚西澳大利亚州半高丛 蓝莓礼品装',
    '钻石级品质，精心挑选，无暇美果，南高丛蓝莓，果粒大',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/77e3e0f9-6b30-47a1-9008-24ff9a1bdd1a.jpg',
    '新西兰北地大区有机蓝莓园的蓝莓蓝莓，自然生长，不使用化学农药。果粒饱满，口感纯正，是超级健康水果。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    61.84,
    34,
    '盒',
    0.141,
    '有机蓝莓，果粒直径13-17mm，单盒125g',
    10,
    '新西兰北地大区',
    '每100克含：能量53千卡、碳水化合物13.5克、维生素C11.8毫克、花青素180毫克、锰0.25毫克',
    '单层摆放，保持通风。',
    5,
    609,
    7209,
    699
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    360,
    'BB1766985981701559848',
    'AAA级湖南湘潭市矮丛 蓝莓精品装',
    '精选特级品质，果形完美，送礼佳品，蓝莓，果实饱满',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/77b5aef1-5fde-4165-8927-f51e95259bda.jpg',
    '精选海南儋州市核心产区的蓝莓蓝莓，经过人工逐粒挑选，确保每颗蓝莓都完美无瑕。果粒饱满，甜酸适中，适合直接食用或制作甜品。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    62.43,
    35,
    '盒',
    0.143,
    '蓝莓，果粒直径14-18mm，单盒125g',
    6,
    '海南儋州市',
    '每100克含：能量56千卡、碳水化合物14.2克、维生素C10.1毫克、花青素168毫克、锰0.29毫克',
    '冷冻保存可延长至6个月，适合制作冰沙。',
    5,
    626,
    7232,
    728
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    361,
    'BB1766985981850269410',
    '钻石级内蒙古呼伦贝尔市北高丛 蓝莓组合装',
    '顶级品质，出口标准，口感绝佳，南高丛蓝莓，果粒大',
    '蓝莓',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/28e76430-fd2a-49e5-9fe2-abcc3c94b0e8.jpg',
    '产自菲律宾南他加禄的优质蓝莓蓝莓，生长在酸性土壤中，现代农艺适宜，昼夜温差大，有利于花青素积累。果实圆球形，果皮深蓝带白霜，美观诱人。果肉细腻，酸甜可口，皮薄无籽，带有淡淡的清香。富含花青素、维生素C和多种抗氧化物质，花青素含量极高，有助于保护视力、改善记忆力、延缓衰老。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    63.02,
    36,
    '盒',
    0.144,
    '北高丛蓝莓，果粒直径12-16mm，单盒125g',
    7,
    '菲律宾南他加禄',
    '每100克含：能量57千卡、碳水化合物14.5克、维生素C9.7毫克、花青素163毫克、锰0.3毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，7天内食用完毕。',
    5,
    643,
    7255,
    757
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    362,
    'WM1766985982020888344',
    '至尊贵州贵阳市麒麟瓜 西瓜大果',
    '特优级果品，大小均匀，色泽鲜艳，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/311c7b60-8b23-4f21-a2b7-9925f50c4bfe.jpg',
    '湖南湘潭市西瓜产区的西瓜西瓜，采用科学栽培栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    7.45,
    52,
    '个',
    4.25,
    '无籽瓜，单果重5-7kg',
    12,
    '湖南湘潭市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    5,
    660,
    7278,
    786
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    363,
    'WM1766985982164201694',
    '贡品级重庆万州区京欣 西瓜',
    '钻石级品质，精心挑选，无暇美果，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e434434e-35aa-4efe-9457-5e6c5162db26.jpg',
    '来自陕西汉中市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    7.52,
    53,
    '个',
    4.3,
    '黄瓤瓜，单果重2-3kg',
    16,
    '陕西汉中市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4.5,
    677,
    7301,
    214
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    364,
    'WM1766985982322417773',
    '出口级福建南平市特小凤 西瓜特惠装',
    '精选特级品质，果形完美，送礼佳品，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/779a3497-5b99-40be-afce-69706bb531c1.jpg',
    '内蒙古巴彦淖尔市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    7.59,
    54,
    '个',
    4.35,
    '麒麟瓜，单果重4-6kg',
    10,
    '内蒙古巴彦淖尔市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    4.5,
    694,
    7324,
    243
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    365,
    'WM1766985982479861389',
    '特级安徽安庆市黄瓤瓜 西瓜尝鲜装',
    '顶级品质，出口标准，口感绝佳，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e5126835-8195-4d6f-971d-d95d749a4d77.jpg',
    '精选四川南充市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    6.21,
    55,
    '个',
    4.4,
    '黑美人，单果重3-5kg',
    14,
    '四川南充市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    4.5,
    711,
    7347,
    272
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    366,
    'WM1766985982652421628',
    '精品河南郑州市无籽瓜 西瓜中果',
    '特优级果品，大小均匀，色泽鲜艳，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/395ecc42-8420-43e6-a9b2-21df5a898788.jpg',
    '产自贵州遵义市的优质西瓜西瓜，生长在沙质土壤中，有机种植充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    6.28,
    56,
    '个',
    4.45,
    '无籽瓜，单果重5-7kg',
    12,
    '贵州遵义市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    4.6,
    728,
    7370,
    301
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    367,
    'BN1766985982842631444',
    'AAA级辽宁抚顺市芝麻蕉 香蕉礼盒装',
    '钻石级品质，精心挑选，无暇美果，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/699eec39-a40d-4e99-a9d0-8543085badab.jpg',
    '湖北襄阳市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    8.19,
    40,
    '斤',
    0.135,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '湖北襄阳市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4.6,
    745,
    7393,
    330
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    368,
    'BN1766985982989839714',
    '钻石级广西钦州市进口蕉 香蕉节日装',
    '精选特级品质，果形完美，送礼佳品，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/810a1e6e-bfd6-45e6-8614-272e7cd12732.jpg',
    '重庆江北区有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    8.28,
    41,
    '斤',
    0.136,
    '进口蕉，单把重1.5-2kg',
    5,
    '重庆江北区',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    4.8,
    762,
    7416,
    359
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    369,
    'BN1766985983138198266',
    '至尊江苏连云港市芭蕉 香蕉体验装',
    '顶级品质，出口标准，口感绝佳，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0a56e9a3-61b8-4bca-9499-093a3f03214a.jpg',
    '来自甘肃张掖市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    8.37,
    41,
    '斤',
    0.138,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '甘肃张掖市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4.8,
    779,
    7439,
    388
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    370,
    'BN1766985983298615266',
    '贡品级云南大理州牛奶蕉 香蕉小果',
    '特优级果品，大小均匀，色泽鲜艳，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f335b417-9e3b-4081-a83f-4c6165284be3.jpg',
    '福建厦门市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    8.46,
    42,
    '斤',
    0.139,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '福建厦门市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    5,
    796,
    7462,
    417
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    371,
    'BN1766985983453171873',
    '出口级浙江金华市皇帝蕉 香蕉家庭装',
    '钻石级品质，精心挑选，无暇美果，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1559edaf-20d4-4efc-be60-d26dfb1bfcf7.jpg',
    '产自吉林辽源市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    8.54,
    43,
    '斤',
    0.141,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '吉林辽源市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    5,
    813,
    7485,
    446
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    372,
    'BN1766985983603374317',
    '特级海南儋州市小米蕉 香蕉商务装',
    '精选特级品质，果形完美，送礼佳品，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d3a24067-f203-429c-8ba2-ea71cacbec04.jpg',
    '安徽蚌埠市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    8.63,
    43,
    '斤',
    0.142,
    '进口蕉，单把重1.5-2kg',
    5,
    '安徽蚌埠市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    5,
    830,
    7508,
    475
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    373,
    'GP1766985983771293158',
    '精品湖南株洲市夏黑 葡萄试用装',
    '顶级品质，出口标准，口感绝佳，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f25dfe49-16de-428b-8f9b-3de406105b07.jpg',
    '来自河北邯郸市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    25.38,
    44,
    '盒',
    0.48,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '河北邯郸市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    5,
    847,
    7531,
    504
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    374,
    'GP1766985983955401930',
    'AAA级内蒙古呼和浩特市巨峰 葡萄单果',
    '特优级果品，大小均匀，色泽鲜艳，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5bf3e4e6-7024-4ce8-98c9-6ae37f6c1ce0.jpg',
    '河南濮阳市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    25.64,
    45,
    '盒',
    0.485,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '河南濮阳市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4.5,
    864,
    7554,
    533
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    375,
    'GP1766985984114481416',
    '钻石级贵州安顺市红提 葡萄分享装',
    '钻石级品质，精心挑选，无暇美果，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5cf88eeb-2e62-4a9b-9d91-667dec0c69f5.jpg',
    '精选山东日照市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    25.9,
    46,
    '盒',
    0.49,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '山东日照市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    4.5,
    881,
    7577,
    562
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    376,
    'GP1766985984281632605',
    '至尊重庆重庆市马奶子 葡萄礼品装',
    '精选特级品质，果形完美，送礼佳品，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1c858d94-2505-477f-8f54-65be79905fe4.jpg',
    '产自辽宁大连市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    26.16,
    46,
    '盒',
    0.495,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '辽宁大连市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    4.5,
    898,
    7600,
    591
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    377,
    'GP1766985984456335020',
    '贡品级福建福州市玫瑰香 葡萄精品装',
    '顶级品质，出口标准，口感绝佳，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7888c517-bda7-4883-aec6-dfcec93b032a.jpg',
    '黑龙江鸡西市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    26.42,
    47,
    '盒',
    0.5,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '黑龙江鸡西市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4.6,
    915,
    7623,
    620
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    378,
    'GP1766985984611868729',
    '出口级安徽铜陵市阳光玫瑰 葡萄组合装',
    '特优级果品，大小均匀，色泽鲜艳，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/14369254-013e-42be-b4a0-802599f15513.jpg',
    '来自广西玉林市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    26.68,
    48,
    '盒',
    0.505,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '广西玉林市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    4.6,
    932,
    7646,
    649
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    379,
    'GP1766985984787566914',
    '特级河南三门峡市夏黑 葡萄大果',
    '钻石级品质，精心挑选，无暇美果，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/df23f454-f443-4fca-9f4f-46bbba707961.jpg',
    '山西晋中市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    26.94,
    48,
    '盒',
    0.51,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '山西晋中市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4.8,
    949,
    7669,
    678
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    380,
    'OG1766985984948430099',
    '精品辽宁鞍山市脐橙 橙子',
    '精选特级品质，果形完美，送礼佳品，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7e9b9220-d2b0-4433-be16-39741e01eaf7.jpg',
    '精选江苏淮安市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    13.55,
    70,
    '斤',
    0.185,
    '脐橙，单果重200-250g',
    18,
    '江苏淮安市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    4.8,
    966,
    7692,
    707
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    381,
    'OG1766985985114414920',
    'AAA级广西梧州市蜜橙 橙子特惠装',
    '顶级品质，出口标准，口感绝佳，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/125a6eb8-5c1c-48ef-ad66-87f6002957ba.jpg',
    '产自广东茂名市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.67,
    30,
    '斤',
    0.187,
    '血橙，单果重180-220g',
    21,
    '广东茂名市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    5,
    983,
    7715,
    736
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    382,
    'OG1766985985302312458',
    '钻石级江苏淮安市纽荷尔 橙子尝鲜装',
    '特优级果品，大小均匀，色泽鲜艳，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/320366cb-5014-4353-bc34-55b907636d36.jpg',
    '云南大理州的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    13.8,
    31,
    '斤',
    0.189,
    '冰糖橙，单果重150-200g',
    20,
    '云南大理州',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    5,
    1000,
    7738,
    765
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    383,
    'OG1766985985451136752',
    '至尊云南昆明市夏橙 橙子中果',
    '钻石级品质，精心挑选，无暇美果，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6282034d-ea57-4fec-b01e-df50075013e3.jpg',
    '来自新疆阿克苏地区的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    13.93,
    32,
    '斤',
    0.191,
    '蜜橙，单果重190-240g',
    25,
    '新疆阿克苏地区',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    5,
    1017,
    7761,
    794
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    384,
    'OG1766985985619729215',
    '贡品级浙江台州市冰糖橙 橙子礼盒装',
    '精选特级品质，果形完美，送礼佳品，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4399e1db-2404-426d-885c-415fea2e1e45.jpg',
    '浙江嘉兴市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    14.06,
    33,
    '斤',
    0.193,
    '脐橙，单果重200-250g',
    18,
    '浙江嘉兴市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    5,
    1034,
    7784,
    222
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    385,
    'OG1766985985783851073',
    '出口级海南澄迈县血橙 橙子节日装',
    '顶级品质，出口标准，口感绝佳，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3030f62a-213a-4b48-a087-6ca42a85e090.jpg',
    '精选宁夏固原市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    14.19,
    34,
    '斤',
    0.194,
    '血橙，单果重180-220g',
    21,
    '宁夏固原市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    4.5,
    1051,
    7807,
    251
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    386,
    'OG1766985985959902168',
    '特级湖南长沙市脐橙 橙子体验装',
    '特优级果品，大小均匀，色泽鲜艳，脐橙，鲜甜多汁',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8bc8ea7d-d9ee-4155-b882-b73f7e3077cc.jpg',
    '产自海南三亚市的优质橙子橙子，生长于富含矿物质的丘陵地带，有机种植充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    11.61,
    35,
    '斤',
    0.196,
    '冰糖橙，单果重150-200g',
    20,
    '海南三亚市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    4.5,
    1068,
    7830,
    280
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    387,
    'OG1766985986125151414',
    '精品内蒙古赤峰市蜜橙 橙子小果',
    '钻石级品质，精心挑选，无暇美果，冰糖橙，甜而不腻',
    '橙子',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b2cf2451-fce0-43f0-92cd-51ea52e946b4.jpg',
    '江西九江市的核心产区出产的橙子橙子，采用温室种植种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    11.74,
    36,
    '斤',
    0.198,
    '蜜橙，单果重190-240g',
    25,
    '江西九江市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    4.5,
    1085,
    7853,
    309
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    388,
    'WM1766985986283673097',
    'AAA级贵州黔西南州特小凤 西瓜家庭装',
    '精选特级品质，果形完美，送礼佳品，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8f7856cb-bd81-454f-ad79-2e051d393f1e.jpg',
    '来自湖南邵阳市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    6.35,
    37,
    '个',
    5.55,
    '麒麟瓜，单果重4-6kg',
    10,
    '湖南邵阳市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4.6,
    1102,
    7876,
    338
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    389,
    'WM1766985986465210693',
    '钻石级重庆綦江区黄瓤瓜 西瓜商务装',
    '顶级品质，出口标准，口感绝佳，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/551085bf-7fef-4d2c-ba72-4a601fe234ac.jpg',
    '陕西安康市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    6.42,
    38,
    '个',
    5.6,
    '黑美人，单果重3-5kg',
    14,
    '陕西安康市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    4.6,
    1119,
    7899,
    367
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    390,
    'WM1766985986639153634',
    '至尊福建漳州市无籽瓜 西瓜试用装',
    '特优级果品，大小均匀，色泽鲜艳，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/024cdf8d-3f76-4604-ba56-ae445d6628df.jpg',
    '精选内蒙古鄂尔多斯市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    6.49,
    39,
    '个',
    5.65,
    '无籽瓜，单果重5-7kg',
    12,
    '内蒙古鄂尔多斯市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    4.8,
    1136,
    7922,
    396
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    391,
    'WM1766985986809465290',
    '贡品级安徽淮北市黑美人 西瓜单果',
    '钻石级品质，精心挑选，无暇美果，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d5f02e2b-fa79-4fb9-99b7-179d69c5efba.jpg',
    '产自四川盐源县的优质西瓜西瓜，生长在沙质土壤中，现代农艺充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    6.56,
    40,
    '个',
    5.7,
    '黄瓤瓜，单果重2-3kg',
    16,
    '四川盐源县',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    4.8,
    1153,
    7945,
    425
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    392,
    'WM1766985986980903338',
    '出口级河南漯河市麒麟瓜 西瓜分享装',
    '精选特级品质，果形完美，送礼佳品，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/18a7dfaf-00a5-4673-81b4-9fd5a7cd3708.jpg',
    '贵州贵阳市西瓜产区的西瓜西瓜，采用科学栽培栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    6.62,
    41,
    '个',
    5.75,
    '麒麟瓜，单果重4-6kg',
    10,
    '贵州贵阳市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    5,
    1170,
    7968,
    454
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    393,
    'WM1766985987160658652',
    '特级辽宁沈阳市京欣 西瓜礼品装',
    '顶级品质，出口标准，口感绝佳，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/97155435-70d2-4fcc-8ae4-66f13cd6fdc3.jpg',
    '来自湖北黄冈市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    6.69,
    42,
    '个',
    4.25,
    '黑美人，单果重3-5kg',
    14,
    '湖北黄冈市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    5,
    1187,
    7991,
    483
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    394,
    'WM1766985987326581393',
    '精品广西玉林市特小凤 西瓜精品装',
    '特优级果品，大小均匀，色泽鲜艳，麒麟瓜，皮薄汁多',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fee5284e-8806-4b2d-828b-438497d07abd.jpg',
    '重庆九龙坡区沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    6.76,
    43,
    '个',
    4.3,
    '无籽瓜，单果重5-7kg',
    12,
    '重庆九龙坡区',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    5,
    1204,
    8014,
    512
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    395,
    'AP1766985987490500722',
    '普通江苏盐城市嘎啦 苹果组合装',
    '常规果品，适合家庭，量大优惠，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ebecf9a7-aa49-4ec3-9216-bb1938fb3289.jpg',
    '精选甘肃定西市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.8,
    194,
    '斤',
    0.174,
    '有机苹果，单果重190-230g',
    35,
    '甘肃定西市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4,
    318,
    2036,
    332
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    396,
    'AP1766985987674623335',
    '经济云南昭通市阿克苏 苹果大果',
    '新鲜供应，品质稳定，经济实惠，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a1963f56-8491-4473-9c85-133b6445583d.jpg',
    '产自福建宁德市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.9,
    195,
    '斤',
    0.176,
    '红富士，单果重180-220g',
    25,
    '福建宁德市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3.5,
    335,
    2059,
    361
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    397,
    'AP1766985987834830405',
    '实惠浙江绍兴市国光 苹果',
    '大众果品，适合日常，价格亲民，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/23e02d14-c27b-4665-bdf6-b0f8e19d4810.jpg',
    '吉林吉林市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10,
    196,
    '斤',
    0.178,
    '冰糖心，单果重200-250g',
    30,
    '吉林吉林市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    3.5,
    352,
    2082,
    390
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    398,
    'AP1766985987999851111',
    '大众海南乐东县冰糖心 苹果特惠装',
    '标准等级，新鲜采摘，口感良好，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0e34f4ff-67f7-4c02-96e2-c2f04451b92e.jpg',
    '来自安徽马鞍山市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    10.1,
    197,
    '斤',
    0.18,
    '高原苹果，单果重170-210g',
    28,
    '安徽马鞍山市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    3.5,
    369,
    2105,
    98
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    399,
    'AP1766985988161661385',
    '日常湖南郴州市秦冠 苹果尝鲜装',
    '常规果品，适合家庭，量大优惠，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/035f66ac-d4d2-4582-a352-403e0d187396.jpg',
    '河北张家口市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10.2,
    198,
    '斤',
    0.182,
    '有机苹果，单果重190-230g',
    35,
    '河北张家口市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    3.6,
    386,
    2128,
    127
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    400,
    'AP1766985988305488618',
    '标准内蒙古呼伦贝尔市红富士 苹果中果',
    '新鲜供应，品质稳定，经济实惠，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7c0c3c40-183b-4d4e-a33b-5effc29ed6e6.jpg',
    '精选河南漯河市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    10.3,
    199,
    '斤',
    0.184,
    '红富士，单果重180-220g',
    25,
    '河南漯河市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    3.6,
    403,
    2151,
    156
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    401,
    'AP1766985988445479184',
    '常规贵州贵阳市黄元帅 苹果礼盒装',
    '大众果品，适合日常，价格亲民，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/71c418e2-e923-4fb5-b3b0-e5c8b9a907de.jpg',
    '产自山东烟台市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10.4,
    200,
    '斤',
    0.186,
    '冰糖心，单果重200-250g',
    30,
    '山东烟台市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3.8,
    420,
    2174,
    185
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    402,
    'AP1766985988617514797',
    '普通重庆北碚区嘎啦 苹果节日装',
    '标准等级，新鲜采摘，口感良好，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7c131494-9ee1-4a6a-9efa-dfcf75b27d42.jpg',
    '辽宁鞍山市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    10.49,
    201,
    '斤',
    0.188,
    '高原苹果，单果重170-210g',
    28,
    '辽宁鞍山市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    3.8,
    437,
    2197,
    214
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    403,
    'AP1766985988789835342',
    '经济福建南平市阿克苏 苹果体验装',
    '常规果品，适合家庭，量大优惠，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/35a5500e-9a7c-4f38-9ea0-e3f3fb513b1b.jpg',
    '来自黑龙江双鸭山市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10.59,
    202,
    '斤',
    0.19,
    '有机苹果，单果重190-230g',
    35,
    '黑龙江双鸭山市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4,
    454,
    2220,
    243
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    404,
    'AP1766985988970508394',
    '实惠安徽马鞍山市国光 苹果小果',
    '新鲜供应，品质稳定，经济实惠，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/17dcf4d8-1161-49b4-8f85-12253f5fb2a5.jpg',
    '广西钦州市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    10.69,
    203,
    '斤',
    0.192,
    '红富士，单果重180-220g',
    25,
    '广西钦州市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4,
    471,
    2243,
    272
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    405,
    'BN1766985989255333331',
    '大众河南许昌市芭蕉 香蕉家庭装',
    '大众果品，适合日常，价格亲民，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29875089-6281-4a13-8f22-9d7b880c79aa.jpg',
    '山西忻州市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    7.52,
    143,
    '斤',
    0.146,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '山西忻州市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4,
    488,
    2266,
    301
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    406,
    'BN1766985989444772604',
    '日常辽宁大连市牛奶蕉 香蕉商务装',
    '标准等级，新鲜采摘，口感良好，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6173759e-0bc5-4e65-ae3f-c06105164907.jpg',
    '产自江苏无锡市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    7.59,
    144,
    '斤',
    0.147,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '江苏无锡市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4,
    505,
    2289,
    330
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    407,
    'BN1766985989658644211',
    '标准广西柳州市皇帝蕉 香蕉试用装',
    '常规果品，适合家庭，量大优惠，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ea4aba38-5102-4c53-ab4c-bb3aefb94e20.jpg',
    '广东深圳市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.21,
    144,
    '斤',
    0.148,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '广东深圳市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3.5,
    522,
    2312,
    359
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    408,
    'BN1766985989897110030',
    '常规江苏扬州市小米蕉 香蕉单果',
    '新鲜供应，品质稳定，经济实惠，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f7f247c7-e401-4518-9cea-7832e77609db.jpg',
    '云南文山州有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.28,
    145,
    '斤',
    0.15,
    '进口蕉，单把重1.5-2kg',
    5,
    '云南文山州',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.5,
    539,
    2335,
    388
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    409,
    'BN1766985990113100340',
    '普通云南曲靖市芝麻蕉 香蕉分享装',
    '大众果品，适合日常，价格亲民，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cedeb78d-654a-4deb-86f3-0140df32447c.jpg',
    '来自新疆昌吉州热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.35,
    146,
    '斤',
    0.152,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '新疆昌吉州',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    3.5,
    556,
    2358,
    96
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    410,
    'BN1766985990296120331',
    '经济浙江温州市进口蕉 香蕉礼品装',
    '标准等级，新鲜采摘，口感良好，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/13f98c61-9197-4117-8cb3-c2c4f97974e7.jpg',
    '浙江衢州市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.42,
    146,
    '斤',
    0.153,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '浙江衢州市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    3.6,
    573,
    2381,
    125
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    411,
    'BN1766985990569255918',
    '实惠海南陵水县芭蕉 香蕉精品装',
    '常规果品，适合家庭，量大优惠，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e6ce0fa2-2df4-4179-bea6-a9e27f8c1a7d.jpg',
    '产自宁夏银川市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.49,
    147,
    '斤',
    0.154,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '宁夏银川市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    3.6,
    590,
    2404,
    154
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    412,
    'BN1766985990743944734',
    '大众湖南益阳市牛奶蕉 香蕉组合装',
    '新鲜供应，品质稳定，经济实惠，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9ed3273b-7726-4835-9c1f-f9f6b60181a8.jpg',
    '海南文昌市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.56,
    148,
    '斤',
    0.156,
    '进口蕉，单把重1.5-2kg',
    5,
    '海南文昌市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3.8,
    607,
    2427,
    183
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    413,
    'BN1766985990894149756',
    '日常内蒙古呼和浩特市皇帝蕉 香蕉大果',
    '大众果品，适合日常，价格亲民，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fc2af93c-4a51-4fde-ac3f-7896ea17f17a.jpg',
    '江西抚州市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.62,
    148,
    '斤',
    0.158,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '江西抚州市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.8,
    624,
    2450,
    212
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    414,
    'BN1766985991102905757',
    '标准贵州安顺市小米蕉 香蕉',
    '标准等级，新鲜采摘，口感良好，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1efdfe4d-b98d-4e4a-af73-06d62a9c7f00.jpg',
    '来自湖南常德市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.69,
    149,
    '斤',
    0.159,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '湖南常德市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4,
    641,
    2473,
    241
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    415,
    'GP1766985991285549615',
    '常规重庆南岸区夏黑 葡萄特惠装',
    '常规果品，适合家庭，量大优惠，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4da5fc6b-0a1e-4279-9958-f02dbafb5002.jpg',
    '精选陕西铜川市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    15.58,
    150,
    '盒',
    0.535,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '陕西铜川市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    4,
    658,
    2496,
    270
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    416,
    'GP1766985991454758445',
    '普通福建福州市巨峰 葡萄尝鲜装',
    '新鲜供应，品质稳定，经济实惠，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4944a484-21e6-4aaf-806a-7c43a8a097ae.jpg',
    '产自内蒙古赤峰市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    15.74,
    150,
    '盒',
    0.54,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '内蒙古赤峰市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    4,
    675,
    2519,
    299
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    417,
    'GP1766985991628443449',
    '经济安徽淮南市红提 葡萄中果',
    '大众果品，适合日常，价格亲民，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dfe626cd-7ce4-4fa2-8cbf-9c9915e4cffd.jpg',
    '四川凉山州葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    15.9,
    151,
    '盒',
    0.545,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '四川凉山州',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4,
    692,
    2542,
    328
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    418,
    'GP1766985991799869538',
    '实惠河南濮阳市马奶子 葡萄礼盒装',
    '标准等级，新鲜采摘，口感良好，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/20bf30e3-c885-4e0e-bec1-6344157ef814.jpg',
    '来自贵州黔东南州的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    16.06,
    152,
    '盒',
    0.55,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '贵州黔东南州',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    3.5,
    709,
    2565,
    357
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    419,
    'GP1766985991975639536',
    '大众辽宁辽阳市玫瑰香 葡萄节日装',
    '常规果品，适合家庭，量大优惠，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c6d9aa03-de58-4066-b8b6-91c0b30b0f9a.jpg',
    '湖北十堰市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    16.22,
    153,
    '盒',
    0.555,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '湖北十堰市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    3.5,
    726,
    2588,
    386
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    420,
    'GP1766985992123787125',
    '日常广西桂林市阳光玫瑰 葡萄体验装',
    '新鲜供应，品质稳定，经济实惠，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/63307123-a87e-4aec-9314-f4eeaa109ece.jpg',
    '精选重庆北碚区核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    16.38,
    153,
    '盒',
    0.56,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '重庆北碚区',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3.5,
    743,
    2611,
    94
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    421,
    'OG1766985992267814493',
    '标准江苏南通市血橙 橙子小果',
    '大众果品，适合日常，价格亲民，冰糖橙，甜而不腻',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9eeab017-96f7-4a9a-880f-f7bbe1f151a0.jpg',
    '产自甘肃静宁县的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.26,
    220,
    '斤',
    0.203,
    '血橙，单果重180-220g',
    21,
    '甘肃静宁县',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    3.6,
    760,
    2634,
    123
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    422,
    'OG1766985992443200085',
    '常规云南玉溪市脐橙 橙子家庭装',
    '标准等级，新鲜采摘，口感良好，脐橙，鲜甜多汁',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1cf423cb-8b71-43a4-a79b-97e7e24c67b1.jpg',
    '福建南平市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.35,
    180,
    '斤',
    0.205,
    '冰糖橙，单果重150-200g',
    20,
    '福建南平市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    3.6,
    777,
    2657,
    152
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    423,
    'OG1766985992614668339',
    '普通浙江宁波市蜜橙 橙子商务装',
    '常规果品，适合家庭，量大优惠，冰糖橙，甜而不腻',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8c5f1376-958b-4cbf-a6d8-e385492c85a3.jpg',
    '来自吉林延边州的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.43,
    181,
    '斤',
    0.207,
    '蜜橙，单果重190-240g',
    25,
    '吉林延边州',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    3.8,
    794,
    2680,
    181
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    424,
    'OG1766985992787328432',
    '经济海南万宁市纽荷尔 橙子试用装',
    '新鲜供应，品质稳定，经济实惠，脐橙，鲜甜多汁',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9898526c-0816-4056-83ae-38529e5eb6a5.jpg',
    '安徽铜陵市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.52,
    182,
    '斤',
    0.153,
    '脐橙，单果重200-250g',
    18,
    '安徽铜陵市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    3.8,
    110,
    2703,
    210
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    425,
    'WM1766985992963349005',
    '实惠湖南张家界市黄瓤瓜 西瓜单果',
    '大众果品，适合日常，价格亲民，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4bf56c3a-d47e-420a-9c66-0936488a4cad.jpg',
    '精选河北沧州市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    5.29,
    183,
    '个',
    4.3,
    '黑美人，单果重3-5kg',
    14,
    '河北沧州市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    4,
    127,
    2726,
    239
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    426,
    'WM1766985993121426564',
    '大众内蒙古赤峰市无籽瓜 西瓜分享装',
    '标准等级，新鲜采摘，口感良好，麒麟瓜，皮薄汁多',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9bc248bf-100c-4d94-a9b3-720d12ad6981.jpg',
    '产自河南郑州市的优质西瓜西瓜，生长在沙质土壤中，有机种植充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    5.34,
    184,
    '个',
    4.35,
    '无籽瓜，单果重5-7kg',
    12,
    '河南郑州市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    4,
    144,
    2749,
    268
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    427,
    'WM1766985993270826883',
    '日常贵州黔西南州黑美人 西瓜礼品装',
    '常规果品，适合家庭，量大优惠，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/009abc02-7cb1-4104-8f0d-7278a3fb863a.jpg',
    '山东济南市西瓜产区的西瓜西瓜，采用温室种植栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    5.39,
    185,
    '个',
    4.4,
    '黄瓤瓜，单果重2-3kg',
    16,
    '山东济南市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    4,
    161,
    2772,
    297
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    428,
    'WM1766985993460145509',
    '标准重庆九龙坡区麒麟瓜 西瓜精品装',
    '新鲜供应，品质稳定，经济实惠，麒麟瓜，皮薄汁多',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a1fff92d-d6b4-40c2-a5af-6b52a970367b.jpg',
    '来自辽宁本溪市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    4.41,
    186,
    '个',
    4.45,
    '麒麟瓜，单果重4-6kg',
    10,
    '辽宁本溪市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4,
    178,
    2795,
    326
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    429,
    'WM1766985993613799988',
    '常规福建漳州市京欣 西瓜组合装',
    '大众果品，适合日常，价格亲民，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7ec1ff71-a84a-4196-b531-a937b76bb317.jpg',
    '黑龙江伊春市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    4.46,
    187,
    '个',
    4.5,
    '黑美人，单果重3-5kg',
    14,
    '黑龙江伊春市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    3.5,
    195,
    2818,
    355
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    430,
    'WM1766985993785704068',
    '普通安徽蚌埠市特小凤 西瓜大果',
    '标准等级，新鲜采摘，口感良好，麒麟瓜，皮薄汁多',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2ca54b95-6628-4a7b-9cc4-69878d3277dd.jpg',
    '精选广西北海市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    4.51,
    188,
    '个',
    4.55,
    '无籽瓜，单果重5-7kg',
    12,
    '广西北海市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    3.5,
    212,
    2841,
    384
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    431,
    'WM1766985993962308586',
    '经济河南焦作市黄瓤瓜 西瓜',
    '常规果品，适合家庭，量大优惠，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/efaa9068-513c-4c3c-9fb0-486778a4796e.jpg',
    '产自山西太原市的优质西瓜西瓜，生长在沙质土壤中，现代农艺充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    4.56,
    189,
    '个',
    4.6,
    '黄瓤瓜，单果重2-3kg',
    16,
    '山西太原市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    3.5,
    229,
    2864,
    92
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    432,
    'HD1766985994122411445',
    '实惠辽宁阜新市东湖瓜 哈密瓜特惠装',
    '新鲜供应，品质稳定，经济实惠，哈密瓜，香甜脆爽',
    '哈密瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/73bacaef-8be5-4cfa-970c-4ec723adcb82.jpg',
    '江苏苏州市哈密瓜产区的哈密瓜哈密瓜，采用科学栽培种植技术，确保哈密瓜品质优良。果肉脆甜，汁水丰富，香气浓郁。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    5.55,
    190,
    '个',
    2.325,
    '哈密瓜，单果重2-3kg',
    8,
    '江苏苏州市',
    '每100克含：能量34千卡、碳水化合物8.8克、维生素C20毫克、胡萝卜素190微克、钾220毫克',
    '未切开的哈密瓜室温下可保存1周。',
    3.6,
    246,
    2887,
    121
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    433,
    'HD1766985994305154708',
    '大众广西南宁市伽师瓜 哈密瓜尝鲜装',
    '大众果品，适合日常，价格亲民，东湖瓜，皮薄肉厚',
    '哈密瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/225730d1-661c-465a-b4f2-8433592d237e.jpg',
    '来自广东佛山市的哈密瓜哈密瓜，得益于独特的气候条件，哈密瓜品质特别优良。果肉细腻，甜度高，回味悠长。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    5.6,
    191,
    '个',
    2.35,
    '西州蜜，单果重1.5-2.5kg',
    10,
    '广东佛山市',
    '每100克含：能量38千卡、碳水化合物9.4克、维生素C16毫克、胡萝卜素215微克、钾235毫克',
    '切开的哈密瓜用保鲜膜包裹严密，冷藏保存。',
    3.6,
    263,
    2910,
    150
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    434,
    'HD1766985994478104925',
    '日常江苏常州市黄河蜜 哈密瓜中果',
    '标准等级，新鲜采摘，口感良好，哈密瓜，香甜脆爽',
    '哈密瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/62626aff-2732-45db-ab47-3417f63bf62f.jpg',
    '云南临沧市有机哈密瓜园的哈密瓜哈密瓜，自然生长，不使用化学肥料。果肉饱满，口感纯正，是健康的夏季水果。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    5.66,
    192,
    '个',
    2.375,
    '东湖瓜，单果重2.5-3.5kg',
    9,
    '云南临沧市',
    '每100克含：能量32千卡、碳水化合物8.5克、维生素C22毫克、胡萝卜素180微克、钾215毫克',
    '哈密瓜耐储存，但切开后应尽快食用。',
    3.8,
    280,
    2933,
    179
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    435,
    'LM1766985994642926727',
    '标准云南楚雄州黄柠檬 柠檬礼盒装',
    '常规果品，适合家庭，量大优惠，青柠檬，酸爽开胃',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2df72617-a401-4e63-9839-141bf9e07306.jpg',
    '精选新疆伊犁州核心产区的柠檬柠檬，经过人工挑选，确保每个柠檬都达到优质标准。香气清新，酸味纯正，用途广泛。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    7.66,
    193,
    '斤',
    0.096,
    '黄柠檬，单果重90-130g',
    35,
    '新疆伊犁州',
    '每100克含：能量30千卡、碳水化合物9.5克、维生素C54毫克、柠檬酸5.1克、钾140毫克',
    '放在阴凉干燥处可短期保存，长期保存需冷藏。',
    3.8,
    297,
    2956,
    208
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    436,
    'LM1766985994812584025',
    '常规浙江杭州市柠檬 柠檬节日装',
    '新鲜供应，品质稳定，经济实惠，柠檬，香气浓郁',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/29a231c2-bb78-4513-9615-e4295c1a4dd7.jpg',
    '产自浙江杭州市的优质柠檬柠檬，生长在阳光充足的山地，有机种植适宜，果实自然成熟。果形椭圆饱满，果皮鲜黄亮丽，油胞细密。果肉淡黄多汁，酸度适中，香气浓郁持久。富含维生素C、柠檬酸和类黄酮，有助于美白肌肤、促进新陈代谢、增强免疫力。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    7.74,
    194,
    '斤',
    0.097,
    '柠檬，单果重80-120g',
    25,
    '浙江杭州市',
    '每100克含：能量29千卡、碳水化合物9.3克、维生素C53毫克、柠檬酸5克、钾138毫克',
    '冷藏保存，最佳保存温度4-8°C。也可切片冷冻保存。',
    4,
    314,
    2979,
    237
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    437,
    'LM1766985994993766964',
    '普通海南琼海市尤力克 柠檬体验装',
    '大众果品，适合日常，价格亲民，青柠檬，酸爽开胃',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0c5c5988-24d4-49ad-acda-46583afc6312.jpg',
    '宁夏吴忠市柠檬产区的柠檬柠檬，采用温室种植种植技术，确保柠檬品质优良。果皮富含精油，果肉汁多味酸，是调味和美容的佳品。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    7.82,
    195,
    '斤',
    0.098,
    '香水柠檬，单果重70-100g',
    30,
    '宁夏吴忠市',
    '每100克含：能量27千卡、碳水化合物8.8克、维生素C50毫克、柠檬酸4.8克、钾130毫克',
    '完整柠檬用保鲜膜包裹后冷藏，可保存2-3周。',
    4,
    331,
    3002,
    266
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    438,
    'LM1766985995153852136',
    '经济湖南常德市香水柠檬 柠檬小果',
    '标准等级，新鲜采摘，口感良好，柠檬，香气浓郁',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9261756d-2253-44c1-8963-5acad7896a1a.jpg',
    '来自海南万宁市的柠檬柠檬，得益于独特的地理环境，柠檬香气特别浓郁。果肉细腻，酸度纯正，适合制作饮品和烹饪。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    7.9,
    196,
    '斤',
    0.099,
    '青柠檬，单果重60-90g',
    28,
    '海南万宁市',
    '每100克含：能量31千卡、碳水化合物9.8克、维生素C56毫克、柠檬酸5.2克、钾145毫克',
    '切开的柠檬切口用保鲜膜包裹，冷藏2-3天内用完。',
    4,
    348,
    3025,
    295
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    439,
    'LM1766985995321340826',
    '实惠内蒙古呼伦贝尔市青柠檬 柠檬家庭装',
    '常规果品，适合家庭，量大优惠，青柠檬，酸爽开胃',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/99822696-e61b-4aa9-a410-9e0be3653dc7.jpg',
    '江西吉安市有机柠檬园的柠檬柠檬，自然生长，不使用化学肥料。果皮光滑，果肉饱满，是健康的天然调味品。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    7.98,
    197,
    '斤',
    0.1,
    '黄柠檬，单果重90-130g',
    35,
    '江西吉安市',
    '每100克含：能量25千卡、碳水化合物8.5克、维生素C48毫克、柠檬酸4.5克、钾125毫克',
    '柠檬片可冷冻保存，使用时无需解冻。',
    4,
    365,
    3048,
    324
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    440,
    'LM1766985995485806406',
    '大众贵州贵阳市黄柠檬 柠檬商务装',
    '新鲜供应，品质稳定，经济实惠，柠檬，香气浓郁',
    '柠檬',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b28c448c-214b-4153-a914-8b57997aad5b.jpg',
    '精选湖南益阳市核心产区的柠檬柠檬，经过人工挑选，确保每个柠檬都达到优质标准。香气清新，酸味纯正，用途广泛。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    8.06,
    198,
    '斤',
    0.101,
    '柠檬，单果重80-120g',
    25,
    '湖南益阳市',
    '每100克含：能量30千卡、碳水化合物9.5克、维生素C54毫克、柠檬酸5.1克、钾140毫克',
    '放在阴凉干燥处可短期保存，长期保存需冷藏。',
    3.5,
    382,
    3071,
    353
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    441,
    'PS1766985995668224779',
    '日常重庆沙坪坝区脆柿 柿子试用装',
    '大众果品，适合日常，价格亲民，甜柿，甜而不涩',
    '柿子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/81cc2639-ea64-4509-b480-ab778a6df7c9.jpg',
    '产自陕西西安市的优质柿子柿子，生长在温带地区，现代农艺适宜，昼夜温差大，有利于糖分积累。果实扁圆或圆锥形，果皮橙红亮丽，光滑有光泽。果肉橙黄细腻，汁水丰富，甜度高，口感软糯或脆爽。富含维生素A、维生素C和果胶，有助于保护视力、润肠通便、美容养颜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.17,
    199,
    '斤',
    0.153,
    '脆柿，单果重150-200g',
    7,
    '陕西西安市',
    '每100克含：能量70千卡、碳水化合物18.6克、维生素A81微克、维生素C7.5毫克、锰0.4毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    3.5,
    399,
    3094,
    382
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    442,
    'PS1766985995828112158',
    '标准福建南平市软柿 柿子单果',
    '标准等级，新鲜采摘，口感良好，柿子，软糯香甜',
    '柿子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5268e94b-dfa3-4ead-b6cd-fbc88d448bea.jpg',
    '内蒙古包头市柿子产区的柿子柿子，采用科学栽培种植技术，确保柿子品质优良。果肉饱满，甜度高，口感细腻。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.26,
    200,
    '斤',
    0.154,
    '甜柿，单果重120-170g',
    8,
    '内蒙古包头市',
    '每100克含：能量68千卡、碳水化合物18.0克、维生素A78微克、维生素C8.0毫克、锰0.38毫克',
    '硬柿可在室温下自然变软。',
    3.5,
    416,
    3117,
    90
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    443,
    'PC1766985996015203180',
    '常规安徽芜湖市黄桃 桃子分享装',
    '常规果品，适合家庭，量大优惠，黄桃，果肉金黄',
    '桃子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/713c4dbc-90eb-44e4-99d3-fbe96aaaa16f.jpg',
    '来自四川绵阳市的桃子桃子，得益于独特的气候条件，桃子风味独特。果肉细腻，汁液甘甜，回味悠长。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    11.44,
    141,
    '斤',
    0.187,
    '蟠桃，单果重120-160g',
    7,
    '四川绵阳市',
    '每100克含：能量41千卡、碳水化合物10.0克、维生素C6.2毫克、钾195毫克、铁0.35毫克',
    '成熟桃子用保鲜袋包装冷藏，3-5天内食用完毕。',
    3.6,
    433,
    3140,
    119
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    444,
    'PC1766985996154376490',
    '普通河南新乡市蟠桃 桃子礼品装',
    '新鲜供应，品质稳定，经济实惠，水蜜桃，汁水丰富',
    '桃子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/319bfd31-25b0-43b0-a92c-5e57f6c136e3.jpg',
    '贵州铜仁市有机桃园的桃子桃子，自然生长，人工疏果，不使用农药。果肉饱满，香气浓郁，是真正的自然之味。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    11.55,
    141,
    '斤',
    0.189,
    '水蜜桃，单果重180-220g',
    4,
    '贵州铜仁市',
    '每100克含：能量35千卡、碳水化合物8.8克、维生素C8.0毫克、钾180毫克、铁0.28毫克',
    '不要清洗后保存，表面水分会加速腐烂。',
    3.6,
    450,
    3163,
    148
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    445,
    'PC1766985996361126616',
    '经济辽宁营口市油桃 桃子精品装',
    '大众果品，适合日常，价格亲民，黄桃，果肉金黄',
    '桃子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6e0bbbd5-6b0b-4c4b-8679-390e866cd530.jpg',
    '精选湖北恩施州核心产区的桃子桃子，经过精心挑选，确保每个桃子都成熟适度。口感细腻，甜度高，适合直接食用或制作甜点。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    11.66,
    142,
    '斤',
    0.191,
    '油桃，单果重150-180g',
    5,
    '湖北恩施州',
    '每100克含：能量38千卡、碳水化合物9.2克、维生素C6.8毫克、钾188毫克、铁0.32毫克',
    '冷藏时用纸巾包裹，吸收多余水分。',
    3.8,
    467,
    3186,
    177
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    446,
    'PC1766985996636924051',
    '实惠广西百色市水蜜桃 桃子组合装',
    '标准等级，新鲜采摘，口感良好，水蜜桃，汁水丰富',
    '桃子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9a3caa88-b571-470a-9c4a-442e91e90f56.jpg',
    '产自重庆重庆市的优质桃子桃子，生长在阳光充足、排水良好的果园，有机种植适宜，果实自然成熟。果形圆润饱满，果面覆盖细密绒毛，色泽粉红娇艳。果肉乳白细腻，汁水丰富，甜度高，带有浓郁的桃香。富含维生素C、果胶和铁元素，有助于美容养颜、补血益气。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    11.77,
    143,
    '斤',
    0.193,
    '黄桃，单果重200-250g',
    6,
    '重庆重庆市',
    '每100克含：能量39千卡、碳水化合物9.5克、维生素C6.6毫克、钾190毫克、铁0.3毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。最佳保存温度0-5°C。',
    3.8,
    484,
    3209,
    206
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    447,
    'PR1766985996835231260',
    '大众江苏徐州市水晶梨 梨大果',
    '常规果品，适合家庭，量大优惠，鸭梨，汁多味甜',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3d72bc5d-2913-4564-935a-e14cfd6baa1b.jpg',
    '甘肃天水市梨产区的梨梨，采用温室种植种植技术，确保梨的品质优良。果肉细腻无渣，汁水充沛，甜度适中。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.7,
    205,
    '斤',
    0.27,
    '丰水梨，单果重300-400g',
    25,
    '甘肃天水市',
    '每100克含：能量40千卡、碳水化合物10.2克、膳食纤维2.9克、维生素C5毫克、钾110毫克',
    '梨对乙烯敏感，应单独存放或与乙烯吸收剂一同保存。',
    4,
    501,
    3232,
    235
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    448,
    'PR1766985997091341606',
    '日常云南临沧市贡梨 梨',
    '新鲜供应，品质稳定，经济实惠，香梨，细腻无渣',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4e615597-8d1c-4c78-84e7-b3005087ee0e.jpg',
    '来自福建龙岩市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.79,
    206,
    '斤',
    0.272,
    '香梨，单果重100-120g',
    18,
    '福建龙岩市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    4,
    518,
    3255,
    264
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    449,
    'PR1766985997333150772',
    '标准浙江丽水市丰水梨 梨特惠装',
    '大众果品，适合日常，价格亲民，鸭梨，汁多味甜',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/eaf827be-e6e9-4cac-b29f-986abdb341ae.jpg',
    '吉林松原市有机梨园的梨梨，自然生长，不使用化学农药。果皮光滑，果肉洁白，口感纯正自然。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    8.01,
    207,
    '斤',
    0.275,
    '雪花梨，单果重250-350g',
    21,
    '吉林松原市',
    '每100克含：能量38千卡、碳水化合物9.8克、膳食纤维2.7克、维生素C6毫克、钾105毫克',
    '梨皮薄易损，小心轻放，避免磕碰。',
    4,
    535,
    3278,
    293
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    450,
    'PR1766985997605951297',
    '常规海南文昌市鸭梨 梨尝鲜装',
    '标准等级，新鲜采摘，口感良好，香梨，细腻无渣',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a3bdff3c-7dff-4441-b64b-46d1f4378462.jpg',
    '精选安徽黄山市核心产区的梨梨，经过严格筛选，确保每个梨都达到优质标准。口感清脆，甜度适中，适合各年龄段人群。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    8.1,
    208,
    '斤',
    0.278,
    '鸭梨，单果重200-300g',
    20,
    '安徽黄山市',
    '每100克含：能量41千卡、碳水化合物10.4克、膳食纤维3.0克、维生素C4.5毫克、钾113毫克',
    '用保鲜袋包装冷藏，防止水分流失。',
    4,
    552,
    3301,
    322
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    451,
    'PR1766985997945628621',
    '普通湖南岳阳市雪花梨 梨中果',
    '常规果品，适合家庭，量大优惠，鸭梨，汁多味甜',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/282176f8-a0a6-4fd1-a2be-c3e3e3fe24b0.jpg',
    '产自河北保定市的优质梨梨，生长在昼夜温差大的地区，现代农艺充足，有利于糖分积累。果形端正美观，果皮薄而光滑，色泽黄绿自然。果肉雪白细腻，汁多味甜，石细胞少，口感清脆。富含维生素C、膳食纤维和多种矿物质，有助于润肺止咳、清热化痰。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    8.19,
    209,
    '斤',
    0.28,
    '丰水梨，单果重300-400g',
    25,
    '河北保定市',
    '每100克含：能量42千卡、碳水化合物10.6克、膳食纤维3.1克、维生素C4毫克、钾116毫克',
    '常温或冷藏保存，最佳保存温度0-5°C。避免与苹果等释放乙烯的水果混放。',
    3.5,
    569,
    3324,
    351
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    452,
    'PR1766985998279120871',
    '经济内蒙古呼和浩特市库尔勒香梨 梨礼盒装',
    '新鲜供应，品质稳定，经济实惠，香梨，细腻无渣',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0396e083-42f2-4a30-aa61-10d0a75af4ec.jpg',
    '河南开封市梨产区的梨梨，采用科学栽培种植技术，确保梨的品质优良。果肉细腻无渣，汁水充沛，甜度适中。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    8.28,
    210,
    '斤',
    0.282,
    '香梨，单果重100-120g',
    18,
    '河南开封市',
    '每100克含：能量40千卡、碳水化合物10.2克、膳食纤维2.9克、维生素C5毫克、钾110毫克',
    '梨对乙烯敏感，应单独存放或与乙烯吸收剂一同保存。',
    3.5,
    586,
    3347,
    380
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    453,
    'PR1766985998555919176',
    '实惠贵州安顺市水晶梨 梨节日装',
    '大众果品，适合日常，价格亲民，鸭梨，汁多味甜',
    '梨',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a04ae47f-5cb0-440a-be23-b057e3e17086.jpg',
    '来自山东潍坊市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    8.37,
    211,
    '斤',
    0.285,
    '雪花梨，单果重250-350g',
    21,
    '山东潍坊市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    3.5,
    603,
    3370,
    88
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    454,
    'CC1766985998897701555',
    '大众智利圣地亚哥首都大区红椰 椰子体验装',
    '标准等级，新鲜采摘，口感良好，椰子，椰香浓郁',
    '椰子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c9e73ab7-448a-4f21-86d1-b0816d4e9b36.jpg',
    '智利马乌莱大区有机椰子园的椰子椰子，自然生长，不使用农药。椰汁纯净，椰肉饱满，是天然的饮品。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    12.26,
    212,
    '个',
    1.725,
    '银椰，单果重1.2-1.6kg',
    13,
    '智利马乌莱大区',
    '每100克含：能量345千卡、脂肪31.5克、碳水化合物14.0克、膳食纤维8.0克、锰1.3毫克',
    '椰子肉挖出后需用保鲜膜包裹冷藏。',
    3.6,
    620,
    3393,
    117
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    455,
    'CC1766985999228708157',
    '日常澳大利亚西澳大利亚州糯米椰 椰子小果',
    '常规果品，适合家庭，量大优惠，金椰，营养丰富',
    '椰子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/05f19529-35aa-4e3f-baab-95df89453606.jpg',
    '精选黑龙江七台河市核心产区的椰子椰子，经过专业挑选，确保每个椰子都新鲜饱满。椰汁清甜，椰肉香脆，适合直接饮用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    12.38,
    213,
    '个',
    1.275,
    '糯米椰，单果重1-1.4kg',
    16,
    '黑龙江七台河市',
    '每100克含：能量352千卡、脂肪32.5克、碳水化合物14.8克、膳食纤维8.8克、锰1.45毫克',
    '椰子不宜冷冻，会影响口感。',
    3.6,
    637,
    3416,
    146
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    456,
    'CC1766985999505754614',
    '标准泰国尖竹汶府香水椰 椰子家庭装',
    '新鲜供应，品质稳定，经济实惠，椰子，椰香浓郁',
    '椰子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e48a58a5-acab-494a-8993-a47a959c2620.jpg',
    '产自泰国尖竹汶府的优质椰子椰子，生长在热带海滨地区，有机种植充足，海风轻拂，有利于椰子生长。果实圆形或椭圆形，果壳坚硬，果肉雪白厚实。椰汁清甜爽口，带有独特的椰香，椰肉细腻香脆。富含电解质、月桂酸和多种矿物质，有助于补充水分、增强免疫力、美容养颜。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    12.51,
    214,
    '个',
    1.29,
    '香水椰，单果重1.3-1.8kg',
    12,
    '泰国尖竹汶府',
    '每100克含：能量354千卡、脂肪33克、碳水化合物15克、膳食纤维9克、锰1.5毫克',
    '完整椰子常温保存，开口后需冷藏并在24小时内饮用完毕。',
    3.8,
    654,
    3439,
    175
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    457,
    'CC1766985999913347403',
    '常规河南安阳市金椰 椰子商务装',
    '大众果品，适合日常，价格亲民，金椰，营养丰富',
    '椰子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bf39c8f6-19d3-4b59-bd10-345ee676f08f.jpg',
    '山西阳泉市进口的椰子椰子，经过严格的品质检测。椰汁清甜，椰肉饱满，营养价值高。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    12.64,
    215,
    '个',
    1.305,
    '金椰，单果重1.5-2kg',
    14,
    '山西阳泉市',
    '每100克含：能量350千卡、脂肪32克、碳水化合物14.5克、膳食纤维8.5克、锰1.4毫克',
    '未开封的椰子可保存2-3周。',
    3.8,
    671,
    3462,
    204
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    458,
    'DR1766986000189761435',
    '普通美国加利福尼亚州金枕 榴莲试用装',
    '标准等级，新鲜采摘，口感良好，榴莲，浓郁香甜',
    '榴莲',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/43fc409d-593d-4fa2-ba97-5273e3b4778b.jpg',
    '来自美国加利福尼亚州的榴莲榴莲，得益于热带气候的滋养，榴莲品质卓越。果肉细腻，甜而不腻，回味悠长。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    55.34,
    216,
    '个',
    1.76,
    '干尧，单果重2-3kg',
    4,
    '美国加利福尼亚州',
    '每100克含：能量145千卡、蛋白质1.3克、脂肪5.5克、碳水化合物26克、维生素C18毫克',
    '榴莲肉用保鲜膜包裹严实，防止气味扩散。',
    4,
    688,
    3485,
    233
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    459,
    'DR1766986000426374590',
    '经济新西兰坎特伯雷甲仑 榴莲单果',
    '常规果品，适合家庭，量大优惠，干尧榴莲，香味独特',
    '榴莲',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c42aaa56-b983-4492-bcf8-b706315cac00.jpg',
    '广东中山市有机榴莲园的榴莲榴莲，自然成熟掉落，不使用催熟剂。果肉金黄，口感绵密，是榴莲爱好者的首选。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    55.9,
    217,
    '个',
    1.78,
    '托曼尼，单果重1.2-1.8kg',
    5,
    '广东中山市',
    '每100克含：能量155千卡、蛋白质1.6克、脂肪5.8克、碳水化合物29克、维生素C25毫克',
    '冷冻保存可延长至1-2个月，解冻后尽快食用。',
    4,
    705,
    3508,
    262
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    460,
    'CH1766986000598554501',
    '实惠江苏苏州市布鲁克斯 樱桃分享装',
    '新鲜供应，品质稳定，经济实惠，樱桃，脆甜可口',
    '樱桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/00a34ab1-0525-4e0d-a276-ec4c2ec6e42c.jpg',
    '精选云南玉溪市核心产区的樱桃樱桃，经过人工逐粒挑选，确保每个樱桃都完美无瑕。口感脆甜，品质卓越，适合送礼。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    33.23,
    153,
    '盒',
    0.225,
    '樱桃，单果重8-10g，单盒250g',
    4,
    '云南玉溪市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C7.5毫克、铁0.42毫克、花青素82毫克',
    '樱桃不耐储存，购买后应尽快食用。',
    4,
    722,
    3531,
    291
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    461,
    'CH1766986000777657977',
    '大众云南普洱市拉宾斯 樱桃礼品装',
    '大众果品，适合日常，价格亲民，红灯樱桃，色泽鲜艳',
    '樱桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2358f96c-df4b-43e2-9700-6b4255050c23.jpg',
    '产自新疆喀什地区的优质樱桃樱桃，生长在阳光充足、通风良好的果园，现代农艺适宜，昼夜温差大，有利于糖分积累。果实心脏形，果皮深红亮丽，果柄翠绿新鲜。果肉厚实脆嫩，汁多味甜，酸甜比例完美。富含铁元素、维生素C和花青素，有助于补血益气、美容养颜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    33.56,
    153,
    '盒',
    0.228,
    '美早樱桃，单果重10-12g，单盒250g',
    5,
    '新疆喀什地区',
    '每100克含：能量63千卡、碳水化合物16克、维生素C7毫克、铁0.4毫克、花青素80毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    4,
    739,
    3554,
    320
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    462,
    'CH1766986000928521175',
    '日常浙江衢州市萨米脱 樱桃精品装',
    '标准等级，新鲜采摘，口感良好，樱桃，脆甜可口',
    '樱桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fb70c752-0362-4627-b5d6-bb78fb197843.jpg',
    '浙江温州市樱桃产区的樱桃樱桃，采用科学栽培栽培技术，确保樱桃品质优良。果粒饱满均匀，口感脆甜，是高档水果的代表。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    33.89,
    154,
    '盒',
    0.23,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '浙江温州市',
    '每100克含：能量60千卡、碳水化合物15克、维生素C8毫克、铁0.35毫克、花青素85毫克',
    '樱桃娇嫩，应轻拿轻放，避免挤压。',
    3.5,
    756,
    3577,
    349
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    463,
    'CH1766986001083982608',
    '标准海南海口市红灯 樱桃组合装',
    '常规果品，适合家庭，量大优惠，红灯樱桃，色泽鲜艳',
    '樱桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e34f7209-ff42-438a-b230-8248243a9ab2.jpg',
    '来自宁夏中卫市的樱桃樱桃，得益于独特的气候条件，樱桃风味特别。果肉紧实，汁液丰富，甜度高。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    34.22,
    126,
    '盒',
    0.232,
    '萨米脱樱桃，单果重9-11g，单盒250g',
    7,
    '宁夏中卫市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C6毫克、铁0.45毫克、花青素75毫克',
    '冷藏前不要清洗，表面水分会加速腐烂。',
    3.5,
    773,
    3600,
    378
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    464,
    'OG1766986001264155700',
    '常规湖南邵阳市脐橙 橙子大果',
    '新鲜供应，品质稳定，经济实惠，脐橙，鲜甜多汁',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5fd122e5-6cb5-4582-be07-bed81c257445.jpg',
    '海南乐东县有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.35,
    181,
    '斤',
    0.169,
    '脐橙，单果重200-250g',
    18,
    '海南乐东县',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    3.5,
    790,
    3623,
    86
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    465,
    'DF1766986001427755176',
    '普通越南朔庄省燕窝果 火龙果',
    '大众果品，适合日常，价格亲民，白心火龙果，清爽解渴',
    '火龙果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5fdb5db8-20dd-436f-a508-38dd5fa267a2.jpg',
    '精选江西萍乡市核心产区的火龙果火龙果，经过精心挑选，确保每个火龙果都成熟适度。果肉饱满，甜度适中，营养价值高。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    24.27,
    182,
    '个',
    0.475,
    '白心火龙果，单果重400-500g',
    10,
    '江西萍乡市',
    '每100克含：能量61千卡、碳水化合物13.2克、膳食纤维1.7克、维生素C3.5毫克、镁30毫克',
    '避免与气味强烈的水果一同存放。',
    3.6,
    106,
    3646,
    115
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    466,
    'DF1766986001591789652',
    '经济美国华盛顿州黄皮 火龙果特惠装',
    '标准等级，新鲜采摘，口感良好，火龙果，清甜可口',
    '火龙果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b490d0f8-a0fb-4e1b-a487-749a21a86545.jpg',
    '产自湖南长沙市的优质火龙果火龙果，生长在热带沙漠气候中，有机种植充足，昼夜温差大，有利于糖分积累。果实椭圆形，果皮鲜红亮丽，鳞片翠绿新鲜。果肉紫红或白色，布满了黑色的小籽，口感清甜爽脆，带有淡淡的花香。富含植物性白蛋白、花青素和膳食纤维，有助于排毒养颜、抗氧化。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    24.5,
    183,
    '个',
    0.48,
    '黄皮火龙果，单果重300-400g',
    9,
    '湖南长沙市',
    '每100克含：能量60千卡、碳水化合物13克、膳食纤维1.6克、维生素C3毫克、镁29毫克',
    '冷藏保存，最佳保存温度5-7°C。切开后需用保鲜膜包裹，2天内食用完毕。',
    3.6,
    123,
    3669,
    144
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    467,
    'AV1766986001752522207',
    '实惠重庆渝中区富尔特 牛油果尝鲜装',
    '常规果品，适合家庭，量大优惠，进口牛油果，健康脂肪',
    '牛油果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b7acfe5c-3d5a-4d00-821f-51bb826286a3.jpg',
    '澳大利亚昆士兰州进口的牛油果牛油果，经过严格的成熟度检测。果肉细腻柔滑，油脂含量适中，营养价值高。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    20.41,
    184,
    '斤',
    0.194,
    '格温牛油果，单果重170-210g',
    10,
    '澳大利亚昆士兰州',
    '每100克含：能量155千卡、脂肪14克、膳食纤维6.5克、维生素C12毫克、钾470毫克',
    '未成熟的牛油果可放在纸袋中与苹果一同催熟。',
    3.8,
    140,
    3692,
    173
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    468,
    'AV1766986001939329666',
    '大众福建漳州市培根 牛油果中果',
    '新鲜供应，品质稳定，经济实惠，牛油果，营养丰富',
    '牛油果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bdd0598f-6cb7-4623-b3fd-19457c073fab.jpg',
    '来自墨西哥韦拉克鲁斯州的牛油果牛油果，得益于独特的气候条件，牛油果品质特别优良。果肉饱满，口感细腻，风味独特。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    20.6,
    185,
    '斤',
    0.196,
    '牛油果，单果重180-220g',
    6,
    '墨西哥韦拉克鲁斯州',
    '每100克含：能量165千卡、脂肪16克、膳食纤维7.5克、维生素C8毫克、钾500毫克',
    '成熟牛油果冷藏可保存3-5天。',
    3.8,
    157,
    3715,
    202
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    469,
    'AV1766986002094537366',
    '日常安徽阜阳市格温 牛油果礼盒装',
    '大众果品，适合日常，价格亲民，进口牛油果，健康脂肪',
    '牛油果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2961a0c1-f70e-4f21-9dcb-051dc5a748ad.jpg',
    '越南隆安省有机牛油果园的牛油果牛油果，自然成熟，不使用催熟剂。果肉细腻，油脂丰富，是健康的脂肪来源。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    20.79,
    186,
    '斤',
    0.198,
    '哈斯牛油果，单果重200-250g',
    7,
    '越南隆安省',
    '每100克含：能量150千卡、脂肪13.5克、膳食纤维6.0克、维生素C15毫克、钾460毫克',
    '切开的牛油果涂上柠檬汁防止氧化，用保鲜膜包裹冷藏。',
    4,
    174,
    3738,
    231
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    470,
    'KW1766986002259266701',
    '标准智利科金博大区金果 猕猴桃节日装',
    '标准等级，新鲜采摘，口感良好，奇异果，酸甜适中',
    '猕猴桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0a510cbc-26ca-480e-970a-430b29fdc436.jpg',
    '精选智利科金博大区核心产区的猕猴桃猕猴桃，经过严格筛选，确保每个猕猴桃都成熟适度。果肉饱满，甜酸适中，适合各年龄段人群。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    13.41,
    187,
    '斤',
    0.1,
    '红心奇异果，单果重60-80g',
    13,
    '智利科金博大区',
    '每100克含：能量60千卡、碳水化合物14.5克、维生素C93毫克、维生素K39微克、叶酸24微克',
    '切开的奇异果用保鲜膜包裹冷藏，当天食用完毕。',
    4,
    191,
    3761,
    260
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    471,
    'KW1766986002435158260',
    '常规澳大利亚新南威尔士州翠香 猕猴桃体验装',
    '常规果品，适合家庭，量大优惠，绿果，清爽解腻',
    '猕猴桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d76e607b-d132-46b3-b615-ae8481782f45.jpg',
    '产自湖北武汉市的优质猕猴桃猕猴桃，生长在温带地区，现代农艺适宜，雨水充沛，有利于果实发育。果实椭圆形，果皮黄褐或绿褐，覆盖细密绒毛。果肉翠绿或金黄，肉质细腻，酸甜适口，带有独特的果香。富含维生素C、膳食纤维和多种抗氧化物质，维生素C含量是橙子的2-3倍，有助于增强免疫力、促进消化。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    13.56,
    188,
    '斤',
    0.101,
    '徐香奇异果，单果重75-95g',
    16,
    '湖北武汉市',
    '每100克含：能量61千卡、碳水化合物14.7克、维生素C92毫克、维生素K40微克、叶酸25微克',
    '冷藏保存，最佳保存温度0-2°C。与苹果、香蕉分开存放，避免加速成熟。',
    4,
    208,
    3784,
    289
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    472,
    'KW1766986002608469708',
    '普通广西北海市海沃德 猕猴桃小果',
    '新鲜供应，品质稳定，经济实惠，奇异果，酸甜适中',
    '猕猴桃',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/71bb3c81-17f8-40e8-a90a-5bc7e29fc5ed.jpg',
    '泰国尖竹汶府猕猴桃产区的猕猴桃猕猴桃，采用科学栽培种植技术，确保猕猴桃品质优良。果肉细腻，甜酸适中，营养价值高。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    13.71,
    189,
    '斤',
    0.102,
    '金果，单果重80-100g',
    12,
    '泰国尖竹汶府',
    '每100克含：能量59千卡、碳水化合物14.2克、维生素C95毫克、维生素K38微克、叶酸23微克',
    '未成熟奇异果室温下催熟，成熟后冷藏。',
    4,
    225,
    3807,
    318
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    473,
    'PG1766986002774712108',
    '经济江苏南京市突尼斯 石榴家庭装',
    '大众果品，适合日常，价格亲民，突尼斯石榴，甜度高',
    '石榴',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9ad2f9d0-3139-4805-bb4a-2ba2751d58c6.jpg',
    '来自甘肃金昌市的石榴石榴，得益于独特的地理环境，石榴品质特别优良。籽粒大而饱满，汁液丰富，甜而不涩。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    17.58,
    190,
    '个',
    0.36,
    '硬籽石榴，单果重300-400g',
    21,
    '甘肃金昌市',
    '每100克含：能量86千卡、碳水化合物19.5克、维生素C8毫克、维生素K18微克、钾245毫克',
    '石榴籽剥出后应尽快食用，或冷藏不超过2天。',
    3.5,
    242,
    3830,
    347
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    474,
    'PG1766986002935860484',
    '实惠云南文山州泰山红 石榴商务装',
    '标准等级，新鲜采摘，口感良好，石榴，籽粒饱满',
    '石榴',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ccebf945-a2d0-45b0-bfef-a54a44842c14.jpg',
    '福建泉州市有机石榴园的石榴石榴，自然生长，不使用化学农药。籽粒饱满，口感纯正，是健康的天然饮品原料。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    17.77,
    191,
    '个',
    0.364,
    '突尼斯石榴，单果重400-500g',
    20,
    '福建泉州市',
    '每100克含：能量78千卡、碳水化合物17.5克、维生素C14毫克、维生素K12微克、钾220毫克',
    '石榴皮厚实，有较好的保护作用。',
    3.5,
    259,
    3853,
    376
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    475,
    'PG1766986003087846549',
    '大众浙江湖州市蒙阳红 石榴试用装',
    '常规果品，适合家庭，量大优惠，突尼斯石榴，甜度高',
    '石榴',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/40447d3c-6f0d-4d74-8440-c4745eb2fdd3.jpg',
    '精选吉林通化市核心产区的石榴石榴，经过严格筛选，确保每个石榴都饱满多汁。籽粒晶莹，甜度高，适合榨汁和直接食用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    17.95,
    192,
    '个',
    0.368,
    '泰山红石榴，单果重320-420g',
    25,
    '吉林通化市',
    '每100克含：能量82千卡、碳水化合物18.3克、维生素C11毫克、维生素K15微克、钾230毫克',
    '避免潮湿环境，保持干燥通风。',
    3.5,
    276,
    3876,
    84
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    476,
    'MG1766986003256742728',
    '日常海南三亚市台农 芒果单果',
    '新鲜供应，品质稳定，经济实惠，芒果，果香浓郁',
    '芒果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2850f37f-5e29-4db9-90e7-19f4cb63249e.jpg',
    '产自安徽合肥市的优质芒果芒果，生长在热带亚热带地区，有机种植充足，雨水充沛，有利于果实发育。果形优美饱满，果皮金黄带红晕，光滑亮丽。果肉橙黄细腻，纤维少，香甜浓郁，口感如奶油般顺滑。富含维生素A、维生素C和胡萝卜素，有助于保护视力、增强免疫力、美容养颜。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    17.18,
    135,
    '斤',
    0.318,
    '芒果，单果重300-400g',
    8,
    '安徽合肥市',
    '每100克含：能量60千卡、碳水化合物15克、维生素A54微克、维生素C36毫克、叶酸43微克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    3.6,
    293,
    3899,
    113
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    477,
    'MG1766986003413278120',
    '标准湖南衡阳市象牙 芒果分享装',
    '大众果品，适合日常，价格亲民，贵妃芒果，色泽金黄',
    '芒果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1e658ba1-f52e-4a4f-94ce-3c58ddc1ec1b.jpg',
    '河北唐山市芒果产区的芒果芒果，采用温室种植栽培管理，确保芒果品质上乘。果肉细腻香甜，汁水丰富，是热带水果的代表。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    17.36,
    136,
    '斤',
    0.321,
    '台农芒果，单果重200-300g',
    10,
    '河北唐山市',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素A50微克、维生素C38毫克、叶酸40微克',
    '未成熟芒果可放在纸袋中催熟。',
    3.6,
    310,
    3922,
    142
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    478,
    'MG1766986003567437807',
    '常规内蒙古呼伦贝尔市桂七 芒果礼品装',
    '标准等级，新鲜采摘，口感良好，芒果，果香浓郁',
    '芒果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/eacde344-39ee-4e24-9e2f-16ae8785feaa.jpg',
    '来自河南新乡市的芒果芒果，得益于充足的日照，芒果品质特别优良。果肉饱满，甜度高，香气浓郁持久。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    17.54,
    136,
    '斤',
    0.324,
    '贵妃芒果，单果重250-350g',
    9,
    '河南新乡市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素A58微克、维生素C34毫克、叶酸46微克',
    '成熟芒果冷藏可保存5-7天。',
    3.8,
    327,
    3945,
    171
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    479,
    'MG1766986003740555843',
    '普通贵州贵阳市贵妃 芒果精品装',
    '常规果品，适合家庭，量大优惠，贵妃芒果，色泽金黄',
    '芒果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/03625ef4-9e49-4b7c-bd9d-4b012509ae60.jpg',
    '山东济宁市有机芒果园的芒果芒果，自然成熟，不使用催熟剂。果肉细腻，甜而不腻，是纯正的自然风味。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    17.72,
    137,
    '斤',
    0.327,
    '凯特芒果，单果重500-700g',
    12,
    '山东济宁市',
    '每100克含：能量56千卡、碳水化合物14.0克、维生素A48微克、维生素C40毫克、叶酸38微克',
    '芒果对低温敏感，不宜长时间冷藏。',
    3.8,
    344,
    3968,
    200
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    480,
    'AP1766986003894730237',
    '经济重庆涪陵区阿克苏 苹果组合装',
    '新鲜供应，品质稳定，经济实惠，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fb9ac335-5cf3-40b8-94ed-5e920480508f.jpg',
    '精选辽宁阜新市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.9,
    197,
    '斤',
    0.22,
    '红富士，单果重180-220g',
    25,
    '辽宁阜新市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4,
    361,
    3991,
    229
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    481,
    'AP1766986004087545411',
    '实惠福建南平市国光 苹果大果',
    '大众果品，适合日常，价格亲民，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/50197bcf-4d46-4c5b-bf67-bf934ea5c655.jpg',
    '产自黑龙江哈尔滨市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10,
    198,
    '斤',
    0.222,
    '冰糖心，单果重200-250g',
    30,
    '黑龙江哈尔滨市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4,
    378,
    4014,
    258
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    482,
    'AP1766986004278953184',
    '大众安徽黄山市冰糖心 苹果',
    '标准等级，新鲜采摘，口感良好，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0f578391-7ceb-43b7-9b7d-8def123843ea.jpg',
    '广西桂林市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    10.1,
    199,
    '斤',
    0.224,
    '高原苹果，单果重170-210g',
    28,
    '广西桂林市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    4,
    395,
    4037,
    287
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    483,
    'AP1766986004431469546',
    '日常河南洛阳市秦冠 苹果特惠装',
    '常规果品，适合家庭，量大优惠，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e957cade-6979-4385-b34b-83726289c4ec.jpg',
    '来自山西晋城市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    10.2,
    200,
    '斤',
    0.226,
    '有机苹果，单果重190-230g',
    35,
    '山西晋城市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4,
    412,
    4060,
    316
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    484,
    'SB1766986004597461492',
    '标准辽宁本溪市法兰地 草莓尝鲜装',
    '新鲜供应，品质稳定，经济实惠，奶油草莓，香甜浓郁',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f0cb9907-1042-412f-8bdb-26e11b821635.jpg',
    '江苏扬州市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    23.82,
    141,
    '盒',
    0.285,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '江苏扬州市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    3.5,
    429,
    4083,
    345
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    485,
    'SB1766986004772132009',
    '常规广西防城港市甜查理 草莓中果',
    '大众果品，适合日常，价格亲民，红颜草莓，色泽鲜艳',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/61f1f9ed-70d1-4904-b61a-7e60d1b6149f.jpg',
    '精选广东肇庆市核心产区的草莓草莓，经过人工逐颗挑选，确保每个草莓都完美无瑕。口感鲜美，甜度适中，适合直接食用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    24.04,
    141,
    '盒',
    0.288,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '广东肇庆市',
    '每100克含：能量31千卡、碳水化合物7.5克、维生素C60毫克、叶酸23微克、钾150毫克',
    '清洗后的草莓需立即食用，不能保存。',
    3.5,
    446,
    4106,
    374
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    486,
    'SB1766986004957572562',
    '普通江苏无锡市红颜 草莓礼盒装',
    '标准等级，新鲜采摘，口感良好，奶油草莓，香甜浓郁',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/53d7595a-dfe1-4b70-9833-b1ec380c6c68.jpg',
    '产自云南昭通市的优质草莓草莓，生长在温室或大棚中，有机种植可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    24.27,
    142,
    '盒',
    0.212,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '云南昭通市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    3.5,
    463,
    4129,
    82
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    487,
    'SB1766986005103263535',
    '经济云南红河州章姬 草莓节日装',
    '常规果品，适合家庭，量大优惠，红颜草莓，色泽鲜艳',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1da29cb5-759f-4254-9f3d-0d9dbfefaa2f.jpg',
    '新疆吐鲁番市草莓基地的草莓草莓，采用温室种植无土栽培技术，确保草莓品质优良。果形端正，甜度高，口感鲜美。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    24.5,
    143,
    '盒',
    0.215,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '新疆吐鲁番市',
    '每100克含：能量30千卡、碳水化合物7.3克、维生素C62毫克、叶酸22微克、钾148毫克',
    '草莓极易腐烂，购买后应尽快食用。',
    3.6,
    480,
    4152,
    111
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    488,
    'SB1766986005248502246',
    '实惠浙江嘉兴市奶油 草莓体验装',
    '新鲜供应，品质稳定，经济实惠，奶油草莓，香甜浓郁',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/64742e18-758f-4b44-b2c3-fd24a5f7d2a0.jpg',
    '来自浙江台州市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    24.73,
    144,
    '盒',
    0.218,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '浙江台州市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    3.6,
    497,
    4175,
    140
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    489,
    'SB1766986005395631906',
    '大众海南东方市白雪公主 草莓小果',
    '大众果品，适合日常，价格亲民，红颜草莓，色泽鲜艳',
    '草莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/90a84806-ccd4-4ca0-b6ab-b9a811c9015a.jpg',
    '宁夏石嘴山市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    24.96,
    144,
    '盒',
    0.22,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '宁夏石嘴山市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    3.8,
    514,
    4198,
    169
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    490,
    'LC1766986005545967523',
    '日常湖南湘潭市白糖罂 荔枝家庭装',
    '标准等级，新鲜采摘，口感良好，荔枝，晶莹剔透',
    '荔枝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b8536aba-0d27-45f0-b242-71bb2bbe6cec.jpg',
    '精选海南儋州市核心产区的荔枝荔枝，经过严格筛选，确保每颗荔枝都新鲜饱满。果肉晶莹，甜度高，品质上乘。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    31.79,
    145,
    '斤',
    0.445,
    '糯米糍荔枝，单果重18-22g',
    6,
    '海南儋州市',
    '每100克含：能量65千卡、碳水化合物16.2克、维生素C70毫克、维生素B6 0.11毫克、钾168毫克',
    '冷冻保存可延长至1个月，解冻后口感稍差。',
    3.8,
    531,
    4221,
    198
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    491,
    'LC1766986005703423159',
    '标准内蒙古呼和浩特市黑叶 荔枝商务装',
    '常规果品，适合家庭，量大优惠，桂味荔枝，桂花香气',
    '荔枝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4388fb61-c373-410b-8b5c-c210737fc249.jpg',
    '产自江西赣州市的优质荔枝荔枝，生长在亚热带地区，现代农艺充足，雨水充沛，有利于果实发育。果实心形或圆形，果皮红艳亮丽，果肉晶莹剔透如白玉。果肉厚实多汁，甜度高，带有独特的荔枝香气。富含维生素C、葡萄糖和多种氨基酸，有助于补充能量、美容养颜、增强免疫力。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    26.01,
    146,
    '斤',
    0.45,
    '黑叶荔枝，单果重16-19g',
    7,
    '江西赣州市',
    '每100克含：能量66千卡、碳水化合物16.5克、维生素C71毫克、维生素B6 0.1毫克、钾171毫克',
    '冷藏保存，用保鲜袋包装防止水分流失。最佳保存温度2-5°C，5天内食用完毕。',
    4,
    548,
    4244,
    227
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    492,
    'LC1766986005873529593',
    '常规贵州安顺市糯米糍 荔枝试用装',
    '新鲜供应，品质稳定，经济实惠，荔枝，晶莹剔透',
    '荔枝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0bdff6c6-fffa-4e1d-9ce7-02a5d5d7b09e.jpg',
    '湖南湘潭市荔枝产区的荔枝荔枝，采用科学栽培种植技术，确保荔枝品质优良。果肉饱满，汁水丰富，甜而不腻。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    26.3,
    146,
    '斤',
    0.455,
    '妃子笑荔枝，单果重20-25g',
    4,
    '湖南湘潭市',
    '每100克含：能量64千卡、碳水化合物16.0克、维生素C68毫克、维生素B6 0.12毫克、钾165毫克',
    '荔枝带枝叶保存时间更长。',
    4,
    565,
    4267,
    256
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    493,
    'PP1766986006038200768',
    '普通重庆万州区香水 菠萝单果',
    '大众果品，适合日常，价格亲民，牛奶菠萝，奶香十足',
    '菠萝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7da5b920-99ae-4de8-9204-dd0c4ac3ab53.jpg',
    '来自陕西汉中市的菠萝菠萝，得益于充足的光照，菠萝品质特别优良。果肉饱满，汁液丰富，适合直接食用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    13.71,
    210,
    '个',
    1.104,
    '金钻菠萝，单果重1.2-1.8kg',
    7,
    '陕西汉中市',
    '每100克含：能量52千卡、碳水化合物13.5克、维生素C51毫克、锰0.95毫克、蛋白酶86单位',
    '切开的菠萝用保鲜膜包裹，冷藏不超过48小时。',
    4,
    582,
    4290,
    285
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    494,
    'PP1766986006210780119',
    '经济福建福州市苹果 菠萝分享装',
    '标准等级，新鲜采摘，口感良好，菠萝，香甜不涩',
    '菠萝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ffd7f533-c276-4acf-9da1-0d8618f95655.jpg',
    '内蒙古呼伦贝尔市有机菠萝园的菠萝菠萝，自然成熟，不使用催熟剂。果肉细腻，甜而不涩，是纯正的热带风味。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    13.86,
    211,
    '个',
    1.116,
    '牛奶菠萝，单果重0.8-1.2kg',
    8,
    '内蒙古呼伦贝尔市',
    '每100克含：能量46千卡、碳水化合物12.3克、维生素C42毫克、锰0.8毫克、蛋白酶95单位',
    '菠萝不宜长时间冷藏，否则会变得过酸。',
    4,
    599,
    4313,
    314
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    495,
    'PP1766986006364287534',
    '实惠安徽安庆市甜蜜蜜 菠萝礼品装',
    '常规果品，适合家庭，量大优惠，牛奶菠萝，奶香十足',
    '菠萝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/103f3fee-9527-4de0-8cb1-cab4e6be774c.jpg',
    '精选四川南充市核心产区的菠萝菠萝，经过精心挑选，确保每个菠萝都成熟适度。果肉饱满，香甜可口，适合制作各种美食。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    14.01,
    212,
    '个',
    1.128,
    '香水菠萝，单果重1.3-1.7kg',
    10,
    '四川南充市',
    '每100克含：能量49千卡、碳水化合物12.9克、维生素C47毫克、锰0.88毫克、蛋白酶90单位',
    '菠萝头切下后，剩余部分需尽快食用。',
    3.5,
    616,
    4336,
    343
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    496,
    'PP1766986006542104403',
    '大众河南郑州市金钻 菠萝精品装',
    '新鲜供应，品质稳定，经济实惠，菠萝，香甜不涩',
    '菠萝',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/21b39bb7-d022-4908-acad-0d1ce8093a04.jpg',
    '产自贵州六盘水市的优质菠萝菠萝，生长在热带地区，有机种植充足，雨水适中，有利于果实发育。果实圆柱形，果眼浅平，果皮黄绿或金黄。果肉金黄细腻，纤维少，香甜多汁，酸度适中，经过特殊处理不涩口。富含菠萝蛋白酶、维生素C和多种矿物质，有助于分解蛋白质、促进消化、增强免疫力。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    14.16,
    213,
    '个',
    1.14,
    '菠萝，单果重1-1.5kg',
    6,
    '贵州六盘水市',
    '每100克含：能量50千卡、碳水化合物13.1克、维生素C48毫克、锰0.9毫克、蛋白酶89单位',
    '未切开常温保存，切开后需用保鲜膜包裹冷藏，2天内食用完毕。',
    3.5,
    633,
    4359,
    372
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    497,
    'GP1766986006680888340',
    '日常辽宁抚顺市玫瑰香 葡萄组合装',
    '大众果品，适合日常，价格亲民，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2d6074d3-f3e2-43ec-962e-99f7fb924446.jpg',
    '湖北襄阳市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    15.26,
    150,
    '盒',
    0.48,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '湖北襄阳市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    3.5,
    650,
    4382,
    80
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    498,
    'GP1766986006837917776',
    '标准广西钦州市阳光玫瑰 葡萄大果',
    '标准等级，新鲜采摘，口感良好，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e9c3b14d-e9c8-4426-80ee-ceebd5d67dee.jpg',
    '来自重庆江北区的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    15.42,
    150,
    '盒',
    0.485,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '重庆江北区',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    3.6,
    667,
    4405,
    109
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    499,
    'GP1766986007001446281',
    '常规江苏连云港市夏黑 葡萄',
    '常规果品，适合家庭，量大优惠，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e019a6a4-7c9f-427f-844d-56b0e105ae04.jpg',
    '甘肃张掖市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    15.58,
    151,
    '盒',
    0.49,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '甘肃张掖市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    3.6,
    684,
    4428,
    138
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    500,
    'GP1766986007164858206',
    '普通云南大理州巨峰 葡萄特惠装',
    '新鲜供应，品质稳定，经济实惠，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1e580631-1988-4fe8-ba07-860956467103.jpg',
    '精选福建福州市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    15.74,
    152,
    '盒',
    0.495,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '福建福州市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3.8,
    701,
    4451,
    167
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    501,
    'GP1766986007317515597',
    '经济浙江金华市红提 葡萄尝鲜装',
    '大众果品，适合日常，价格亲民，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d97fa756-15f9-4428-b82a-2038c0fe8c07.jpg',
    '产自吉林四平市的优质葡萄葡萄，生长在阳光充足的葡萄园中，现代农艺的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    15.9,
    153,
    '盒',
    0.5,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '吉林四平市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    3.8,
    718,
    4474,
    196
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    502,
    'GP1766986007492203498',
    '实惠海南儋州市马奶子 葡萄中果',
    '标准等级，新鲜采摘，口感良好，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/16693e4a-de99-4649-ab96-daefa69c353f.jpg',
    '安徽蚌埠市葡萄产区的葡萄葡萄，采用科学栽培栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    16.06,
    153,
    '盒',
    0.505,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '安徽蚌埠市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4,
    735,
    4497,
    225
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    503,
    'BB1766986007653506715',
    '大众湖南株洲市兔眼 蓝莓礼盒装',
    '常规果品，适合家庭，量大优惠，南高丛蓝莓，果粒大',
    '蓝莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/07edff96-519b-413a-af56-0113eab60954.jpg',
    '来自河北邯郸市的蓝莓蓝莓，得益于独特的气候条件，蓝莓品质特别优良。果粒大而饱满，风味浓郁，抗氧化能力强。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    39.68,
    154,
    '盒',
    0.128,
    '有机蓝莓，果粒直径13-17mm，单盒125g',
    10,
    '河北邯郸市',
    '每100克含：能量59千卡、碳水化合物15.0克、维生素C8.9毫克、花青素155毫克、锰0.32毫克',
    '冷藏前检查并去除腐烂的蓝莓。',
    4,
    752,
    4520,
    254
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    504,
    'BB1766986007805667826',
    '日常泰国尖竹汶府半高丛 蓝莓节日装',
    '新鲜供应，品质稳定，经济实惠，蓝莓，果实饱满',
    '蓝莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dcbb535f-aaa4-46eb-a6c9-d391844a5e89.jpg',
    '泰国尖竹汶府有机蓝莓园的蓝莓蓝莓，自然生长，不使用化学农药。果粒饱满，口感纯正，是超级健康水果。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    40.07,
    126,
    '盒',
    0.129,
    '蓝莓，果粒直径14-18mm，单盒125g',
    6,
    '泰国尖竹汶府',
    '每100克含：能量53千卡、碳水化合物13.5克、维生素C11.8毫克、花青素180毫克、锰0.25毫克',
    '单层摆放，保持通风。',
    4,
    769,
    4543,
    283
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    505,
    'BB1766986007960491941',
    '标准越南朔庄省矮丛 蓝莓体验装',
    '大众果品，适合日常，价格亲民，南高丛蓝莓，果粒大',
    '蓝莓',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/259aec25-c6b6-4147-b419-f0dfde3f7fea.jpg',
    '精选菲律宾棉兰老岛核心产区的蓝莓蓝莓，经过人工逐粒挑选，确保每颗蓝莓都完美无瑕。果粒饱满，甜酸适中，适合直接食用或制作甜品。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    40.46,
    127,
    '盒',
    0.13,
    '北高丛蓝莓，果粒直径12-16mm，单盒125g',
    7,
    '菲律宾棉兰老岛',
    '每100克含：能量56千卡、碳水化合物14.2克、维生素C10.1毫克、花青素168毫克、锰0.29毫克',
    '冷冻保存可延长至6个月，适合制作冰沙。',
    4,
    786,
    4566,
    312
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    506,
    'WM1766986008137101261',
    '常规重庆重庆市麒麟瓜 西瓜小果',
    '标准等级，新鲜采摘，口感良好，麒麟瓜，皮薄汁多',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/15ecfb59-7fa5-4802-a9bc-704b243cb23f.jpg',
    '产自辽宁大连市的优质西瓜西瓜，生长在沙质土壤中，有机种植充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    5.14,
    182,
    '个',
    5.25,
    '无籽瓜，单果重5-7kg',
    12,
    '辽宁大连市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    3.5,
    102,
    4589,
    341
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    507,
    'WM1766986008286850456',
    '普通福建漳州市京欣 西瓜家庭装',
    '常规果品，适合家庭，量大优惠，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f1faf649-7388-423e-991a-6081b78aff71.jpg',
    '黑龙江鸡西市西瓜产区的西瓜西瓜，采用温室种植栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    5.19,
    183,
    '个',
    5.3,
    '黄瓤瓜，单果重2-3kg',
    16,
    '黑龙江鸡西市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    3.5,
    119,
    4612,
    370
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    508,
    'WM1766986008452218032',
    '经济安徽铜陵市特小凤 西瓜商务装',
    '新鲜供应，品质稳定，经济实惠，麒麟瓜，皮薄汁多',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cf185e14-f5d5-48ca-a3c1-35ed566c927c.jpg',
    '来自广西玉林市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    5.24,
    184,
    '个',
    5.35,
    '麒麟瓜，单果重4-6kg',
    10,
    '广西玉林市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    3.5,
    136,
    4635,
    399
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    509,
    'WM1766986008616145882',
    '实惠河南三门峡市黄瓤瓜 西瓜试用装',
    '大众果品，适合日常，价格亲民，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/da999065-2e5f-4925-8b10-5ca577b8119b.jpg',
    '山西晋中市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    5.29,
    185,
    '个',
    5.4,
    '黑美人，单果重3-5kg',
    14,
    '山西晋中市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    3.6,
    153,
    4658,
    107
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    510,
    'BN1766986008780813922',
    '大众辽宁鞍山市小米蕉 香蕉单果',
    '标准等级，新鲜采摘，口感良好，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a20aca12-8290-4f9d-af8b-cb2c3a585b65.jpg',
    '江苏淮安市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    7.52,
    130,
    '斤',
    0.164,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '江苏淮安市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    3.6,
    170,
    4681,
    136
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    511,
    'BN1766986008934972659',
    '日常广西梧州市芝麻蕉 香蕉分享装',
    '常规果品，适合家庭，量大优惠，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dbfd1bc6-07fb-455d-9c04-ed0a5d8acca4.jpg',
    '产自广东茂名市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    7.59,
    131,
    '斤',
    0.165,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '广东茂名市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    3.8,
    187,
    4704,
    165
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    512,
    'BN1766986009095480775',
    '标准江苏淮安市进口蕉 香蕉礼品装',
    '新鲜供应，品质稳定，经济实惠，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/56829658-3e4a-40e0-9080-a73a3d549f6d.jpg',
    '云南大理州进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.21,
    132,
    '斤',
    0.166,
    '进口蕉，单把重1.5-2kg',
    5,
    '云南大理州',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3.8,
    204,
    4727,
    194
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    513,
    'BN1766986009269381981',
    '常规云南昆明市芭蕉 香蕉精品装',
    '大众果品，适合日常，价格亲民，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/72fad7a3-b7d0-4ea5-8529-f7604a8a4ca2.jpg',
    '新疆乌鲁木齐市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.28,
    132,
    '斤',
    0.168,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '新疆乌鲁木齐市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    4,
    221,
    4750,
    223
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    514,
    'BN1766986009432703171',
    '普通浙江台州市牛奶蕉 香蕉组合装',
    '标准等级，新鲜采摘，口感良好，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/75b38a7f-4f90-4e31-bd5f-225797179b78.jpg',
    '来自浙江嘉兴市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.35,
    133,
    '斤',
    0.169,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '浙江嘉兴市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4,
    238,
    4773,
    252
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    515,
    'AP1766986009741879538',
    '一级海南澄迈县阿克苏 苹果大果',
    'A级果品，性价比高，日常食用，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/85ee254d-a857-4e40-87de-d0c26d6d5085.jpg',
    '精选宁夏固原市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12,
    91,
    '斤',
    0.228,
    '有机苹果，单果重190-230g',
    35,
    '宁夏固原市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.5,
    1259,
    3796,
    510
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    516,
    'AP1766986009905371657',
    '优质湖南长沙市国光 苹果',
    '优质果源，新鲜采摘，家庭首选，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/df6cc20e-1faf-4aa4-879e-cba76d5f6ab0.jpg',
    '产自海南三亚市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    12.13,
    92,
    '斤',
    0.23,
    '红富士，单果重180-220g',
    25,
    '海南三亚市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4.5,
    1276,
    3819,
    539
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    517,
    'AP1766986010064487957',
    '精选内蒙古呼伦贝尔市冰糖心 苹果特惠装',
    '一级品质，口感鲜美，营养丰富，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a34c5072-8ad9-44a2-9beb-ce08c28fd26b.jpg',
    '江西九江市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12.26,
    93,
    '斤',
    0.17,
    '冰糖心，单果重200-250g',
    30,
    '江西九江市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    4,
    1293,
    3842,
    568
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    518,
    'AP1766986010217126936',
    '上等贵州贵阳市秦冠 苹果尝鲜装',
    '精选优质，果形完整，新鲜直达，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/37a52d24-7703-42a4-9491-9fc1db5104e6.jpg',
    '来自湖南邵阳市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    12.38,
    94,
    '斤',
    0.172,
    '高原苹果，单果重170-210g',
    28,
    '湖南邵阳市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4,
    1310,
    3865,
    597
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    519,
    'AP1766986010374509159',
    '优选重庆綦江区红富士 苹果中果',
    'A级果品，性价比高，日常食用，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/217366ad-f63c-4912-9afa-75ba729e6a6d.jpg',
    '陕西安康市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12.51,
    95,
    '斤',
    0.174,
    '有机苹果，单果重190-230g',
    35,
    '陕西安康市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4,
    1327,
    3888,
    175
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    520,
    'AP1766986010524164281',
    '精品福建南平市黄元帅 苹果礼盒装',
    '优质果源，新鲜采摘，家庭首选，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/42e193a2-bf95-42e2-b1c3-01aabfc01039.jpg',
    '精选内蒙古通辽市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    12.64,
    96,
    '斤',
    0.176,
    '红富士，单果重180-220g',
    25,
    '内蒙古通辽市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4,
    1344,
    3911,
    204
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    521,
    'AP1766986010678818247',
    'A级安徽淮北市嘎啦 苹果节日装',
    '一级品质，口感鲜美，营养丰富，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/213ebb9d-4caa-4d78-b8eb-440958dd8929.jpg',
    '产自四川盐源县的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12.77,
    97,
    '斤',
    0.178,
    '冰糖心，单果重200-250g',
    30,
    '四川盐源县',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    4.2,
    1361,
    3934,
    233
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    522,
    'AP1766986010837642204',
    '一级河南漯河市阿克苏 苹果体验装',
    '精选优质，果形完整，新鲜直达，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/94dafbb6-9a9d-44b3-8167-2e38de7f137e.jpg',
    '贵州黔南州的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    12.9,
    98,
    '斤',
    0.18,
    '高原苹果，单果重170-210g',
    28,
    '贵州黔南州',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    4.2,
    1378,
    3957,
    262
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    523,
    'AP1766986011014128781',
    '优质辽宁沈阳市国光 苹果小果',
    'A级果品，性价比高，日常食用，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/27d8ec42-f054-45ee-a23b-8c0ebb2fa371.jpg',
    '来自湖北黄冈市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    13.03,
    99,
    '斤',
    0.182,
    '有机苹果，单果重190-230g',
    35,
    '湖北黄冈市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4.4,
    1395,
    3980,
    291
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    524,
    'AP1766986011166740452',
    '精选广西玉林市冰糖心 苹果家庭装',
    '优质果源，新鲜采摘，家庭首选，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/524a0ab8-61aa-49e4-95a4-95aa0eac2149.jpg',
    '重庆九龙坡区地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    13.16,
    100,
    '斤',
    0.184,
    '红富士，单果重180-220g',
    25,
    '重庆九龙坡区',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4.4,
    1412,
    4003,
    320
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    525,
    'BN1766986011351610213',
    '上等江苏盐城市芭蕉 香蕉商务装',
    '一级品质，口感鲜美，营养丰富，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/45797b52-38d9-4d71-be1f-ad628aff5140.jpg',
    '甘肃定西市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    8.14,
    71,
    '斤',
    0.139,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '甘肃定西市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4.5,
    1429,
    4026,
    349
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    526,
    'BN1766986011532127983',
    '优选云南昭通市牛奶蕉 香蕉试用装',
    '精选优质，果形完整，新鲜直达，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/326a6baa-150f-4727-808b-2b9f7321a7f3.jpg',
    '产自福建莆田市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    8.22,
    71,
    '斤',
    0.141,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '福建莆田市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4.5,
    1446,
    4049,
    378
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    527,
    'BN1766986011682414711',
    '精品浙江绍兴市皇帝蕉 香蕉单果',
    'A级果品，性价比高，日常食用，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fc52ecd3-2a05-4cbe-a4b6-eb27655df797.jpg',
    '吉林长春市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    8.3,
    72,
    '斤',
    0.142,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '吉林长春市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4.5,
    1463,
    4072,
    407
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    528,
    'BN1766986011869816770',
    'A级海南乐东县小米蕉 香蕉分享装',
    '优质果源，新鲜采摘，家庭首选，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1444a8b0-4810-4a08-98e0-3750c8b0d0f0.jpg',
    '安徽马鞍山市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    8.37,
    73,
    '斤',
    0.144,
    '进口蕉，单把重1.5-2kg',
    5,
    '安徽马鞍山市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    4,
    1480,
    4095,
    436
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    529,
    'BN1766986012074400544',
    '一级湖南郴州市芝麻蕉 香蕉礼品装',
    '一级品质，口感鲜美，营养丰富，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ef7018fe-ccad-47ce-82d7-fe1a84498537.jpg',
    '来自河北张家口市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    8.45,
    74,
    '斤',
    0.146,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '河北张家口市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4,
    1497,
    4118,
    465
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    530,
    'BN1766986012282322955',
    '优质内蒙古呼和浩特市进口蕉 香蕉精品装',
    '精选优质，果形完整，新鲜直达，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/58b7c5ca-c2f3-4771-9a9c-5573e32c06ba.jpg',
    '河南漯河市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    8.53,
    74,
    '斤',
    0.147,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '河南漯河市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4,
    313,
    4141,
    494
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    531,
    'BN1766986012492232339',
    '精选贵州安顺市芭蕉 香蕉组合装',
    'A级果品，性价比高，日常食用，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7674f79c-1287-4498-a100-b444e87d0cf8.jpg',
    '产自山东烟台市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    8.61,
    75,
    '斤',
    0.148,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '山东烟台市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4,
    330,
    4164,
    523
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    532,
    'BN1766986012699648090',
    '上等重庆北碚区牛奶蕉 香蕉大果',
    '优质果源，新鲜采摘，家庭首选，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bbdd8c6a-b041-4cfd-b557-b7ceb2fde07c.jpg',
    '辽宁鞍山市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    8.69,
    76,
    '斤',
    0.15,
    '进口蕉，单把重1.5-2kg',
    5,
    '辽宁鞍山市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4.2,
    347,
    4187,
    552
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    533,
    'BN1766986012900940158',
    '优选福建福州市皇帝蕉 香蕉',
    '一级品质，口感鲜美，营养丰富，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/70304c11-6c66-431e-85e3-1a58c6372e4b.jpg',
    '黑龙江双鸭山市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    7.11,
    76,
    '斤',
    0.152,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '黑龙江双鸭山市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    4.2,
    364,
    4210,
    581
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    534,
    'GP1766986013073715776',
    '精品安徽马鞍山市阳光玫瑰 葡萄特惠装',
    '精选优质，果形完整，新鲜直达，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/63b7bf62-64fb-49f3-9621-2921e43f8d39.jpg',
    '广西钦州市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    18.11,
    77,
    '盒',
    0.51,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '广西钦州市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4.4,
    381,
    4233,
    159
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    535,
    'GP1766986013238869864',
    'A级河南许昌市夏黑 葡萄尝鲜装',
    'A级果品，性价比高，日常食用，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/632d6ce2-8f2b-4b97-8484-b2cf810451fd.jpg',
    '精选山西忻州市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    18.31,
    78,
    '盒',
    0.515,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '山西忻州市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    4.4,
    398,
    4256,
    188
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    536,
    'GP1766986013382300449',
    '一级辽宁大连市巨峰 葡萄中果',
    '优质果源，新鲜采摘，家庭首选，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/50bdf90e-6610-48a7-9ebb-17c3b012524f.jpg',
    '产自江苏无锡市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    18.51,
    78,
    '盒',
    0.52,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '江苏无锡市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    4.5,
    415,
    4279,
    217
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    537,
    'GP1766986013563375052',
    '优质广西柳州市红提 葡萄礼盒装',
    '一级品质，口感鲜美，营养丰富，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d7a80804-9555-4713-a827-22f99f86c657.jpg',
    '广东深圳市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    18.71,
    79,
    '盒',
    0.525,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '广东深圳市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4.5,
    432,
    4302,
    246
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    538,
    'GP1766986013744257209',
    '精选江苏扬州市马奶子 葡萄节日装',
    '精选优质，果形完整，新鲜直达，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/010db026-7867-4e40-a1e2-1b3373c480b7.jpg',
    '来自云南文山州的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    18.9,
    80,
    '盒',
    0.53,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '云南文山州',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    4.5,
    449,
    4325,
    275
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    539,
    'GP1766986013910834626',
    '上等云南曲靖市玫瑰香 葡萄体验装',
    'A级果品，性价比高，日常食用，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3bc89480-6621-4f78-9fc3-89de25cb6621.jpg',
    '新疆巴州有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    19.1,
    80,
    '盒',
    0.535,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '新疆巴州',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4,
    466,
    4348,
    304
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    540,
    'OG1766986014065525753',
    '优选浙江温州市冰糖橙 橙子小果',
    '优质果源，新鲜采摘，家庭首选，脐橙，鲜甜多汁',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7116d1c4-c50c-4c27-b593-91042a886e55.jpg',
    '精选浙江衢州市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    10.57,
    116,
    '斤',
    0.194,
    '脐橙，单果重200-250g',
    18,
    '浙江衢州市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    4,
    483,
    4371,
    333
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    541,
    'OG1766986014235681682',
    '精品海南陵水县血橙 橙子家庭装',
    '一级品质，口感鲜美，营养丰富，冰糖橙，甜而不腻',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f17f2cef-94a3-4263-8e60-258136c91c84.jpg',
    '产自宁夏银川市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    10.68,
    117,
    '斤',
    0.196,
    '血橙，单果重180-220g',
    21,
    '宁夏银川市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    4,
    500,
    4394,
    362
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    542,
    'OG1766986014398517069',
    'A级湖南益阳市脐橙 橙子商务装',
    '精选优质，果形完整，新鲜直达，脐橙，鲜甜多汁',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/667fa547-4c3e-4e4b-95f0-23e5f59181b7.jpg',
    '海南文昌市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    10.79,
    118,
    '斤',
    0.198,
    '冰糖橙，单果重150-200g',
    20,
    '海南文昌市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    4,
    517,
    4417,
    391
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    543,
    'OG1766986014550355460',
    '一级内蒙古赤峰市蜜橙 橙子试用装',
    'A级果品，性价比高，日常食用，冰糖橙，甜而不腻',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/530a73ea-0546-4b52-968e-1334baeea5d5.jpg',
    '来自江西抚州市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    10.9,
    119,
    '斤',
    0.2,
    '蜜橙，单果重190-240g',
    25,
    '江西抚州市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    4.2,
    534,
    4440,
    420
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    544,
    'OG1766986014701117865',
    '优质贵州黔西南州纽荷尔 橙子单果',
    '优质果源，新鲜采摘，家庭首选，脐橙，鲜甜多汁',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3a221a87-08e5-450c-b2b4-a167f6949097.jpg',
    '湖南常德市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.01,
    120,
    '斤',
    0.202,
    '脐橙，单果重200-250g',
    18,
    '湖南常德市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    4.2,
    551,
    4463,
    449
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    545,
    'OG1766986014874301056',
    '精选重庆南岸区夏橙 橙子分享装',
    '一级品质，口感鲜美，营养丰富，冰糖橙，甜而不腻',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e46f99db-3995-48fd-b8fc-182421eb732f.jpg',
    '精选陕西铜川市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.12,
    80,
    '斤',
    0.203,
    '血橙，单果重180-220g',
    21,
    '陕西铜川市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    4.4,
    568,
    4486,
    478
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    546,
    'OG1766986015045232360',
    '上等福建漳州市冰糖橙 橙子礼品装',
    '精选优质，果形完整，新鲜直达，脐橙，鲜甜多汁',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ac16be92-cdc4-4b95-9b57-32e70ae12548.jpg',
    '产自内蒙古乌海市的优质橙子橙子，生长于富含矿物质的丘陵地带，有机种植充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.23,
    81,
    '斤',
    0.205,
    '冰糖橙，单果重150-200g',
    20,
    '内蒙古乌海市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    4.4,
    585,
    4509,
    507
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    547,
    'OG1766986015201335150',
    '优选安徽淮南市血橙 橙子精品装',
    'A级果品，性价比高，日常食用，冰糖橙，甜而不腻',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1ea64393-1bf3-449a-8be6-9d4547e17a7a.jpg',
    '四川凉山州的核心产区出产的橙子橙子，采用温室种植种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.34,
    82,
    '斤',
    0.207,
    '蜜橙，单果重190-240g',
    25,
    '四川凉山州',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    4.5,
    602,
    4532,
    536
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    548,
    'WM1766986015397233725',
    '精品河南濮阳市麒麟瓜 西瓜组合装',
    '优质果源，新鲜采摘，家庭首选，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/acb069bb-dea7-4126-a886-ac26ec2ede79.jpg',
    '来自贵州黔西南州的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    6.2,
    83,
    '个',
    4.25,
    '麒麟瓜，单果重4-6kg',
    10,
    '贵州黔西南州',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4.5,
    619,
    4555,
    565
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    549,
    'WM1766986015555855290',
    'A级辽宁辽阳市京欣 西瓜大果',
    '一级品质，口感鲜美，营养丰富，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/79af018d-5037-4bf6-8596-2adc826c98e8.jpg',
    '湖北十堰市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.25,
    84,
    '个',
    4.3,
    '黑美人，单果重3-5kg',
    14,
    '湖北十堰市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    4.5,
    636,
    4578,
    594
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    550,
    'WM1766986015713420692',
    '一级广西桂林市特小凤 西瓜',
    '精选优质，果形完整，新鲜直达，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/76ecea0e-2808-4ec1-a8a0-21d4903637c9.jpg',
    '精选重庆北碚区核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    6.31,
    85,
    '个',
    4.35,
    '无籽瓜，单果重5-7kg',
    12,
    '重庆北碚区',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    4,
    653,
    4601,
    172
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    551,
    'WM1766986015858760285',
    '优质江苏南通市黄瓤瓜 西瓜特惠装',
    'A级果品，性价比高，日常食用，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e8e230e6-9b30-4bf3-a5df-b541b1a964ae.jpg',
    '产自甘肃静宁县的优质西瓜西瓜，生长在沙质土壤中，现代农艺充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.37,
    86,
    '个',
    4.4,
    '黄瓤瓜，单果重2-3kg',
    16,
    '甘肃静宁县',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    4,
    670,
    4624,
    201
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    552,
    'WM1766986016028193973',
    '精选云南玉溪市无籽瓜 西瓜尝鲜装',
    '优质果源，新鲜采摘，家庭首选，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/da59b690-8fb1-471f-a045-624c1e7e4a50.jpg',
    '福建三明市西瓜产区的西瓜西瓜，采用科学栽培栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    6.43,
    87,
    '个',
    4.45,
    '麒麟瓜，单果重4-6kg',
    10,
    '福建三明市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    4,
    687,
    4647,
    230
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    553,
    'WM1766986016244347718',
    '上等浙江宁波市黑美人 西瓜中果',
    '一级品质，口感鲜美，营养丰富，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9aa09bed-3ce8-42c8-b98c-aba8922dc458.jpg',
    '来自吉林白城市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.49,
    88,
    '个',
    4.5,
    '黑美人，单果重3-5kg',
    14,
    '吉林白城市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4,
    704,
    4670,
    259
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    554,
    'HD1766986016414250351',
    '优选海南万宁市黄河蜜 哈密瓜礼盒装',
    '精选优质，果形完整，新鲜直达，哈密瓜，香甜脆爽',
    '哈密瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/22e6a1ed-9c35-4afa-a1c2-0c34a9dfcc32.jpg',
    '安徽铜陵市有机哈密瓜园的哈密瓜哈密瓜，自然生长，不使用化学肥料。果肉饱满，口感纯正，是健康的夏季水果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    7.11,
    89,
    '个',
    2.275,
    '东湖瓜，单果重2.5-3.5kg',
    9,
    '安徽铜陵市',
    '每100克含：能量32千卡、碳水化合物8.5克、维生素C22毫克、胡萝卜素180微克、钾215毫克',
    '哈密瓜耐储存，但切开后应尽快食用。',
    4.2,
    721,
    4693,
    288
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    555,
    'HD1766986016596468405',
    '精品湖南张家界市金蜜 哈密瓜节日装',
    'A级果品，性价比高，日常食用，东湖瓜，皮薄肉厚',
    '哈密瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7f36760f-d833-475c-8fbb-977779f6deb3.jpg',
    '精选河北沧州市核心产区的哈密瓜哈密瓜，经过严格挑选，确保每个哈密瓜都甜度达标。果肉脆嫩，香甜可口，适合消暑解渴。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    7.19,
    90,
    '个',
    2.3,
    '黄河蜜，单果重1.8-2.8kg',
    12,
    '河北沧州市',
    '每100克含：能量35千卡、碳水化合物8.9克、维生素C19毫克、胡萝卜素195微克、钾225毫克',
    '避免与气味强烈的食物一同存放。',
    4.2,
    738,
    4716,
    317
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    556,
    'HD1766986016853497353',
    'A级内蒙古呼伦贝尔市西州蜜 哈密瓜体验装',
    '优质果源，新鲜采摘，家庭首选，哈密瓜，香甜脆爽',
    '哈密瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2aaf0b32-0761-476d-8ce1-2f0e6eccdadf.jpg',
    '产自河南郑州市的优质哈密瓜哈密瓜，生长在干旱少雨、日照充足的地区，有机种植强烈，昼夜温差极大，有利于糖分积累。果实椭圆形，果皮黄绿带网纹，美观大方。果肉橙红或翠绿，肉质脆嫩，香甜多汁，含糖量高。富含维生素C、胡萝卜素和多种矿物质，有助于清热解暑、补充水分、美容养颜。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    7.27,
    91,
    '个',
    2.325,
    '哈密瓜，单果重2-3kg',
    8,
    '河南郑州市',
    '每100克含：能量36千卡、碳水化合物9.1克、维生素C18毫克、胡萝卜素202微克、钾228毫克',
    '完整瓜常温保存，切开后需用保鲜膜包裹冷藏，3天内食用完毕。',
    4.4,
    755,
    4739,
    346
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    557,
    'HD1766986017020227517',
    '一级贵州贵阳市东湖瓜 哈密瓜小果',
    '一级品质，口感鲜美，营养丰富，东湖瓜，皮薄肉厚',
    '哈密瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3957beee-7f6a-49cc-bad8-b645282d004d.jpg',
    '山东济南市哈密瓜产区的哈密瓜哈密瓜，采用温室种植种植技术，确保哈密瓜品质优良。果肉脆甜，汁水丰富，香气浓郁。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    7.35,
    92,
    '个',
    2.35,
    '西州蜜，单果重1.5-2.5kg',
    10,
    '山东济南市',
    '每100克含：能量34千卡、碳水化合物8.8克、维生素C20毫克、胡萝卜素190微克、钾220毫克',
    '未切开的哈密瓜室温下可保存1周。',
    4.4,
    772,
    4762,
    375
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    558,
    'LM1766986017173977854',
    '优质重庆九龙坡区香水柠檬 柠檬家庭装',
    '精选优质，果形完整，新鲜直达，柠檬，香气浓郁',
    '柠檬',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d5b9740a-4681-4608-913b-6d514ae9e069.jpg',
    '来自辽宁本溪市的柠檬柠檬，得益于独特的地理环境，柠檬香气特别浓郁。果肉细腻，酸度纯正，适合制作饮品和烹饪。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    9.31,
    93,
    '斤',
    0.095,
    '青柠檬，单果重60-90g',
    28,
    '辽宁本溪市',
    '每100克含：能量31千卡、碳水化合物9.8克、维生素C56毫克、柠檬酸5.2克、钾145毫克',
    '切开的柠檬切口用保鲜膜包裹，冷藏2-3天内用完。',
    4.5,
    789,
    4785,
    404
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    559,
    'LM1766986017334650607',
    '精选福建南平市青柠檬 柠檬商务装',
    'A级果品，性价比高，日常食用，青柠檬，酸爽开胃',
    '柠檬',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/213d8c78-bae7-47b6-b4d7-afa06c4fb109.jpg',
    '黑龙江伊春市有机柠檬园的柠檬柠檬，自然生长，不使用化学肥料。果皮光滑，果肉饱满，是健康的天然调味品。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    9.4,
    94,
    '斤',
    0.096,
    '黄柠檬，单果重90-130g',
    35,
    '黑龙江伊春市',
    '每100克含：能量25千卡、碳水化合物8.5克、维生素C48毫克、柠檬酸4.5克、钾125毫克',
    '柠檬片可冷冻保存，使用时无需解冻。',
    4.5,
    806,
    4808,
    433
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    560,
    'LM1766986017524144296',
    '上等安徽蚌埠市黄柠檬 柠檬试用装',
    '优质果源，新鲜采摘，家庭首选，柠檬，香气浓郁',
    '柠檬',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7eb6c170-e944-466d-b057-87563962a3e5.jpg',
    '精选广西北海市核心产区的柠檬柠檬，经过人工挑选，确保每个柠檬都达到优质标准。香气清新，酸味纯正，用途广泛。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    9.5,
    95,
    '斤',
    0.097,
    '柠檬，单果重80-120g',
    25,
    '广西北海市',
    '每100克含：能量30千卡、碳水化合物9.5克、维生素C54毫克、柠檬酸5.1克、钾140毫克',
    '放在阴凉干燥处可短期保存，长期保存需冷藏。',
    4.5,
    823,
    4831,
    462
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    561,
    'PS1766986017674516081',
    '优选河南焦作市脆柿 柿子单果',
    '一级品质，口感鲜美，营养丰富，甜柿，甜而不涩',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/24bfd7d5-43dc-4324-89c0-2e825e70b344.jpg',
    '产自山西太原市的优质柿子柿子，生长在温带地区，现代农艺适宜，昼夜温差大，有利于糖分积累。果实扁圆或圆锥形，果皮橙红亮丽，光滑有光泽。果肉橙黄细腻，汁水丰富，甜度高，口感软糯或脆爽。富含维生素A、维生素C和果胶，有助于保护视力、润肠通便、美容养颜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.54,
    96,
    '斤',
    0.147,
    '脆柿，单果重150-200g',
    7,
    '山西太原市',
    '每100克含：能量70千卡、碳水化合物18.6克、维生素A81微克、维生素C7.5毫克、锰0.4毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    4,
    840,
    4854,
    491
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    562,
    'PS1766986017837954598',
    '精品辽宁阜新市软柿 柿子分享装',
    '精选优质，果形完整，新鲜直达，柿子，软糯香甜',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c2fadbf7-9ed6-42a9-8610-d4c8e9dfaeb5.jpg',
    '江苏苏州市柿子产区的柿子柿子，采用科学栽培种植技术，确保柿子品质优良。果肉饱满，甜度高，口感细腻。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.66,
    97,
    '斤',
    0.148,
    '甜柿，单果重120-170g',
    8,
    '江苏苏州市',
    '每100克含：能量68千卡、碳水化合物18.0克、维生素A78微克、维生素C8.0毫克、锰0.38毫克',
    '硬柿可在室温下自然变软。',
    4,
    857,
    4877,
    520
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    563,
    'PS1766986017985779082',
    'A级广西南宁市甜柿 柿子礼品装',
    'A级果品，性价比高，日常食用，甜柿，甜而不涩',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1fefcadf-3c87-4d47-bda1-cb634ba9b2de.jpg',
    '来自广东佛山市的柿子柿子，得益于独特的气候条件，柿子品质特别优良。果肉细腻，汁液丰富，甜而不涩。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.78,
    98,
    '斤',
    0.15,
    '镜面柿，单果重100-140g',
    10,
    '广东佛山市',
    '每100克含：能量72千卡、碳水化合物19.2克、维生素A84微克、维生素C7.0毫克、锰0.42毫克',
    '成熟软柿冷藏可保存3-5天。',
    4,
    874,
    4900,
    549
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    564,
    'PS1766986018141981179',
    '一级江苏常州市涩柿 柿子精品装',
    '优质果源，新鲜采摘，家庭首选，柿子，软糯香甜',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/65db77f4-1ffa-49e3-853a-2b06776e668f.jpg',
    '云南临沧市有机柿子园的柿子柿子，自然脱涩，不使用化学脱涩剂。果肉饱满，口感纯正，是秋季的时令佳果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.9,
    99,
    '斤',
    0.152,
    '尖柿，单果重130-180g',
    6,
    '云南临沧市',
    '每100克含：能量66千卡、碳水化合物17.5克、维生素A75微克、维生素C9.0毫克、锰0.35毫克',
    '柿子不宜冷冻，会影响口感。',
    4,
    891,
    4923,
    578
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    565,
    'PS1766986018326484847',
    '优质云南楚雄州镜面柿 柿子组合装',
    '一级品质，口感鲜美，营养丰富，甜柿，甜而不涩',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2b745289-e1e4-47af-bea5-077f03f0938e.jpg',
    '精选新疆和田地区核心产区的柿子柿子，经过严格筛选，确保每个柿子都成熟适度。果肉饱满，甜度高，适合直接食用。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12.02,
    100,
    '斤',
    0.153,
    '脆柿，单果重150-200g',
    7,
    '新疆和田地区',
    '每100克含：能量69千卡、碳水化合物18.3克、维生素A80微克、维生素C7.8毫克、锰0.39毫克',
    '避免与苹果、香蕉等催熟水果一同存放。',
    4.2,
    908,
    4946,
    156
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    566,
    'PS1766986018498780757',
    '精选浙江杭州市脆柿 柿子大果',
    '精选优质，果形完整，新鲜直达，柿子，软糯香甜',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a1c58ae1-6b9f-4479-a3c5-dfbee18e5f5b.jpg',
    '产自浙江杭州市的优质柿子柿子，生长在温带地区，有机种植适宜，昼夜温差大，有利于糖分积累。果实扁圆或圆锥形，果皮橙红亮丽，光滑有光泽。果肉橙黄细腻，汁水丰富，甜度高，口感软糯或脆爽。富含维生素A、维生素C和果胶，有助于保护视力、润肠通便、美容养颜。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    12.14,
    101,
    '斤',
    0.154,
    '甜柿，单果重120-170g',
    8,
    '浙江杭州市',
    '每100克含：能量70千卡、碳水化合物18.6克、维生素A81微克、维生素C7.5毫克、锰0.4毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    4.2,
    925,
    4969,
    185
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    567,
    'PS1766986018676353978',
    '上等海南琼海市软柿 柿子',
    'A级果品，性价比高，日常食用，甜柿，甜而不涩',
    '柿子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/eb103b5b-ae4e-4f20-85a7-1f113daa8a71.jpg',
    '宁夏吴忠市柿子产区的柿子柿子，采用温室种植种植技术，确保柿子品质优良。果肉饱满，甜度高，口感细腻。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    12.26,
    102,
    '斤',
    0.156,
    '镜面柿，单果重100-140g',
    10,
    '宁夏吴忠市',
    '每100克含：能量68千卡、碳水化合物18.0克、维生素A78微克、维生素C8.0毫克、锰0.38毫克',
    '硬柿可在室温下自然变软。',
    4.4,
    942,
    4992,
    214
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    568,
    'PC1766986018865523504',
    '优选湖南常德市毛桃 桃子特惠装',
    '优质果源，新鲜采摘，家庭首选，水蜜桃，汁水丰富',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/36a6efb9-ed3e-4aac-bfbf-d716981444e8.jpg',
    '来自海南万宁市的桃子桃子，得益于独特的气候条件，桃子风味独特。果肉细腻，汁液甘甜，回味悠长。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    14.46,
    72,
    '斤',
    0.189,
    '水蜜桃，单果重180-220g',
    4,
    '海南万宁市',
    '每100克含：能量41千卡、碳水化合物10.0克、维生素C6.2毫克、钾195毫克、铁0.35毫克',
    '成熟桃子用保鲜袋包装冷藏，3-5天内食用完毕。',
    4.4,
    959,
    5015,
    243
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    569,
    'PC1766986019041751230',
    '精品内蒙古呼和浩特市黄桃 桃子尝鲜装',
    '一级品质，口感鲜美，营养丰富，黄桃，果肉金黄',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1e33fe14-5f37-4d66-bd90-3d996b922469.jpg',
    '江西吉安市有机桃园的桃子桃子，自然生长，人工疏果，不使用农药。果肉饱满，香气浓郁，是真正的自然之味。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    14.6,
    73,
    '斤',
    0.191,
    '油桃，单果重150-180g',
    5,
    '江西吉安市',
    '每100克含：能量35千卡、碳水化合物8.8克、维生素C8.0毫克、钾180毫克、铁0.28毫克',
    '不要清洗后保存，表面水分会加速腐烂。',
    4.5,
    976,
    5038,
    272
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    570,
    'PC1766986019221895069',
    'A级贵州安顺市蟠桃 桃子中果',
    '精选优质，果形完整，新鲜直达，水蜜桃，汁水丰富',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d608d145-6b14-4eaf-9860-033ee873fd8e.jpg',
    '精选湖南益阳市核心产区的桃子桃子，经过精心挑选，确保每个桃子都成熟适度。口感细腻，甜度高，适合直接食用或制作甜点。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    14.73,
    74,
    '斤',
    0.193,
    '黄桃，单果重200-250g',
    6,
    '湖南益阳市',
    '每100克含：能量38千卡、碳水化合物9.2克、维生素C6.8毫克、钾188毫克、铁0.32毫克',
    '冷藏时用纸巾包裹，吸收多余水分。',
    4.5,
    993,
    5061,
    301
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    571,
    'PC1766986019392492301',
    '一级重庆沙坪坝区油桃 桃子礼盒装',
    'A级果品，性价比高，日常食用，黄桃，果肉金黄',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9a6b8b83-832d-4953-b14d-3b8662c08832.jpg',
    '产自陕西西安市的优质桃子桃子，生长在阳光充足、排水良好的果园，现代农艺适宜，果实自然成熟。果形圆润饱满，果面覆盖细密绒毛，色泽粉红娇艳。果肉乳白细腻，汁水丰富，甜度高，带有浓郁的桃香。富含维生素C、果胶和铁元素，有助于美容养颜、补血益气。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    14.87,
    74,
    '斤',
    0.194,
    '蟠桃，单果重120-160g',
    7,
    '陕西西安市',
    '每100克含：能量39千卡、碳水化合物9.5克、维生素C6.6毫克、钾190毫克、铁0.3毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。最佳保存温度0-5°C。',
    4.5,
    1010,
    5084,
    330
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    572,
    'PC1766986019569860005',
    '优质福建福州市水蜜桃 桃子节日装',
    '优质果源，新鲜采摘，家庭首选，水蜜桃，汁水丰富',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d5041fb6-ae3d-4248-81e6-390ed79d838f.jpg',
    '内蒙古呼和浩特市桃子产区的桃子桃子，采用科学栽培栽培管理，确保桃子品质上乘。果肉柔软多汁，甜而不腻，是夏季的美味享受。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    15.01,
    75,
    '斤',
    0.196,
    '水蜜桃，单果重180-220g',
    4,
    '内蒙古呼和浩特市',
    '每100克含：能量37千卡、碳水化合物9.0克、维生素C7.0毫克、钾185毫克、铁0.25毫克',
    '桃子怕压，应单层摆放，避免堆叠。',
    4,
    1027,
    5107,
    359
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    573,
    'PC1766986019731675696',
    '精选安徽芜湖市寿桃 桃子体验装',
    '一级品质，口感鲜美，营养丰富，黄桃，果肉金黄',
    '桃子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/71dbeb1b-e802-4dd0-b8d5-1c311f3bac87.jpg',
    '来自四川绵阳市的桃子桃子，得益于独特的气候条件，桃子风味独特。果肉细腻，汁液甘甜，回味悠长。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    15.15,
    76,
    '斤',
    0.198,
    '油桃，单果重150-180g',
    5,
    '四川绵阳市',
    '每100克含：能量41千卡、碳水化合物10.0克、维生素C6.2毫克、钾195毫克、铁0.35毫克',
    '成熟桃子用保鲜袋包装冷藏，3-5天内食用完毕。',
    4,
    1044,
    5130,
    388
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    574,
    'PR1766986019887844398',
    '上等河南新乡市贡梨 梨小果',
    '精选优质，果形完整，新鲜直达，香梨，细腻无渣',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/57d966f7-596f-4743-b7fc-148ae0e3cac0.jpg',
    '贵州毕节市有机梨园的梨梨，自然生长，不使用化学农药。果皮光滑，果肉洁白，口感纯正自然。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    13.09,
    109,
    '斤',
    0.278,
    '鸭梨，单果重200-300g',
    20,
    '贵州毕节市',
    '每100克含：能量38千卡、碳水化合物9.8克、膳食纤维2.7克、维生素C6毫克、钾105毫克',
    '梨皮薄易损，小心轻放，避免磕碰。',
    4,
    1061,
    5153,
    417
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    575,
    'PR1766986020065605906',
    '优选辽宁营口市丰水梨 梨家庭装',
    'A级果品，性价比高，日常食用，鸭梨，汁多味甜',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a0772dbd-74d5-4b10-a283-c38f4f10221a.jpg',
    '精选湖北恩施州核心产区的梨梨，经过严格筛选，确保每个梨都达到优质标准。口感清脆，甜度适中，适合各年龄段人群。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    10.71,
    110,
    '斤',
    0.28,
    '丰水梨，单果重300-400g',
    25,
    '湖北恩施州',
    '每100克含：能量41千卡、碳水化合物10.4克、膳食纤维3.0克、维生素C4.5毫克、钾113毫克',
    '用保鲜袋包装冷藏，防止水分流失。',
    4,
    1078,
    5176,
    446
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    576,
    'PR1766986020256486571',
    '精品广西百色市鸭梨 梨商务装',
    '优质果源，新鲜采摘，家庭首选，香梨，细腻无渣',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5c921f32-7fa4-4d71-8e88-b670c8ee61e7.jpg',
    '产自重庆重庆市的优质梨梨，生长在昼夜温差大的地区，有机种植充足，有利于糖分积累。果形端正美观，果皮薄而光滑，色泽黄绿自然。果肉雪白细腻，汁多味甜，石细胞少，口感清脆。富含维生素C、膳食纤维和多种矿物质，有助于润肺止咳、清热化痰。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    10.83,
    111,
    '斤',
    0.282,
    '香梨，单果重100-120g',
    18,
    '重庆重庆市',
    '每100克含：能量42千卡、碳水化合物10.6克、膳食纤维3.1克、维生素C4毫克、钾116毫克',
    '常温或冷藏保存，最佳保存温度0-5°C。避免与苹果等释放乙烯的水果混放。',
    4.2,
    1095,
    5199,
    475
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    577,
    'PR1766986020439314048',
    'A级江苏徐州市雪花梨 梨试用装',
    '一级品质，口感鲜美，营养丰富，鸭梨，汁多味甜',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e6161edf-36aa-48e8-a8b3-58b87f7e8694.jpg',
    '甘肃天水市梨产区的梨梨，采用温室种植种植技术，确保梨的品质优良。果肉细腻无渣，汁水充沛，甜度适中。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    10.95,
    112,
    '斤',
    0.285,
    '雪花梨，单果重250-350g',
    21,
    '甘肃天水市',
    '每100克含：能量40千卡、碳水化合物10.2克、膳食纤维2.9克、维生素C5毫克、钾110毫克',
    '梨对乙烯敏感，应单独存放或与乙烯吸收剂一同保存。',
    4.2,
    1112,
    5222,
    504
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    578,
    'PR1766986020614438539',
    '一级云南临沧市库尔勒香梨 梨单果',
    '精选优质，果形完整，新鲜直达，香梨，细腻无渣',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b99f19f4-7c16-4624-84f2-9cac4ba83fa5.jpg',
    '来自福建漳州市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.07,
    113,
    '斤',
    0.288,
    '鸭梨，单果重200-300g',
    20,
    '福建漳州市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    4.4,
    1129,
    5245,
    533
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    579,
    'PR1766986020772621232',
    '优质浙江丽水市水晶梨 梨分享装',
    'A级果品，性价比高，日常食用，鸭梨，汁多味甜',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a39a1b39-93e8-40f7-a218-9e8e9fa155f7.jpg',
    '吉林白山市有机梨园的梨梨，自然生长，不使用化学农药。果皮光滑，果肉洁白，口感纯正自然。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.19,
    114,
    '斤',
    0.212,
    '丰水梨，单果重300-400g',
    25,
    '吉林白山市',
    '每100克含：能量38千卡、碳水化合物9.8克、膳食纤维2.7克、维生素C6毫克、钾105毫克',
    '梨皮薄易损，小心轻放，避免磕碰。',
    4.4,
    1146,
    5268,
    562
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    580,
    'PR1766986020930572821',
    '精选海南文昌市贡梨 梨礼品装',
    '优质果源，新鲜采摘，家庭首选，香梨，细腻无渣',
    '梨',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dbb03f6a-cc26-4105-a495-248415e98a0b.jpg',
    '精选安徽黄山市核心产区的梨梨，经过严格筛选，确保每个梨都达到优质标准。口感清脆，甜度适中，适合各年龄段人群。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.3,
    115,
    '斤',
    0.215,
    '香梨，单果重100-120g',
    18,
    '安徽黄山市',
    '每100克含：能量41千卡、碳水化合物10.4克、膳食纤维3.0克、维生素C4.5毫克、钾113毫克',
    '用保鲜袋包装冷藏，防止水分流失。',
    4.5,
    1163,
    5291,
    591
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    581,
    'CC1766986021069589994',
    '上等菲律宾棉兰老岛香水椰 椰子精品装',
    '一级品质，口感鲜美，营养丰富，金椰，营养丰富',
    '椰子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/be725dc4-9df9-4380-b674-c67d9006aa14.jpg',
    '产自越南隆安省的优质椰子椰子，生长在热带海滨地区，现代农艺充足，海风轻拂，有利于椰子生长。果实圆形或椭圆形，果壳坚硬，果肉雪白厚实。椰汁清甜爽口，带有独特的椰香，椰肉细腻香脆。富含电解质、月桂酸和多种矿物质，有助于补充水分、增强免疫力、美容养颜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    15.26,
    116,
    '个',
    1.305,
    '金椰，单果重1.5-2kg',
    14,
    '越南隆安省',
    '每100克含：能量354千卡、脂肪33克、碳水化合物15克、膳食纤维9克、锰1.5毫克',
    '完整椰子常温保存，开口后需冷藏并在24小时内饮用完毕。',
    4.5,
    1180,
    5314,
    169
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    582,
    'CC1766986021241495186',
    '优选内蒙古赤峰市金椰 椰子组合装',
    '精选优质，果形完整，新鲜直达，椰子，椰香浓郁',
    '椰子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b2775ff8-e23c-4179-b046-12a61278331a.jpg',
    '智利圣地亚哥首都大区进口的椰子椰子，经过严格的品质检测。椰汁清甜，椰肉饱满，营养价值高。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    15.42,
    117,
    '个',
    1.32,
    '银椰，单果重1.2-1.6kg',
    13,
    '智利圣地亚哥首都大区',
    '每100克含：能量350千卡、脂肪32克、碳水化合物14.5克、膳食纤维8.5克、锰1.4毫克',
    '未开封的椰子可保存2-3周。',
    4.5,
    1197,
    5337,
    198
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    583,
    'CC1766986021414813963',
    '精品澳大利亚塔斯马尼亚州银椰 椰子大果',
    'A级果品，性价比高，日常食用，金椰，营养丰富',
    '椰子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8cbac7ec-98f9-45dd-9181-db4c3dcff47a.jpg',
    '来自新西兰北地大区的椰子椰子，得益于热带气候，椰子品质特别优良。椰汁丰富，椰肉细腻，风味独特。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    15.58,
    118,
    '个',
    1.335,
    '糯米椰，单果重1-1.4kg',
    16,
    '新西兰北地大区',
    '每100克含：能量358千卡、脂肪34克、碳水化合物15.5克、膳食纤维9.5克、锰1.6毫克',
    '椰子水倒出后需立即冷藏，24小时内饮用。',
    4,
    1214,
    5360,
    227
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    584,
    'DR1766986021581416428',
    'A级泰国尖竹汶府金枕 榴莲',
    '优质果源，新鲜采摘，家庭首选，榴莲，浓郁香甜',
    '榴莲',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/befa0cb7-ab70-4a87-b6e7-bac998652479.jpg',
    '泰国尖竹汶府有机榴莲园的榴莲榴莲，自然成熟掉落，不使用催熟剂。果肉金黄，口感绵密，是榴莲爱好者的首选。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    68.21,
    119,
    '个',
    1.8,
    '金枕，单果重1.8-2.5kg',
    2,
    '泰国尖竹汶府',
    '每100克含：能量155千卡、蛋白质1.6克、脂肪5.8克、碳水化合物29克、维生素C25毫克',
    '冷冻保存可延长至1-2个月，解冻后尽快食用。',
    4,
    1231,
    5383,
    256
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    585,
    'DR1766986021767464027',
    '一级越南朔庄省甲仑 榴莲特惠装',
    '一级品质，口感鲜美，营养丰富，干尧榴莲，香味独特',
    '榴莲',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/84bb80dd-3fe6-479a-be6a-0666f855cc04.jpg',
    '精选菲律宾南他加禄核心产区的榴莲榴莲，经过专业挑选，确保每个榴莲都成熟适度。果肉饱满，香气浓郁，品质上乘。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    68.9,
    120,
    '个',
    1.82,
    '猫山王，单果重1.5-2kg',
    3,
    '菲律宾南他加禄',
    '每100克含：能量148千卡、蛋白质1.4克、脂肪5.4克、碳水化合物27.5克、维生素C21毫克',
    '榴莲壳有天然防腐作用，去壳后应尽快处理。',
    4,
    1248,
    5406,
    285
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    586,
    'DR1766986021935229640',
    '优质美国华盛顿州托曼尼 榴莲尝鲜装',
    '精选优质，果形完整，新鲜直达，榴莲，浓郁香甜',
    '榴莲',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dd54943a-7d2f-4c10-8d0c-86a6b417a652.jpg',
    '产自美国德克萨斯州的优质榴莲榴莲，生长在热带雨林气候中，有机种植充足，雨水充沛，有利于果实发育。果形饱满端正，果刺粗大均匀，果壳青黄自然。果肉金黄细腻，质地绵密，味道浓郁香甜，口感如奶油般顺滑。富含蛋白质、脂肪和多种维生素，营养价值极高，被誉为''水果之王''。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    69.59,
    80,
    '个',
    1.84,
    '干尧，单果重2-3kg',
    4,
    '美国德克萨斯州',
    '每100克含：能量147千卡、蛋白质1.5克、脂肪5.3克、碳水化合物27克、维生素C20毫克',
    '冷藏保存，去壳后用保鲜盒密封，可保存2-3天。也可冷冻保存更长时间。',
    4,
    1265,
    5429,
    314
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    587,
    'CH1766986022111584024',
    '精选河南安阳市拉宾斯 樱桃中果',
    'A级果品，性价比高，日常食用，红灯樱桃，色泽鲜艳',
    '樱桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/74336048-06e0-4df1-87fa-608b592339cd.jpg',
    '山西阳泉市樱桃产区的樱桃樱桃，采用温室种植栽培技术，确保樱桃品质优良。果粒饱满均匀，口感脆甜，是高档水果的代表。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    39.68,
    57,
    '盒',
    0.232,
    '萨米脱樱桃，单果重9-11g，单盒250g',
    7,
    '山西阳泉市',
    '每100克含：能量60千卡、碳水化合物15克、维生素C8毫克、铁0.35毫克、花青素85毫克',
    '樱桃娇嫩，应轻拿轻放，避免挤压。',
    4.2,
    1282,
    5452,
    343
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    588,
    'CH1766986022274430049',
    '上等辽宁锦州市萨米脱 樱桃礼盒装',
    '优质果源，新鲜采摘，家庭首选，樱桃，脆甜可口',
    '樱桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d142be4c-95b6-48db-834b-08e0b453e3f4.jpg',
    '来自江苏常州市的樱桃樱桃，得益于独特的气候条件，樱桃风味特别。果肉紧实，汁液丰富，甜度高。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    40.07,
    57,
    '盒',
    0.235,
    '樱桃，单果重8-10g，单盒250g',
    4,
    '江苏常州市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C6毫克、铁0.45毫克、花青素75毫克',
    '冷藏前不要清洗，表面水分会加速腐烂。',
    4.2,
    1299,
    5475,
    372
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    589,
    'CH1766986022430286175',
    '优选广西贵港市红灯 樱桃节日装',
    '一级品质，口感鲜美，营养丰富，红灯樱桃，色泽鲜艳',
    '樱桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ef8d4a71-5b48-468a-a158-18ee40ae8a89.jpg',
    '广东中山市有机樱桃园的樱桃樱桃，自然生长，不使用化学农药。果粒饱满，色泽鲜艳，口感纯正自然。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    40.46,
    58,
    '盒',
    0.238,
    '美早樱桃，单果重10-12g，单盒250g',
    5,
    '广东中山市',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素C9毫克、铁0.38毫克、花青素90毫克',
    '用透气的保鲜盒存放，保持适当通风。',
    4.4,
    1316,
    5498,
    401
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    590,
    'CH1766986022582659200',
    '精品江苏苏州市美早 樱桃体验装',
    '精选优质，果形完整，新鲜直达，樱桃，脆甜可口',
    '樱桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/06ff23f7-68f7-4096-ae66-0ed44ed68594.jpg',
    '精选云南玉溪市核心产区的樱桃樱桃，经过人工逐粒挑选，确保每个樱桃都完美无瑕。口感脆甜，品质卓越，适合送礼。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    40.84,
    59,
    '盒',
    0.24,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '云南玉溪市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C7.5毫克、铁0.42毫克、花青素82毫克',
    '樱桃不耐储存，购买后应尽快食用。',
    4.4,
    1333,
    5521,
    430
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    591,
    'CH1766986022736571770',
    'A级云南普洱市雷尼 樱桃小果',
    'A级果品，性价比高，日常食用，红灯樱桃，色泽鲜艳',
    '樱桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/81f03648-c5b2-48e3-9bb9-837d8cb9f355.jpg',
    '产自新疆哈密市的优质樱桃樱桃，生长在阳光充足、通风良好的果园，现代农艺适宜，昼夜温差大，有利于糖分积累。果实心脏形，果皮深红亮丽，果柄翠绿新鲜。果肉厚实脆嫩，汁多味甜，酸甜比例完美。富含铁元素、维生素C和花青素，有助于补血益气、美容养颜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    41.23,
    59,
    '盒',
    0.242,
    '萨米脱樱桃，单果重9-11g，单盒250g',
    7,
    '新疆哈密市',
    '每100克含：能量63千卡、碳水化合物16克、维生素C7毫克、铁0.4毫克、花青素80毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    4.5,
    1350,
    5544,
    459
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    592,
    'OG1766986022884894402',
    '一级浙江衢州市纽荷尔 橙子家庭装',
    '优质果源，新鲜采摘，家庭首选，脐橙，鲜甜多汁',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cc7ef3f8-ee37-4464-a8ce-0782539c8954.jpg',
    '浙江温州市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    11.66,
    86,
    '斤',
    0.176,
    '脐橙，单果重200-250g',
    18,
    '浙江温州市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    4.5,
    1367,
    5567,
    488
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    593,
    'OG1766986023043790676',
    '优质海南海口市夏橙 橙子商务装',
    '一级品质，口感鲜美，营养丰富，冰糖橙，甜而不腻',
    '橙子',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7353e4a6-0408-446a-b277-b858e154a17c.jpg',
    '来自宁夏中卫市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    11.77,
    87,
    '斤',
    0.178,
    '血橙，单果重180-220g',
    21,
    '宁夏中卫市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    4.5,
    1384,
    5590,
    517
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    594,
    'DF1766986023216835355',
    '精选湖南邵阳市黄皮 火龙果试用装',
    '精选优质，果形完整，新鲜直达，火龙果，清甜可口',
    '火龙果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/94bfb643-1ca4-4cdb-a14e-c8b0af688bd1.jpg',
    '海南乐东县有机火龙果园的火龙果火龙果，自然生长，不使用农药。果肉饱满，口感纯正，是健康的低热量水果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    29.32,
    88,
    '个',
    0.5,
    '黄皮火龙果，单果重300-400g',
    9,
    '海南乐东县',
    '每100克含：能量56千卡、碳水化合物12.0克、膳食纤维2.0克、维生素C5毫克、镁25毫克',
    '火龙果皮厚耐储存，但切开后应尽快食用。',
    4,
    1401,
    5613,
    546
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    595,
    'DF1766986023396859106',
    '上等内蒙古呼伦贝尔市白心 火龙果单果',
    'A级果品，性价比高，日常食用，白心火龙果，清爽解渴',
    '火龙果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2c811cc8-d900-4c69-991a-809d4eb28b0b.jpg',
    '精选澳大利亚南澳大利亚州核心产区的火龙果火龙果，经过精心挑选，确保每个火龙果都成熟适度。果肉饱满，甜度适中，营养价值高。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    29.59,
    89,
    '个',
    0.505,
    '燕窝果，单果重200-300g',
    12,
    '澳大利亚南澳大利亚州',
    '每100克含：能量61千卡、碳水化合物13.2克、膳食纤维1.7克、维生素C3.5毫克、镁30毫克',
    '避免与气味强烈的水果一同存放。',
    4,
    1418,
    5636,
    575
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    596,
    'DF1766986023553851632',
    '优选墨西哥米却肯州红心 火龙果分享装',
    '优质果源，新鲜采摘，家庭首选，火龙果，清甜可口',
    '火龙果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1a4c6bc7-9298-4272-b46a-903c67cea45a.jpg',
    '产自湖南长沙市的优质火龙果火龙果，生长在热带沙漠气候中，有机种植充足，昼夜温差大，有利于糖分积累。果实椭圆形，果皮鲜红亮丽，鳞片翠绿新鲜。果肉紫红或白色，布满了黑色的小籽，口感清甜爽脆，带有淡淡的花香。富含植物性白蛋白、花青素和膳食纤维，有助于排毒养颜、抗氧化。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    24.21,
    90,
    '个',
    0.51,
    '红心火龙果，单果重450-550g',
    8,
    '湖南长沙市',
    '每100克含：能量60千卡、碳水化合物13克、膳食纤维1.6克、维生素C3毫克、镁29毫克',
    '冷藏保存，最佳保存温度5-7°C。切开后需用保鲜膜包裹，2天内食用完毕。',
    4,
    1435,
    5659,
    153
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    597,
    'AV1766986023730409869',
    '精品菲律宾棉兰老岛富尔特 牛油果礼品装',
    '一级品质，口感鲜美，营养丰富，进口牛油果，健康脂肪',
    '牛油果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9d06839f-b96a-49b6-a49d-4229bd92cfaf.jpg',
    '越南隆安省进口的牛油果牛油果，经过严格的成熟度检测。果肉细腻柔滑，油脂含量适中，营养价值高。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    20.84,
    91,
    '斤',
    0.206,
    '哈斯牛油果，单果重200-250g',
    7,
    '越南隆安省',
    '每100克含：能量155千卡、脂肪14克、膳食纤维6.5克、维生素C12毫克、钾470毫克',
    '未成熟的牛油果可放在纸袋中与苹果一同催熟。',
    4,
    1452,
    5682,
    182
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    598,
    'AV1766986023907499072',
    'A级智利圣地亚哥首都大区培根 牛油果精品装',
    '精选优质，果形完整，新鲜直达，牛油果，营养丰富',
    '牛油果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0309dcc3-2bbb-4e5e-8427-29d9a7e09804.jpg',
    '来自智利马乌莱大区的牛油果牛油果，得益于独特的气候条件，牛油果品质特别优良。果肉饱满，口感细腻，风味独特。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    21.07,
    92,
    '斤',
    0.208,
    '富尔特牛油果，单果重150-200g',
    8,
    '智利马乌莱大区',
    '每100克含：能量165千卡、脂肪16克、膳食纤维7.5克、维生素C8毫克、钾500毫克',
    '成熟牛油果冷藏可保存3-5天。',
    4.2,
    1469,
    5705,
    211
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    599,
    'AV1766986024069405340',
    '一级澳大利亚西澳大利亚州格温 牛油果组合装',
    'A级果品，性价比高，日常食用，进口牛油果，健康脂肪',
    '牛油果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/802deb78-3640-49ec-8caa-b1cffd0bea54.jpg',
    '新西兰北地大区有机牛油果园的牛油果牛油果，自然成熟，不使用催熟剂。果肉细腻，油脂丰富，是健康的脂肪来源。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    21.3,
    93,
    '斤',
    0.21,
    '格温牛油果，单果重170-210g',
    10,
    '新西兰北地大区',
    '每100克含：能量150千卡、脂肪13.5克、膳食纤维6.0克、维生素C15毫克、钾460毫克',
    '切开的牛油果涂上柠檬汁防止氧化，用保鲜膜包裹冷藏。',
    4.2,
    1486,
    5728,
    240
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    600,
    'KW1766986024252380598',
    '优质泰国尖竹汶府红心 猕猴桃大果',
    '优质果源，新鲜采摘，家庭首选，奇异果，酸甜适中',
    '猕猴桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d720e57f-9050-4b4c-8507-807abdb575aa.jpg',
    '精选贵州遵义市核心产区的猕猴桃猕猴桃，经过严格筛选，确保每个猕猴桃都成熟适度。果肉饱满，甜酸适中，适合各年龄段人群。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    18.71,
    94,
    '斤',
    0.106,
    '金果，单果重80-100g',
    12,
    '贵州遵义市',
    '每100克含：能量60千卡、碳水化合物14.5克、维生素C93毫克、维生素K39微克、叶酸24微克',
    '切开的奇异果用保鲜膜包裹冷藏，当天食用完毕。',
    4.4,
    302,
    5751,
    269
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    601,
    'KW1766986024427888853',
    '精选辽宁丹东市绿果 猕猴桃',
    '一级品质，口感鲜美，营养丰富，绿果，清爽解腻',
    '猕猴桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1eb461e1-caae-4b8e-8fca-3faaac22217e.jpg',
    '产自菲律宾巴拉望岛的优质猕猴桃猕猴桃，生长在温带地区，现代农艺适宜，雨水充沛，有利于果实发育。果实椭圆形，果皮黄褐或绿褐，覆盖细密绒毛。果肉翠绿或金黄，肉质细腻，酸甜适口，带有独特的果香。富含维生素C、膳食纤维和多种抗氧化物质，维生素C含量是橙子的2-3倍，有助于增强免疫力、促进消化。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    18.9,
    95,
    '斤',
    0.107,
    '绿果，单果重70-90g',
    14,
    '菲律宾巴拉望岛',
    '每100克含：能量61千卡、碳水化合物14.7克、维生素C92毫克、维生素K40微克、叶酸25微克',
    '冷藏保存，最佳保存温度0-2°C。与苹果、香蕉分开存放，避免加速成熟。',
    4.4,
    319,
    5774,
    298
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    602,
    'KW1766986024601848411',
    '上等美国加利福尼亚州金果 猕猴桃特惠装',
    '精选优质，果形完整，新鲜直达，奇异果，酸甜适中',
    '猕猴桃',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/757400bb-9767-4767-894d-0c5b8354347c.jpg',
    '美国加利福尼亚州猕猴桃产区的猕猴桃猕猴桃，采用科学栽培种植技术，确保猕猴桃品质优良。果肉细腻，甜酸适中，营养价值高。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    19.1,
    96,
    '斤',
    0.108,
    '红心奇异果，单果重60-80g',
    13,
    '美国加利福尼亚州',
    '每100克含：能量59千卡、碳水化合物14.2克、维生素C95毫克、维生素K38微克、叶酸23微克',
    '未成熟奇异果室温下催熟，成熟后冷藏。',
    4.5,
    336,
    5797,
    327
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    603,
    'PG1766986024763146655',
    '优选江苏南京市突尼斯 石榴尝鲜装',
    'A级果品，性价比高，日常食用，突尼斯石榴，甜度高',
    '石榴',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/04e28493-60f1-42e2-b21f-e32a25f7e74d.jpg',
    '来自甘肃金昌市的石榴石榴，得益于独特的地理环境，石榴品质特别优良。籽粒大而饱满，汁液丰富，甜而不涩。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    22.21,
    97,
    '个',
    0.382,
    '泰山红石榴，单果重320-420g',
    25,
    '甘肃金昌市',
    '每100克含：能量86千卡、碳水化合物19.5克、维生素C8毫克、维生素K18微克、钾245毫克',
    '石榴籽剥出后应尽快食用，或冷藏不超过2天。',
    4.5,
    353,
    5820,
    356
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    604,
    'PG1766986024921536223',
    '精品云南文山州泰山红 石榴中果',
    '优质果源，新鲜采摘，家庭首选，石榴，籽粒饱满',
    '石榴',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0ec38045-97e5-4b35-b74e-f773abfadbeb.jpg',
    '福建厦门市有机石榴园的石榴石榴，自然生长，不使用化学农药。籽粒饱满，口感纯正，是健康的天然饮品原料。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    22.44,
    98,
    '个',
    0.385,
    '软籽石榴，单果重350-450g',
    18,
    '福建厦门市',
    '每100克含：能量78千卡、碳水化合物17.5克、维生素C14毫克、维生素K12微克、钾220毫克',
    '石榴皮厚实，有较好的保护作用。',
    4.5,
    370,
    5843,
    385
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    605,
    'MG1766986025087727831',
    'A级浙江湖州市贵妃 芒果礼盒装',
    '一级品质，口感鲜美，营养丰富，贵妃芒果，色泽金黄',
    '芒果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3cc71952-f383-42f1-8a91-f1b3272f676a.jpg',
    '精选吉林辽源市核心产区的芒果芒果，经过精心挑选，确保每个芒果都成熟适度。果肉饱满，香甜可口，适合制作各种甜品。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    22.67,
    69,
    '斤',
    0.333,
    '台农芒果，单果重200-300g',
    10,
    '吉林辽源市',
    '每100克含：能量59千卡、碳水化合物14.8克、维生素A52微克、维生素C37毫克、叶酸42微克',
    '切开的芒果用保鲜膜包裹冷藏，1-2天内食用完毕。',
    4,
    387,
    5866,
    414
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    606,
    'MG1766986025256558471',
    '一级海南三亚市凯特 芒果节日装',
    '精选优质，果形完整，新鲜直达，芒果，果香浓郁',
    '芒果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/84fbbd9d-3090-4d71-b73b-6b9d5f213866.jpg',
    '产自安徽合肥市的优质芒果芒果，生长在热带亚热带地区，有机种植充足，雨水充沛，有利于果实发育。果形优美饱满，果皮金黄带红晕，光滑亮丽。果肉橙黄细腻，纤维少，香甜浓郁，口感如奶油般顺滑。富含维生素A、维生素C和胡萝卜素，有助于保护视力、增强免疫力、美容养颜。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    22.9,
    70,
    '斤',
    0.336,
    '贵妃芒果，单果重250-350g',
    9,
    '安徽合肥市',
    '每100克含：能量60千卡、碳水化合物15克、维生素A54微克、维生素C36毫克、叶酸43微克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    4,
    404,
    5889,
    443
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    607,
    'AP1766986025408425752',
    '优质湖南衡阳市国光 苹果体验装',
    'A级果品，性价比高，日常食用，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b716469c-d929-445e-873b-31eee213e305.jpg',
    '河北唐山市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    13.03,
    101,
    '斤',
    0.226,
    '有机苹果，单果重190-230g',
    35,
    '河北唐山市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    4,
    421,
    5912,
    472
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    608,
    'AP1766986025585530357',
    '精选内蒙古呼和浩特市冰糖心 苹果小果',
    '优质果源，新鲜采摘，家庭首选，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c4f823a0-d040-4d2b-9135-f6031e4ff133.jpg',
    '来自河南新乡市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    13.16,
    102,
    '斤',
    0.228,
    '红富士，单果重180-220g',
    25,
    '河南新乡市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    4,
    438,
    5935,
    501
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    609,
    'AP1766986025729681365',
    '上等贵州安顺市秦冠 苹果家庭装',
    '一级品质，口感鲜美，营养丰富，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a7f8acc4-fed6-488e-bf68-ff1b1de5a601.jpg',
    '山东济宁市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    13.29,
    103,
    '斤',
    0.23,
    '冰糖心，单果重200-250g',
    30,
    '山东济宁市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4.2,
    455,
    5958,
    530
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    610,
    'AP1766986025897633881',
    '优选重庆涪陵区红富士 苹果商务装',
    '精选优质，果形完整，新鲜直达，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e44cd164-d35b-42ff-b04c-df89abab6f57.jpg',
    '精选辽宁阜新市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    13.42,
    104,
    '斤',
    0.17,
    '高原苹果，单果重170-210g',
    28,
    '辽宁阜新市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.2,
    472,
    5981,
    559
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    611,
    'SB1766986026049812240',
    '精品福建福州市甜查理 草莓试用装',
    'A级果品，性价比高，日常食用，红颜草莓，色泽鲜艳',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/70803a64-9de3-4117-aa79-1ff4c12d56b4.jpg',
    '产自黑龙江哈尔滨市的优质草莓草莓，生长在温室或大棚中，现代农艺可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    30.34,
    74,
    '盒',
    0.215,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '黑龙江哈尔滨市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    4.4,
    489,
    6004,
    588
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    612,
    'SB1766986026210424981',
    'A级安徽黄山市红颜 草莓单果',
    '优质果源，新鲜采摘，家庭首选，奶油草莓，香甜浓郁',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6a52e30f-8841-49c3-9914-d47010bc1194.jpg',
    '广西桂林市草莓基地的草莓草莓，采用科学栽培无土栽培技术，确保草莓品质优良。果形端正，甜度高，口感鲜美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    30.63,
    74,
    '盒',
    0.218,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '广西桂林市',
    '每100克含：能量30千卡、碳水化合物7.3克、维生素C62毫克、叶酸22微克、钾148毫克',
    '草莓极易腐烂，购买后应尽快食用。',
    4.4,
    506,
    6027,
    166
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    613,
    'SB1766986026354933132',
    '一级河南洛阳市章姬 草莓分享装',
    '一级品质，口感鲜美，营养丰富，红颜草莓，色泽鲜艳',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6d4a83d5-01ae-4314-a815-85020f7499ea.jpg',
    '来自山西晋城市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    30.92,
    75,
    '盒',
    0.22,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '山西晋城市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    4.5,
    523,
    6050,
    195
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    614,
    'SB1766986026512473763',
    '优质辽宁本溪市奶油 草莓礼品装',
    '精选优质，果形完整，新鲜直达，奶油草莓，香甜浓郁',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/56434428-5646-42d6-8b71-690c8ac9e5ad.jpg',
    '江苏扬州市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    31.21,
    76,
    '盒',
    0.222,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '江苏扬州市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    4.5,
    540,
    6073,
    224
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    615,
    'SB1766986026685444932',
    '精选广西防城港市白雪公主 草莓精品装',
    'A级果品，性价比高，日常食用，红颜草莓，色泽鲜艳',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b875b1ae-1230-4727-88c0-fdcec870aa32.jpg',
    '精选广东肇庆市核心产区的草莓草莓，经过人工逐颗挑选，确保每个草莓都完美无瑕。口感鲜美，甜度适中，适合直接食用。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    31.5,
    76,
    '盒',
    0.225,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '广东肇庆市',
    '每100克含：能量31千卡、碳水化合物7.5克、维生素C60毫克、叶酸23微克、钾150毫克',
    '清洗后的草莓需立即食用，不能保存。',
    4.5,
    557,
    6096,
    253
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    616,
    'SB1766986026842829640',
    '上等江苏无锡市法兰地 草莓组合装',
    '优质果源，新鲜采摘，家庭首选，奶油草莓，香甜浓郁',
    '草莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7432716c-13cd-46bb-9cf5-31a0221d3d4f.jpg',
    '产自云南昭通市的优质草莓草莓，生长在温室或大棚中，有机种植可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    31.79,
    77,
    '盒',
    0.228,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '云南昭通市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    4,
    574,
    6119,
    282
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    617,
    'LC1766986026996821949',
    '优选云南红河州黑叶 荔枝大果',
    '一级品质，口感鲜美，营养丰富，桂味荔枝，桂花香气',
    '荔枝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/dd5a1a0e-4122-45d8-984e-e73573b35541.jpg',
    '新疆阿克苏地区荔枝产区的荔枝荔枝，采用温室种植种植技术，确保荔枝品质优良。果肉饱满，汁水丰富，甜而不腻。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    29.61,
    78,
    '斤',
    0.46,
    '桂味荔枝，单果重15-20g',
    5,
    '新疆阿克苏地区',
    '每100克含：能量64千卡、碳水化合物16.0克、维生素C68毫克、维生素B6 0.12毫克、钾165毫克',
    '荔枝带枝叶保存时间更长。',
    4,
    591,
    6142,
    311
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    618,
    'LC1766986027154705784',
    '精品浙江嘉兴市糯米糍 荔枝',
    '精选优质，果形完整，新鲜直达，荔枝，晶莹剔透',
    '荔枝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/76e7dc14-a3e8-4b27-b8bb-a55ad0fe3139.jpg',
    '来自浙江台州市的荔枝荔枝，得益于独特的气候条件，荔枝风味特别。果肉晶莹，甜度高，香气浓郁。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    29.94,
    78,
    '斤',
    0.465,
    '糯米糍荔枝，单果重18-22g',
    6,
    '浙江台州市',
    '每100克含：能量68千卡、碳水化合物17.0克、维生素C74毫克、维生素B6 0.09毫克、钾175毫克',
    '冷藏前不要清洗，保持果皮干燥。',
    4,
    608,
    6165,
    340
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    619,
    'LC1766986027340271682',
    'A级海南东方市桂味 荔枝特惠装',
    'A级果品，性价比高，日常食用，桂味荔枝，桂花香气',
    '荔枝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6edad02b-491a-45fe-9d4b-c74ccdbc1cce.jpg',
    '宁夏石嘴山市有机荔枝园的荔枝荔枝，自然生长，不使用化学农药。果肉饱满，口感纯正，是夏季的时令佳果。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    30.27,
    79,
    '斤',
    0.47,
    '黑叶荔枝，单果重16-19g',
    7,
    '宁夏石嘴山市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素C65毫克、维生素B6 0.15毫克、钾160毫克',
    '荔枝容易失水，需密封保存。',
    4,
    625,
    6188,
    369
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    620,
    'LC1766986027493951010',
    '一级湖南湘潭市妃子笑 荔枝尝鲜装',
    '优质果源，新鲜采摘，家庭首选，荔枝，晶莹剔透',
    '荔枝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a37166c4-5f0c-4701-9402-a6af5a87541a.jpg',
    '精选海南儋州市核心产区的荔枝荔枝，经过严格筛选，确保每颗荔枝都新鲜饱满。果肉晶莹，甜度高，品质上乘。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    30.6,
    80,
    '斤',
    0.475,
    '妃子笑荔枝，单果重20-25g',
    4,
    '海南儋州市',
    '每100克含：能量65千卡、碳水化合物16.2克、维生素C70毫克、维生素B6 0.11毫克、钾168毫克',
    '冷冻保存可延长至1个月，解冻后口感稍差。',
    4.2,
    642,
    6211,
    398
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    621,
    'LC1766986027648251268',
    '优质内蒙古赤峰市三月红 荔枝中果',
    '一级品质，口感鲜美，营养丰富，桂味荔枝，桂花香气',
    '荔枝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/495d691f-bd90-44a8-8af1-433a00832f69.jpg',
    '产自江西赣州市的优质荔枝荔枝，生长在亚热带地区，现代农艺充足，雨水充沛，有利于果实发育。果实心形或圆形，果皮红艳亮丽，果肉晶莹剔透如白玉。果肉厚实多汁，甜度高，带有独特的荔枝香气。富含维生素C、葡萄糖和多种氨基酸，有助于补充能量、美容养颜、增强免疫力。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    30.93,
    80,
    '斤',
    0.48,
    '桂味荔枝，单果重15-20g',
    5,
    '江西赣州市',
    '每100克含：能量66千卡、碳水化合物16.5克、维生素C71毫克、维生素B6 0.1毫克、钾171毫克',
    '冷藏保存，用保鲜袋包装防止水分流失。最佳保存温度2-5°C，5天内食用完毕。',
    4.2,
    659,
    6234,
    427
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    622,
    'PP1766986027797477599',
    '精选贵州黔西南州牛奶 菠萝礼盒装',
    '精选优质，果形完整，新鲜直达，菠萝，香甜不涩',
    '菠萝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d0dadef9-f5b1-4432-ab91-d56aff912729.jpg',
    '湖南湘潭市菠萝产区的菠萝菠萝，采用科学栽培种植技术，确保菠萝品质优良。果肉细腻，甜度高，香气浓郁。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    17.95,
    116,
    '个',
    1.164,
    '牛奶菠萝，单果重0.8-1.2kg',
    8,
    '湖南湘潭市',
    '每100克含：能量48千卡、碳水化合物12.7克、维生素C45毫克、锰0.85毫克、蛋白酶92单位',
    '完整菠萝室温下可保存3-5天。',
    4.4,
    676,
    6257,
    456
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    623,
    'PP1766986027952967129',
    '上等重庆万州区香水 菠萝节日装',
    'A级果品，性价比高，日常食用，牛奶菠萝，奶香十足',
    '菠萝',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b4636155-bf23-4f80-9c51-52686960f36e.jpg',
    '来自陕西汉中市的菠萝菠萝，得益于充足的光照，菠萝品质特别优良。果肉饱满，汁液丰富，适合直接食用。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    18.14,
    117,
    '个',
    1.176,
    '香水菠萝，单果重1.3-1.7kg',
    10,
    '陕西汉中市',
    '每100克含：能量52千卡、碳水化合物13.5克、维生素C51毫克、锰0.95毫克、蛋白酶86单位',
    '切开的菠萝用保鲜膜包裹，冷藏不超过48小时。',
    4.4,
    693,
    6280,
    485
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    624,
    'GP1766986028099748713',
    '优选福建漳州市阳光玫瑰 葡萄体验装',
    '优质果源，新鲜采摘，家庭首选，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/096087c4-14aa-41ef-a63e-5a380298a322.jpg',
    '内蒙古鄂尔多斯市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    19.3,
    83,
    '盒',
    0.495,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '内蒙古鄂尔多斯市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    4.5,
    710,
    6303,
    514
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    625,
    'GP1766986028288676895',
    '精品安徽安庆市夏黑 葡萄小果',
    '一级品质，口感鲜美，营养丰富，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/46086512-fbd6-49fa-adee-5c26fca6b152.jpg',
    '精选四川南充市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    19.5,
    83,
    '盒',
    0.5,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '四川南充市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    4.5,
    727,
    6326,
    543
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    626,
    'GP1766986028448485317',
    'A级河南郑州市巨峰 葡萄家庭装',
    '精选优质，果形完整，新鲜直达，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3d9a8bbd-b7d2-4299-a063-f138f251e224.jpg',
    '产自贵州贵阳市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    19.7,
    84,
    '盒',
    0.505,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '贵州贵阳市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    4.5,
    744,
    6349,
    572
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    627,
    'GP1766986028610576661',
    '一级辽宁抚顺市红提 葡萄商务装',
    'A级果品，性价比高，日常食用，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a70b4ab0-e6a6-41d4-9ade-5c3fdc7fc159.jpg',
    '湖北襄阳市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    19.9,
    56,
    '盒',
    0.51,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '湖北襄阳市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    4,
    761,
    6372,
    150
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    628,
    'GP1766986028774770551',
    '优质广西钦州市马奶子 葡萄试用装',
    '优质果源，新鲜采摘，家庭首选，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0a8f4ed4-79db-464a-a81b-4b5713793ac8.jpg',
    '来自重庆江北区的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    20.1,
    57,
    '盒',
    0.515,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '重庆江北区',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    4,
    778,
    6395,
    179
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    629,
    'BB1766986028947303897',
    '精选菲律宾棉兰老岛半高丛 蓝莓单果',
    '一级品质，口感鲜美，营养丰富，南高丛蓝莓，果粒大',
    '蓝莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c9881e7a-e2a0-4928-878c-507b3d24cfcf.jpg',
    '越南隆安省有机蓝莓园的蓝莓蓝莓，自然生长，不使用化学农药。果粒饱满，口感纯正，是超级健康水果。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    49.88,
    57,
    '盒',
    0.13,
    '北高丛蓝莓，果粒直径12-16mm，单盒125g',
    7,
    '越南隆安省',
    '每100克含：能量53千卡、碳水化合物13.5克、维生素C11.8毫克、花青素180毫克、锰0.25毫克',
    '单层摆放，保持通风。',
    4,
    795,
    6418,
    208
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    630,
    'BB1766986029091989864',
    '上等云南大理州矮丛 蓝莓分享装',
    '精选优质，果形完整，新鲜直达，蓝莓，果实饱满',
    '蓝莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/086b87ed-e978-4d40-9715-a9b82fb5f455.jpg',
    '精选智利圣地亚哥首都大区核心产区的蓝莓蓝莓，经过人工逐粒挑选，确保每颗蓝莓都完美无瑕。果粒饱满，甜酸适中，适合直接食用或制作甜品。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    50.37,
    58,
    '盒',
    0.131,
    '南高丛蓝莓，果粒直径16-20mm，单盒125g',
    8,
    '智利圣地亚哥首都大区',
    '每100克含：能量56千卡、碳水化合物14.2克、维生素C10.1毫克、花青素168毫克、锰0.29毫克',
    '冷冻保存可延长至6个月，适合制作冰沙。',
    4,
    812,
    6441,
    237
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    631,
    'BB1766986029248824940',
    '优选浙江金华市北高丛 蓝莓礼品装',
    'A级果品，性价比高，日常食用，南高丛蓝莓，果粒大',
    '蓝莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e79c738b-22ed-4496-b369-82feead15703.jpg',
    '产自新西兰北地大区的优质蓝莓蓝莓，生长在酸性土壤中，现代农艺适宜，昼夜温差大，有利于花青素积累。果实圆球形，果皮深蓝带白霜，美观诱人。果肉细腻，酸甜可口，皮薄无籽，带有淡淡的清香。富含花青素、维生素C和多种抗氧化物质，花青素含量极高，有助于保护视力、改善记忆力、延缓衰老。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    50.86,
    59,
    '盒',
    0.132,
    '有机蓝莓，果粒直径13-17mm，单盒125g',
    10,
    '新西兰北地大区',
    '每100克含：能量57千卡、碳水化合物14.5克、维生素C9.7毫克、花青素163毫克、锰0.3毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，7天内食用完毕。',
    4.2,
    829,
    6464,
    266
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    632,
    'BB1766986029403380292',
    '精品海南儋州市南高丛 蓝莓精品装',
    '优质果源，新鲜采摘，家庭首选，蓝莓，果实饱满',
    '蓝莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/21179443-ef8b-4c70-8ef8-15b1d4d2a5b3.jpg',
    '安徽蚌埠市蓝莓产区的蓝莓蓝莓，采用科学栽培种植技术，确保蓝莓品质优良。果粒饱满均匀，甜酸适中，营养价值高。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    51.34,
    59,
    '盒',
    0.134,
    '蓝莓，果粒直径14-18mm，单盒125g',
    6,
    '安徽蚌埠市',
    '每100克含：能量55千卡、碳水化合物14.0克、维生素C10.5毫克、花青素170毫克、锰0.28毫克',
    '蓝莓表面有天然果粉，不要清洗，有助于保鲜。',
    4.2,
    846,
    6487,
    295
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    633,
    'BB1766986029558249299',
    'A级越南朔庄省兔眼 蓝莓组合装',
    '一级品质，口感鲜美，营养丰富，南高丛蓝莓，果粒大',
    '蓝莓',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0068db16-7a1c-4d07-83c0-65d1d4471b29.jpg',
    '来自河北邯郸市的蓝莓蓝莓，得益于独特的气候条件，蓝莓品质特别优良。果粒大而饱满，风味浓郁，抗氧化能力强。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    51.83,
    60,
    '盒',
    0.135,
    '北高丛蓝莓，果粒直径12-16mm，单盒125g',
    7,
    '河北邯郸市',
    '每100克含：能量59千卡、碳水化合物15.0克、维生素C8.9毫克、花青素155毫克、锰0.32毫克',
    '冷藏前检查并去除腐烂的蓝莓。',
    4.4,
    863,
    6510,
    324
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    634,
    'WM1766986029762428530',
    '一级内蒙古呼伦贝尔市特小凤 西瓜大果',
    '精选优质，果形完整，新鲜直达，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/09b7ef06-c2cc-4bdb-b5e6-b3ae88459ac1.jpg',
    '河南濮阳市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    6.31,
    87,
    '个',
    5.45,
    '无籽瓜，单果重5-7kg',
    12,
    '河南濮阳市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    4.4,
    880,
    6533,
    353
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    635,
    'WM1766986029944972679',
    '优质贵州贵阳市黄瓤瓜 西瓜',
    'A级果品，性价比高，日常食用，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/118a95ba-03bf-419a-82a2-e415e1554c20.jpg',
    '精选山东日照市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.37,
    88,
    '个',
    5.5,
    '黄瓤瓜，单果重2-3kg',
    16,
    '山东日照市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    4.5,
    897,
    6556,
    382
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    636,
    'WM1766986030127538289',
    '精选重庆重庆市无籽瓜 西瓜特惠装',
    '优质果源，新鲜采摘，家庭首选，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a07e36ae-d12b-4583-8163-b5504644a499.jpg',
    '产自辽宁大连市的优质西瓜西瓜，生长在沙质土壤中，有机种植充足，昼夜温差大，有利于糖分积累。瓜形圆整端正，瓜纹清晰美观，瓜皮薄而坚韧。瓜瓤鲜红多汁，肉质细腻，甜度高，水分足。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    6.43,
    89,
    '个',
    5.55,
    '麒麟瓜，单果重4-6kg',
    10,
    '辽宁大连市',
    '每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克',
    '完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。',
    4.5,
    914,
    6579,
    411
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    637,
    'WM1766986030310675862',
    '上等福建南平市黑美人 西瓜尝鲜装',
    '一级品质，口感鲜美，营养丰富，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/67d949e8-5942-4e81-a602-492bbff60295.jpg',
    '黑龙江鸡西市西瓜产区的西瓜西瓜，采用温室种植栽培技术，确保每一个西瓜都达到优质标准。瓜瓤鲜红，籽少肉多，口感清爽甜美。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.49,
    90,
    '个',
    5.6,
    '黑美人，单果重3-5kg',
    14,
    '黑龙江鸡西市',
    '每100克含：能量28千卡、碳水化合物7.2克、番茄红素4.0毫克、维生素C10毫克、瓜氨酸0.6克',
    '未切开的西瓜可放在阴凉通风处保存7-10天。',
    4.5,
    931,
    6602,
    440
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    638,
    'WM1766986030479421553',
    '优选安徽铜陵市麒麟瓜 西瓜中果',
    '精选优质，果形完整，新鲜直达，麒麟瓜，皮薄汁多',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b7d9523c-38b5-46b3-9780-174e4518ab1a.jpg',
    '来自广西玉林市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    5.31,
    91,
    '个',
    5.65,
    '无籽瓜，单果重5-7kg',
    12,
    '广西玉林市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4,
    948,
    6625,
    469
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    639,
    'BN1766986030649913556',
    '精品河南三门峡市芭蕉 香蕉礼盒装',
    'A级果品，性价比高，日常食用，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6740919e-3c14-4f64-9bcb-6ed21f7fa779.jpg',
    '来自山西晋中市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    7.19,
    64,
    '斤',
    0.171,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '山西晋中市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    4,
    965,
    6648,
    498
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    640,
    'BN1766986030795688779',
    'A级辽宁鞍山市牛奶蕉 香蕉节日装',
    '优质果源，新鲜采摘，家庭首选，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/50950c18-5a7f-45c7-89a9-5b5aad82037b.jpg',
    '江苏淮安市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    7.27,
    65,
    '斤',
    0.172,
    '进口蕉，单把重1.5-2kg',
    5,
    '江苏淮安市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    4,
    982,
    6671,
    527
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    641,
    'BN1766986030968443084',
    '一级广西梧州市皇帝蕉 香蕉体验装',
    '一级品质，口感鲜美，营养丰富，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0c17443b-4fc6-470c-9e6d-c840b9f15cae.jpg',
    '产自广东茂名市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    7.35,
    66,
    '斤',
    0.128,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '广东茂名市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4,
    999,
    6694,
    556
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    642,
    'BN1766986031130157156',
    '优质江苏淮安市小米蕉 香蕉小果',
    '精选优质，果形完整，新鲜直达，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/20978856-734e-4772-a588-985c94a60b36.jpg',
    '云南大理州进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    7.43,
    66,
    '斤',
    0.129,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '云南大理州',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4.2,
    1016,
    6717,
    585
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    643,
    'AP1766986031296130857',
    '家庭装云南昆明市冰糖心 苹果家庭装',
    '促销装，轻微瑕疵，口感不变，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2fc8bff0-a135-439c-997d-a29f708b0b65.jpg',
    '来自新疆昌吉州的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.94,
    146,
    '斤',
    0.174,
    '有机苹果，单果重190-230g',
    35,
    '新疆昌吉州',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    3.2,
    267,
    1237,
    64
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    644,
    'AP1766986031449484640',
    '次级浙江台州市秦冠 苹果商务装',
    '实惠装，略有瑕疵，不影响食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4446a78b-d29c-4de7-a989-361011b5d237.jpg',
    '浙江嘉兴市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.97,
    147,
    '斤',
    0.176,
    '红富士，单果重180-220g',
    25,
    '浙江嘉兴市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    3.4,
    284,
    1260,
    93
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    645,
    'AP1766986031596488089',
    '处理海南澄迈县红富士 苹果试用装',
    '家庭装，性价比高，适合加工，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9a6bb9ae-669d-40fc-9713-a393ff22115a.jpg',
    '精选宁夏固原市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    4.01,
    148,
    '斤',
    0.178,
    '冰糖心，单果重200-250g',
    30,
    '宁夏固原市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    3.4,
    301,
    1283,
    122
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    646,
    'AP1766986031759203631',
    '特价湖南长沙市黄元帅 苹果单果',
    '处理果品，价格实惠，即时食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3e3cb0c3-5289-4b77-8077-13b1922dbf94.jpg',
    '产自海南三亚市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    4.06,
    149,
    '斤',
    0.18,
    '高原苹果，单果重170-210g',
    28,
    '海南三亚市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3.5,
    318,
    1306,
    151
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    647,
    'AP1766986031919957824',
    '促销内蒙古呼和浩特市嘎啦 苹果分享装',
    '促销装，轻微瑕疵，口感不变，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0ffb27d1-d4a6-4886-a57c-c5acde5399eb.jpg',
    '江西九江市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    4.1,
    150,
    '斤',
    0.182,
    '有机苹果，单果重190-230g',
    35,
    '江西九江市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    3.5,
    335,
    1329,
    180
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    648,
    'AP1766986032096409463',
    '实惠贵州安顺市阿克苏 苹果礼品装',
    '实惠装，略有瑕疵，不影响食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b1cadf79-c515-4ac2-8208-7c5178b20b34.jpg',
    '来自湖南邵阳市的苹果苹果，得益于当地独特的地理环境和气候条件，苹果品质卓越。果皮薄而光滑，果肉细腻，汁液丰富，口感清爽。富含抗氧化物质，有助于增强免疫力。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    4.14,
    151,
    '斤',
    0.184,
    '红富士，单果重180-220g',
    25,
    '湖南邵阳市',
    '每100克含：能量54千卡、碳水化合物14克、膳食纤维2.6克、维生素C6毫克、钾125毫克',
    '未食用前请勿清洗，冷藏保存效果更佳，可保鲜一个月。',
    3.5,
    352,
    1352,
    38
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    649,
    'AP1766986032242928957',
    '家庭装重庆綦江区国光 苹果精品装',
    '家庭装，性价比高，适合加工，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/25510690-74cb-4a91-b49a-6d6ce496fe6f.jpg',
    '陕西安康市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    4.18,
    152,
    '斤',
    0.186,
    '冰糖心，单果重200-250g',
    30,
    '陕西安康市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    3,
    369,
    1375,
    67
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    650,
    'AP1766986032415927415',
    '次级福建福州市冰糖心 苹果组合装',
    '处理果品，价格实惠，即时食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b28abc1e-dc92-4bc3-b211-2ee1e4abf207.jpg',
    '精选内蒙古赤峰市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    4.22,
    153,
    '斤',
    0.188,
    '高原苹果，单果重170-210g',
    28,
    '内蒙古赤峰市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    3,
    386,
    1398,
    96
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    651,
    'AP1766986032579413674',
    '处理安徽淮北市秦冠 苹果大果',
    '促销装，轻微瑕疵，口感不变，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1910a1f4-97b1-426d-bd33-717af0a6e221.jpg',
    '产自四川盐源县的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    4.27,
    154,
    '斤',
    0.19,
    '有机苹果，单果重190-230g',
    35,
    '四川盐源县',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3,
    52,
    1421,
    125
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    652,
    'AP1766986032739973130',
    '特价河南漯河市红富士 苹果',
    '实惠装，略有瑕疵，不影响食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7030e8dd-524f-49e2-8b8c-6fda7bacd9ae.jpg',
    '贵州黔东南州的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    4.31,
    155,
    '斤',
    0.192,
    '红富士，单果重180-220g',
    25,
    '贵州黔东南州',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    3,
    69,
    1444,
    154
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    653,
    'BN1766986032948762320',
    '促销辽宁沈阳市皇帝蕉 香蕉特惠装',
    '家庭装，性价比高，适合加工，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e50ca7c4-c283-4f8d-b47c-a2632668c486.jpg',
    '湖北黄冈市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.08,
    109,
    '斤',
    0.146,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '湖北黄冈市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.2,
    86,
    1467,
    183
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    654,
    'BN1766986033147264189',
    '实惠广西玉林市小米蕉 香蕉尝鲜装',
    '处理果品，价格实惠，即时食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3d766a13-25a5-47df-94a6-42118f8569f0.jpg',
    '来自重庆九龙坡区热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.11,
    110,
    '斤',
    0.147,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '重庆九龙坡区',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    3.2,
    103,
    1490,
    41
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    655,
    'BN1766986033346510178',
    '家庭装江苏盐城市芝麻蕉 香蕉中果',
    '促销装，轻微瑕疵，口感不变，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/14e33841-546d-46c8-aa51-6968321c3108.jpg',
    '甘肃定西市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.14,
    111,
    '斤',
    0.148,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '甘肃定西市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    3.4,
    120,
    1513,
    70
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    656,
    'BN1766986033561203205',
    '次级云南昭通市进口蕉 香蕉礼盒装',
    '实惠装，略有瑕疵，不影响食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5829c066-8f9d-4670-8d7f-f799db2ee68d.jpg',
    '产自福建南平市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.17,
    111,
    '斤',
    0.15,
    '进口蕉，单把重1.5-2kg',
    5,
    '福建南平市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    3.4,
    137,
    1536,
    99
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    657,
    'BN1766986033769307203',
    '处理浙江绍兴市芭蕉 香蕉节日装',
    '家庭装，性价比高，适合加工，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/473cd417-0cfe-4bda-bcef-2dee71d528f5.jpg',
    '吉林延边州进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.2,
    112,
    '斤',
    0.152,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '吉林延边州',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3.5,
    154,
    1559,
    128
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    658,
    'BN1766986033966871847',
    '特价海南乐东县牛奶蕉 香蕉体验装',
    '处理果品，价格实惠，即时食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/43263e60-4971-4059-8f64-303efe25d8ee.jpg',
    '安徽马鞍山市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.23,
    113,
    '斤',
    0.153,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '安徽马鞍山市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.5,
    171,
    1582,
    157
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    659,
    'BN1766986034194273196',
    '促销湖南郴州市皇帝蕉 香蕉小果',
    '促销装，轻微瑕疵，口感不变，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ae7a08b5-5e28-4de1-ae59-77ca6811a196.jpg',
    '来自河北张家口市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    2.65,
    113,
    '斤',
    0.154,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '河北张家口市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    3.5,
    188,
    1605,
    186
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    660,
    'BN1766986034376951006',
    '实惠内蒙古赤峰市小米蕉 香蕉家庭装',
    '实惠装，略有瑕疵，不影响食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/adf9fdee-f2b7-4020-aaa7-8d5f4f63e6e7.jpg',
    '河南漯河市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    2.68,
    114,
    '斤',
    0.156,
    '进口蕉，单把重1.5-2kg',
    5,
    '河南漯河市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    3,
    205,
    1628,
    44
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    661,
    'BN1766986034580767245',
    '家庭装贵州黔西南州芝麻蕉 香蕉商务装',
    '家庭装，性价比高，适合加工，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2e1bb7fa-331d-40fe-ada8-c6e80db3319c.jpg',
    '产自山东烟台市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    2.71,
    115,
    '斤',
    0.158,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '山东烟台市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    3,
    222,
    1651,
    73
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    662,
    'BN1766986034780919601',
    '次级重庆北碚区进口蕉 香蕉试用装',
    '处理果品，价格实惠，即时食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e71bdf46-7506-4e9b-b491-d228c618061d.jpg',
    '辽宁鞍山市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    2.74,
    115,
    '斤',
    0.159,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '辽宁鞍山市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3,
    239,
    1674,
    102
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    663,
    'GP1766986034949487692',
    '处理福建漳州市红提 葡萄单果',
    '促销装，轻微瑕疵，口感不变，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9f91354c-ed4b-4670-880a-8d36c853710a.jpg',
    '来自黑龙江双鸭山市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    6.15,
    116,
    '盒',
    0.535,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '黑龙江双鸭山市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    3,
    256,
    1697,
    131
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    664,
    'GP1766986035106123519',
    '特价安徽马鞍山市马奶子 葡萄分享装',
    '实惠装，略有瑕疵，不影响食用，巨峰葡萄，酸甜可口',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/00834e11-e9ff-4e85-8aea-d72864ce97f0.jpg',
    '广西钦州市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    6.22,
    117,
    '盒',
    0.54,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '广西钦州市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    3.2,
    273,
    1720,
    160
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    665,
    'GP1766986035263626526',
    '促销河南许昌市玫瑰香 葡萄礼品装',
    '家庭装，性价比高，适合加工，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b7ddba23-eb8e-4334-8d99-7f0b169aaad4.jpg',
    '精选山西忻州市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    6.28,
    118,
    '盒',
    0.545,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '山西忻州市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3.2,
    290,
    1743,
    189
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    666,
    'GP1766986035452164076',
    '实惠辽宁大连市阳光玫瑰 葡萄精品装',
    '处理果品，价格实惠，即时食用，巨峰葡萄，酸甜可口',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9d0f174b-a6ed-49cd-8870-c27d6e72cd6c.jpg',
    '产自江苏无锡市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    6.34,
    118,
    '盒',
    0.55,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '江苏无锡市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    3.4,
    307,
    1766,
    47
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    667,
    'GP1766986035643388891',
    '家庭装广西柳州市夏黑 葡萄组合装',
    '促销装，轻微瑕疵，口感不变，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/15429cc7-44a5-4fbb-a5de-0ce5f90d49d4.jpg',
    '广东深圳市葡萄产区的葡萄葡萄，采用温室种植栽培技术，严格控制产量确保品质。每一串葡萄都经过精心修整，果粒大小均匀，甜度适中。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    6.41,
    119,
    '盒',
    0.555,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '广东深圳市',
    '每100克含：能量72千卡、碳水化合物19克、维生素C12毫克、白藜芦醇0.8-2.5毫克、钾200毫克',
    '不要清洗后保存，用有孔的保鲜袋包装冷藏。',
    3.4,
    324,
    1789,
    76
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    668,
    'OG1766986035827452275',
    '次级江苏扬州市脐橙 橙子大果',
    '实惠装，略有瑕疵，不影响食用，脐橙，鲜甜多汁',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2d4df20c-c74e-4b3f-93fb-41c4549f1d66.jpg',
    '来自云南文山州的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.5,
    130,
    '斤',
    0.202,
    '脐橙，单果重200-250g',
    18,
    '云南文山州',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    3.5,
    341,
    1812,
    105
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    669,
    'OG1766986035993555948',
    '处理云南曲靖市蜜橙 橙子',
    '家庭装，性价比高，适合加工，冰糖橙，甜而不腻',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2b433a8e-3d78-4a07-93f5-90d2dace2e1c.jpg',
    '新疆伊犁州有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.54,
    131,
    '斤',
    0.203,
    '血橙，单果重180-220g',
    21,
    '新疆伊犁州',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    3.5,
    358,
    1835,
    134
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    670,
    'OG1766986036169212314',
    '特价浙江温州市纽荷尔 橙子特惠装',
    '处理果品，价格实惠，即时食用，脐橙，鲜甜多汁',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/35bd26fe-cd00-4326-934a-14273a1b8c67.jpg',
    '精选浙江衢州市高海拔地区的橙子橙子，生长周期长，营养积累充分。果皮薄而光滑，果肉脆嫩，甜度高，适合榨汁和直接食用。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.58,
    132,
    '斤',
    0.205,
    '冰糖橙，单果重150-200g',
    20,
    '浙江衢州市',
    '每100克含：能量46千卡、碳水化合物11.5克、维生素C55毫克、膳食纤维2.3克、钾175毫克',
    '避免与有异味的水果一同存放，以免串味。',
    3.5,
    375,
    1858,
    163
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    671,
    'OG1766986036325486609',
    '促销海南陵水县夏橙 橙子尝鲜装',
    '促销装，轻微瑕疵，口感不变，冰糖橙，甜而不腻',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9b58fbb5-fa84-4fb2-bdfb-4d07fd7cb87b.jpg',
    '产自宁夏银川市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.61,
    133,
    '斤',
    0.207,
    '蜜橙，单果重190-240g',
    25,
    '宁夏银川市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    3,
    392,
    1881,
    192
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    672,
    'OG1766986036483847174',
    '实惠湖南益阳市冰糖橙 橙子中果',
    '实惠装，略有瑕疵，不影响食用，脐橙，鲜甜多汁',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8f5243f5-9762-4553-90fd-79314b198774.jpg',
    '海南文昌市的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.65,
    134,
    '斤',
    0.153,
    '脐橙，单果重200-250g',
    18,
    '海南文昌市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    3,
    58,
    1904,
    50
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    673,
    'OG1766986036637447409',
    '家庭装内蒙古呼伦贝尔市血橙 橙子礼盒装',
    '家庭装，性价比高，适合加工，冰糖橙，甜而不腻',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cf627fb0-de3b-43bf-aef0-a9f755fcf158.jpg',
    '来自江西抚州市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.68,
    135,
    '斤',
    0.155,
    '血橙，单果重180-220g',
    21,
    '江西抚州市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    3,
    75,
    1927,
    79
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    674,
    'WM1766986036804810817',
    '次级贵州贵阳市麒麟瓜 西瓜节日装',
    '处理果品，价格实惠，即时食用，麒麟瓜，皮薄汁多',
    '西瓜',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2938e9ed-5a2e-4cc7-9910-1f02ec1f40cc.jpg',
    '湖南常德市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    2.46,
    136,
    '个',
    4.35,
    '无籽瓜，单果重5-7kg',
    12,
    '湖南常德市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    3,
    92,
    1950,
    108
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    675,
    'PS1766986036972839911',
    '处理重庆南岸区镜面柿 柿子体验装',
    '促销装，轻微瑕疵，口感不变，甜柿，甜而不涩',
    '柿子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/019a6a2b-9a18-4a5e-8542-348bc4489459.jpg',
    '精选陕西铜川市核心产区的柿子柿子，经过严格筛选，确保每个柿子都成熟适度。果肉饱满，甜度高，适合直接食用。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.75,
    137,
    '斤',
    0.132,
    '镜面柿，单果重100-140g',
    10,
    '陕西铜川市',
    '每100克含：能量69千卡、碳水化合物18.3克、维生素A80微克、维生素C7.8毫克、锰0.39毫克',
    '避免与苹果、香蕉等催熟水果一同存放。',
    3.2,
    109,
    1973,
    137
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    676,
    'PC1766986037131430053',
    '特价福建南平市毛桃 桃子小果',
    '实惠装，略有瑕疵，不影响食用，水蜜桃，汁水丰富',
    '桃子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a151a066-582a-4dc7-99e7-3264f0ac3a27.jpg',
    '产自内蒙古包头市的优质桃子桃子，生长在阳光充足、排水良好的果园，有机种植适宜，果实自然成熟。果形圆润饱满，果面覆盖细密绒毛，色泽粉红娇艳。果肉乳白细腻，汁水丰富，甜度高，带有浓郁的桃香。富含维生素C、果胶和铁元素，有助于美容养颜、补血益气。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    5.07,
    97,
    '斤',
    0.16,
    '水蜜桃，单果重180-220g',
    4,
    '内蒙古包头市',
    '每100克含：能量39千卡、碳水化合物9.5克、维生素C6.6毫克、钾190毫克、铁0.3毫克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。最佳保存温度0-5°C。',
    3.2,
    126,
    1996,
    166
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    677,
    'PC1766986037295983535',
    '促销安徽淮南市黄桃 桃子家庭装',
    '家庭装，性价比高，适合加工，黄桃，果肉金黄',
    '桃子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/714798ce-4f27-474a-923e-b67cd423729b.jpg',
    '四川凉山州桃子产区的桃子桃子，采用温室种植栽培管理，确保桃子品质上乘。果肉柔软多汁，甜而不腻，是夏季的美味享受。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    5.12,
    97,
    '斤',
    0.162,
    '油桃，单果重150-180g',
    5,
    '四川凉山州',
    '每100克含：能量37千卡、碳水化合物9.0克、维生素C7.0毫克、钾185毫克、铁0.25毫克',
    '桃子怕压，应单层摆放，避免堆叠。',
    3.4,
    143,
    2019,
    195
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    678,
    'PR1766986037469570130',
    '实惠河南濮阳市鸭梨 梨商务装',
    '处理果品，价格实惠，即时食用，香梨，细腻无渣',
    '梨',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4664bc93-fd88-4caa-a342-0106cd23478f.jpg',
    '来自贵州铜仁市的梨梨，得益于独特的地理环境，梨的品质特别优良。果肉清脆，汁液甘甜，是秋季的时令佳果。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.86,
    140,
    '斤',
    0.228,
    '鸭梨，单果重200-300g',
    20,
    '贵州铜仁市',
    '每100克含：能量44千卡、碳水化合物11.0克、膳食纤维3.3克、维生素C3毫克、钾120毫克',
    '冷藏可保存2-3周，常温下可保存1周左右。',
    3.4,
    160,
    2042,
    53
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    679,
    'PR1766986037638756816',
    '家庭装辽宁辽阳市雪花梨 梨试用装',
    '促销装，轻微瑕疵，口感不变，鸭梨，汁多味甜',
    '梨',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/62b9e7e7-49cb-4beb-a89e-e39aafc79ed4.jpg',
    '湖北十堰市有机梨园的梨梨，自然生长，不使用化学农药。果皮光滑，果肉洁白，口感纯正自然。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.89,
    141,
    '斤',
    0.23,
    '丰水梨，单果重300-400g',
    25,
    '湖北十堰市',
    '每100克含：能量38千卡、碳水化合物9.8克、膳食纤维2.7克、维生素C6毫克、钾105毫克',
    '梨皮薄易损，小心轻放，避免磕碰。',
    3.5,
    177,
    2065,
    82
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    680,
    'CC1766986037813558013',
    '次级泰国尖竹汶府糯米椰 椰子单果',
    '实惠装，略有瑕疵，不影响食用，椰子，椰香浓郁',
    '椰子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c4bb8f57-f565-4e3f-b859-63174c2d3647.jpg',
    '精选泰国尖竹汶府核心产区的椰子椰子，经过专业挑选，确保每个椰子都新鲜饱满。椰汁清甜，椰肉香脆，适合直接饮用。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    5.35,
    142,
    '个',
    1.395,
    '香水椰，单果重1.3-1.8kg',
    12,
    '泰国尖竹汶府',
    '每100克含：能量352千卡、脂肪32.5克、碳水化合物14.8克、膳食纤维8.8克、锰1.45毫克',
    '椰子不宜冷冻，会影响口感。',
    3.5,
    194,
    2088,
    111
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    681,
    'DR1766986037963602930',
    '处理越南朔庄省甲仑 榴莲分享装',
    '家庭装，性价比高，适合加工，干尧榴莲，香味独特',
    '榴莲',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/f10c8665-99a2-48c8-9501-ab43fb0f7fd0.jpg',
    '产自甘肃静宁县的优质榴莲榴莲，生长在热带雨林气候中，现代农艺充足，雨水充沛，有利于果实发育。果形饱满端正，果刺粗大均匀，果壳青黄自然。果肉金黄细腻，质地绵密，味道浓郁香甜，口感如奶油般顺滑。富含蛋白质、脂肪和多种维生素，营养价值极高，被誉为''水果之王''。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    23.42,
    143,
    '个',
    1.88,
    '猫山王，单果重1.5-2kg',
    3,
    '甘肃静宁县',
    '每100克含：能量147千卡、蛋白质1.5克、脂肪5.3克、碳水化合物27克、维生素C20毫克',
    '冷藏保存，去壳后用保鲜盒密封，可保存2-3天。也可冷冻保存更长时间。',
    3.5,
    211,
    2111,
    140
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    682,
    'CH1766986038125683467',
    '特价云南玉溪市布鲁克斯 樱桃礼品装',
    '处理果品，价格实惠，即时食用，樱桃，脆甜可口',
    '樱桃',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9e8e5b8e-f60f-4e88-b873-5ad511880115.jpg',
    '福建龙岩市樱桃产区的樱桃樱桃，采用科学栽培栽培技术，确保樱桃品质优良。果粒饱满均匀，口感脆甜，是高档水果的代表。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    14.3,
    101,
    '盒',
    0.238,
    '红灯樱桃，单果重7-9g，单盒250g',
    6,
    '福建龙岩市',
    '每100克含：能量60千卡、碳水化合物15克、维生素C8毫克、铁0.35毫克、花青素85毫克',
    '樱桃娇嫩，应轻拿轻放，避免挤压。',
    3,
    228,
    2134,
    169
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    683,
    'OG1766986038279359318',
    '促销浙江宁波市夏橙 橙子精品装',
    '促销装，轻微瑕疵，口感不变，冰糖橙，甜而不腻',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7d91d273-7e63-44ca-8b69-290fe2c1ba5b.jpg',
    '来自吉林松原市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.29,
    145,
    '斤',
    0.173,
    '蜜橙，单果重190-240g',
    25,
    '吉林松原市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    3,
    245,
    2157,
    198
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    684,
    'OG1766986038454680197',
    '实惠海南万宁市冰糖橙 橙子组合装',
    '实惠装，略有瑕疵，不影响食用，脐橙，鲜甜多汁',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ecfe0865-535f-4cdd-a0f9-23624685c4da.jpg',
    '安徽铜陵市有机果园的橙子橙子，自然生长，人工除草，不使用合成农药。果肉饱满，汁液丰富，是真正的健康之选。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    3.33,
    146,
    '斤',
    0.175,
    '脐橙，单果重200-250g',
    18,
    '安徽铜陵市',
    '每100克含：能量42千卡、碳水化合物10.5克、维生素C48毫克、膳食纤维2.0克、钾160毫克',
    '单个橙子可用纸巾包裹后放入冰箱保鲜格。',
    3,
    262,
    2180,
    56
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    685,
    'DF1766986038608390243',
    '家庭装菲律宾棉兰老岛燕窝果 火龙果大果',
    '家庭装，性价比高，适合加工，白心火龙果，清爽解渴',
    '火龙果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4303a9cd-5b1a-4aec-9840-8d9641ff3723.jpg',
    '精选越南隆安省核心产区的火龙果火龙果，经过精心挑选，确保每个火龙果都成熟适度。果肉饱满，甜度适中，营养价值高。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    10.77,
    147,
    '个',
    0.49,
    '白心火龙果，单果重400-500g',
    10,
    '越南隆安省',
    '每100克含：能量61千卡、碳水化合物13.2克、膳食纤维1.7克、维生素C3.5毫克、镁30毫克',
    '避免与气味强烈的水果一同存放。',
    3,
    279,
    2203,
    85
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    686,
    'DF1766986038769878201',
    '次级智利科金博大区黄皮 火龙果',
    '处理果品，价格实惠，即时食用，火龙果，清甜可口',
    '火龙果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8bd74fe9-7ad6-4ad1-b787-9122e333ad02.jpg',
    '产自智利科金博大区的优质火龙果火龙果，生长在热带沙漠气候中，有机种植充足，昼夜温差大，有利于糖分积累。果实椭圆形，果皮鲜红亮丽，鳞片翠绿新鲜。果肉紫红或白色，布满了黑色的小籽，口感清甜爽脆，带有淡淡的花香。富含植物性白蛋白、花青素和膳食纤维，有助于排毒养颜、抗氧化。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    10.88,
    148,
    '个',
    0.495,
    '黄皮火龙果，单果重300-400g',
    9,
    '智利科金博大区',
    '每100克含：能量60千卡、碳水化合物13克、膳食纤维1.6克、维生素C3毫克、镁29毫克',
    '冷藏保存，最佳保存温度5-7°C。切开后需用保鲜膜包裹，2天内食用完毕。',
    3.2,
    296,
    2226,
    114
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    687,
    'AV1766986038938246687',
    '处理澳大利亚新南威尔士州富尔特 牛油果特惠装',
    '促销装，轻微瑕疵，口感不变，进口牛油果，健康脂肪',
    '牛油果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8fa6d7d5-be1f-49f4-bba7-7a07f2bf56b8.jpg',
    '山东济南市进口的牛油果牛油果，经过严格的成熟度检测。果肉细腻柔滑，油脂含量适中，营养价值高。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    8.67,
    149,
    '斤',
    0.2,
    '格温牛油果，单果重170-210g',
    10,
    '山东济南市',
    '每100克含：能量155千卡、脂肪14克、膳食纤维6.5克、维生素C12毫克、钾470毫克',
    '未成熟的牛油果可放在纸袋中与苹果一同催熟。',
    3.2,
    313,
    2249,
    143
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    688,
    'MG1766986039126780224',
    '特价重庆九龙坡区桂七 芒果尝鲜装',
    '实惠装，略有瑕疵，不影响食用，芒果，果香浓郁',
    '芒果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/deb48095-c166-4bfd-8d97-e24b4db2e429.jpg',
    '来自辽宁本溪市的芒果芒果，得益于充足的日照，芒果品质特别优良。果肉饱满，甜度高，香气浓郁持久。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    7.58,
    105,
    '斤',
    0.303,
    '芒果，单果重300-400g',
    8,
    '辽宁本溪市',
    '每100克含：能量62千卡、碳水化合物15.5克、维生素A58微克、维生素C34毫克、叶酸46微克',
    '成熟芒果冷藏可保存5-7天。',
    3.4,
    330,
    2272,
    172
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    689,
    'MG1766986039293174812',
    '促销福建福州市贵妃 芒果中果',
    '家庭装，性价比高，适合加工，贵妃芒果，色泽金黄',
    '芒果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/79080e40-a4d4-4728-b065-d3f17366ef11.jpg',
    '黑龙江伊春市有机芒果园的芒果芒果，自然成熟，不使用催熟剂。果肉细腻，甜而不腻，是纯正的自然风味。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    7.66,
    106,
    '斤',
    0.306,
    '台农芒果，单果重200-300g',
    10,
    '黑龙江伊春市',
    '每100克含：能量56千卡、碳水化合物14.0克、维生素A48微克、维生素C40毫克、叶酸38微克',
    '芒果对低温敏感，不宜长时间冷藏。',
    3.4,
    347,
    2295,
    30
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    690,
    'MG1766986039466461910',
    '实惠安徽蚌埠市凯特 芒果礼盒装',
    '处理果品，价格实惠，即时食用，芒果，果香浓郁',
    '芒果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7269ae59-c02e-47b9-8085-a27d9a473929.jpg',
    '精选广西北海市核心产区的芒果芒果，经过精心挑选，确保每个芒果都成熟适度。果肉饱满，香甜可口，适合制作各种甜品。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    7.74,
    106,
    '斤',
    0.309,
    '贵妃芒果，单果重250-350g',
    9,
    '广西北海市',
    '每100克含：能量59千卡、碳水化合物14.8克、维生素A52微克、维生素C37毫克、叶酸42微克',
    '切开的芒果用保鲜膜包裹冷藏，1-2天内食用完毕。',
    3.5,
    364,
    2318,
    59
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    691,
    'MG1766986039624273285',
    '家庭装河南焦作市金煌 芒果节日装',
    '促销装，轻微瑕疵，口感不变，贵妃芒果，色泽金黄',
    '芒果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a0f1c85a-569e-4c10-a3e4-f269f18a1143.jpg',
    '产自山西太原市的优质芒果芒果，生长在热带亚热带地区，现代农艺充足，雨水充沛，有利于果实发育。果形优美饱满，果皮金黄带红晕，光滑亮丽。果肉橙黄细腻，纤维少，香甜浓郁，口感如奶油般顺滑。富含维生素A、维生素C和胡萝卜素，有助于保护视力、增强免疫力、美容养颜。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    7.82,
    107,
    '斤',
    0.312,
    '凯特芒果，单果重500-700g',
    12,
    '山西太原市',
    '每100克含：能量60千卡、碳水化合物15克、维生素A54微克、维生素C36毫克、叶酸43微克',
    '未成熟时常温保存，成熟后冷藏可延缓进一步成熟。',
    3.5,
    381,
    2341,
    88
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    692,
    'MG1766986039794938824',
    '次级辽宁阜新市台农 芒果体验装',
    '实惠装，略有瑕疵，不影响食用，芒果，果香浓郁',
    '芒果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/faabe9fe-6133-4550-9e6b-97518ba3a3d8.jpg',
    '江苏苏州市芒果产区的芒果芒果，采用科学栽培栽培管理，确保芒果品质上乘。果肉细腻香甜，汁水丰富，是热带水果的代表。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    7.9,
    108,
    '斤',
    0.315,
    '芒果，单果重300-400g',
    8,
    '江苏苏州市',
    '每100克含：能量58千卡、碳水化合物14.5克、维生素A50微克、维生素C38毫克、叶酸40微克',
    '未成熟芒果可放在纸袋中催熟。',
    3.5,
    398,
    2364,
    117
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    693,
    'SB1766986039982912699',
    '处理广西南宁市白雪公主 草莓小果',
    '家庭装，性价比高，适合加工，红颜草莓，色泽鲜艳',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ea91a0f8-7766-46d1-9bf3-d033115bf3e4.jpg',
    '来自广东佛山市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    10.45,
    108,
    '盒',
    0.265,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '广东佛山市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    3,
    64,
    2387,
    146
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    694,
    'SB1766986040140874280',
    '特价江苏常州市法兰地 草莓家庭装',
    '处理果品，价格实惠，即时食用，奶油草莓，香甜浓郁',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/41b4f836-3e54-4780-a14f-537c9b4d20f3.jpg',
    '云南临沧市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    10.55,
    109,
    '盒',
    0.268,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '云南临沧市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    3,
    81,
    2410,
    175
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    695,
    'SB1766986040300275033',
    '促销云南楚雄州甜查理 草莓商务装',
    '促销装，轻微瑕疵，口感不变，红颜草莓，色泽鲜艳',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/34d9a456-3964-408a-a770-98f7902f7433.jpg',
    '精选新疆喀什地区核心产区的草莓草莓，经过人工逐颗挑选，确保每个草莓都完美无瑕。口感鲜美，甜度适中，适合直接食用。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    10.64,
    110,
    '盒',
    0.27,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '新疆喀什地区',
    '每100克含：能量31千卡、碳水化合物7.5克、维生素C60毫克、叶酸23微克、钾150毫克',
    '清洗后的草莓需立即食用，不能保存。',
    3,
    98,
    2433,
    33
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    696,
    'SB1766986040461509323',
    '实惠浙江杭州市红颜 草莓试用装',
    '实惠装，略有瑕疵，不影响食用，奶油草莓，香甜浓郁',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/54d5e235-0780-44d8-b541-e85c0bddd5dc.jpg',
    '产自浙江杭州市的优质草莓草莓，生长在温室或大棚中，有机种植可控，温度适宜，有利于草莓生长。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀分布。果肉粉白细腻，汁水丰富，甜酸适口，香气浓郁。富含维生素C、鞣花酸和花青素，抗氧化能力强，有助于美白肌肤、增强免疫力。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    10.75,
    111,
    '盒',
    0.272,
    '奶油草莓，单果重15-20g，单盒250g',
    2,
    '浙江杭州市',
    '每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。',
    3,
    115,
    2456,
    62
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    697,
    'SB1766986040628560843',
    '家庭装海南琼海市章姬 草莓单果',
    '家庭装，性价比高，适合加工，红颜草莓，色泽鲜艳',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7f9ed626-9eb6-45fa-8545-2ba08608ca27.jpg',
    '宁夏吴忠市草莓基地的草莓草莓，采用温室种植无土栽培技术，确保草莓品质优良。果形端正，甜度高，口感鲜美。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    10.85,
    111,
    '盒',
    0.275,
    '章姬草莓，单果重20-25g，单盒250g',
    3,
    '宁夏吴忠市',
    '每100克含：能量30千卡、碳水化合物7.3克、维生素C62毫克、叶酸22微克、钾148毫克',
    '草莓极易腐烂，购买后应尽快食用。',
    3.2,
    132,
    2479,
    91
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    698,
    'SB1766986040786659682',
    '次级湖南常德市奶油 草莓分享装',
    '处理果品，价格实惠，即时食用，奶油草莓，香甜浓郁',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/272f17be-8dde-4629-8156-a55446c99def.jpg',
    '来自海南万宁市的草莓草莓，得益于科学的种植管理，草莓品质特别优良。果肉饱满，汁液丰富，风味独特。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    10.95,
    112,
    '盒',
    0.278,
    '红颜草莓，单果重18-22g，单盒250g',
    4,
    '海南万宁市',
    '每100克含：能量34千卡、碳水化合物8.1克、维生素C56毫克、叶酸26微克、钾158毫克',
    '冷藏前不要去除果蒂，保持完整。',
    3.2,
    149,
    2502,
    120
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    699,
    'SB1766986040946393862',
    '处理内蒙古赤峰市白雪公主 草莓礼品装',
    '促销装，轻微瑕疵，口感不变，红颜草莓，色泽鲜艳',
    '草莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/08220599-72ce-48e8-b381-3832aae5f013.jpg',
    '江西吉安市有机草莓园的草莓草莓，自然生长，不使用化学农药。果实饱满，色泽鲜艳，口感纯正自然。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    11.05,
    113,
    '盒',
    0.28,
    '甜查理草莓，单果重12-16g，单盒250g',
    5,
    '江西吉安市',
    '每100克含：能量29千卡、碳水化合物7.0克、维生素C65毫克、叶酸20微克、钾145毫克',
    '单层摆放，避免堆叠压迫。',
    3.4,
    166,
    2525,
    149
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    700,
    'LC1766986041125815852',
    '特价贵州黔西南州白糖罂 荔枝精品装',
    '实惠装，略有瑕疵，不影响食用，荔枝，晶莹剔透',
    '荔枝',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7e3ad508-f180-44a2-8c0c-f8eceeef4f1a.jpg',
    '精选湖南益阳市核心产区的荔枝荔枝，经过严格筛选，确保每颗荔枝都新鲜饱满。果肉晶莹，甜度高，品质上乘。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    15.11,
    113,
    '斤',
    0.565,
    '妃子笑荔枝，单果重20-25g',
    4,
    '湖南益阳市',
    '每100克含：能量65千卡、碳水化合物16.2克、维生素C70毫克、维生素B6 0.11毫克、钾168毫克',
    '冷冻保存可延长至1个月，解冻后口感稍差。',
    3.4,
    183,
    2548,
    178
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    701,
    'PP1766986041292766763',
    '促销重庆沙坪坝区金钻 菠萝组合装',
    '家庭装，性价比高，适合加工，牛奶菠萝，奶香十足',
    '菠萝',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/946af136-8195-48ab-aad4-2b66dd97473d.jpg',
    '产自陕西西安市的优质菠萝菠萝，生长在热带地区，现代农艺充足，雨水适中，有利于果实发育。果实圆柱形，果眼浅平，果皮黄绿或金黄。果肉金黄细腻，纤维少，香甜多汁，酸度适中，经过特殊处理不涩口。富含菠萝蛋白酶、维生素C和多种矿物质，有助于分解蛋白质、促进消化、增强免疫力。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    5.35,
    163,
    '个',
    1.368,
    '金钻菠萝，单果重1.2-1.8kg',
    7,
    '陕西西安市',
    '每100克含：能量50千卡、碳水化合物13.1克、维生素C48毫克、锰0.9毫克、蛋白酶89单位',
    '未切开常温保存，切开后需用保鲜膜包裹冷藏，2天内食用完毕。',
    3.5,
    200,
    2571,
    36
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    702,
    'PP1766986041448898514',
    '实惠福建漳州市牛奶 菠萝大果',
    '处理果品，价格实惠，即时食用，菠萝，香甜不涩',
    '菠萝',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ba35626d-7689-43aa-9e5b-277feaa631a0.jpg',
    '内蒙古乌兰察布市菠萝产区的菠萝菠萝，采用科学栽培种植技术，确保菠萝品质优良。果肉细腻，甜度高，香气浓郁。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    5.41,
    164,
    '个',
    1.38,
    '牛奶菠萝，单果重0.8-1.2kg',
    8,
    '内蒙古乌兰察布市',
    '每100克含：能量48千卡、碳水化合物12.7克、维生素C45毫克、锰0.85毫克、蛋白酶92单位',
    '完整菠萝室温下可保存3-5天。',
    3.5,
    217,
    2594,
    65
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    703,
    'PP1766986041607637592',
    '家庭装安徽芜湖市香水 菠萝',
    '促销装，轻微瑕疵，口感不变，牛奶菠萝，奶香十足',
    '菠萝',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/ec95f83a-6a62-4f2a-a416-4f31f9d50eed.jpg',
    '来自四川绵阳市的菠萝菠萝，得益于充足的光照，菠萝品质特别优良。果肉饱满，汁液丰富，适合直接食用。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    5.47,
    165,
    '个',
    1.02,
    '香水菠萝，单果重1.3-1.7kg',
    10,
    '四川绵阳市',
    '每100克含：能量52千卡、碳水化合物13.5克、维生素C51毫克、锰0.95毫克、蛋白酶86单位',
    '切开的菠萝用保鲜膜包裹，冷藏不超过48小时。',
    3.5,
    234,
    2617,
    94
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    704,
    'PP1766986041785751554',
    '次级河南新乡市苹果 菠萝特惠装',
    '实惠装，略有瑕疵，不影响食用，菠萝，香甜不涩',
    '菠萝',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/cc011b87-56e3-46d9-b88f-2008c1c4c5f0.jpg',
    '贵州安顺市有机菠萝园的菠萝菠萝，自然成熟，不使用催熟剂。果肉细腻，甜而不涩，是纯正的热带风味。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    5.53,
    166,
    '个',
    1.032,
    '菠萝，单果重1-1.5kg',
    6,
    '贵州安顺市',
    '每100克含：能量46千卡、碳水化合物12.3克、维生素C42毫克、锰0.8毫克、蛋白酶95单位',
    '菠萝不宜长时间冷藏，否则会变得过酸。',
    3,
    251,
    2640,
    123
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    705,
    'GP1766986041961572587',
    '处理辽宁营口市红提 葡萄尝鲜装',
    '家庭装，性价比高，适合加工，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/78ae3420-768a-4396-9d5d-ba0e627121a9.jpg',
    '精选湖北恩施州核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    6.15,
    117,
    '盒',
    0.435,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '湖北恩施州',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3,
    268,
    2663,
    152
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    706,
    'BB1766986042116960611',
    '特价广西百色市北高丛 蓝莓中果',
    '处理果品，价格实惠，即时食用，蓝莓，果实饱满',
    '蓝莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/bf4381a4-2051-44e5-b8b4-59d7b55f12aa.jpg',
    '产自美国德克萨斯州的优质蓝莓蓝莓，生长在酸性土壤中，有机种植适宜，昼夜温差大，有利于花青素积累。果实圆球形，果皮深蓝带白霜，美观诱人。果肉细腻，酸甜可口，皮薄无籽，带有淡淡的清香。富含花青素、维生素C和多种抗氧化物质，花青素含量极高，有助于保护视力、改善记忆力、延缓衰老。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    16.48,
    118,
    '盒',
    0.11,
    '南高丛蓝莓，果粒直径16-20mm，单盒125g',
    8,
    '美国德克萨斯州',
    '每100克含：能量57千卡、碳水化合物14.5克、维生素C9.7毫克、花青素163毫克、锰0.3毫克',
    '冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，7天内食用完毕。',
    3,
    285,
    2686,
    181
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    707,
    'BB1766986042271890717',
    '促销江苏徐州市南高丛 蓝莓礼盒装',
    '促销装，轻微瑕疵，口感不变，南高丛蓝莓，果粒大',
    '蓝莓',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/c2fa51f9-f2bb-49f4-b5eb-150cce453ea2.jpg',
    '澳大利亚昆士兰州蓝莓产区的蓝莓蓝莓，采用温室种植种植技术，确保蓝莓品质优良。果粒饱满均匀，甜酸适中，营养价值高。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    16.64,
    118,
    '盒',
    0.111,
    '有机蓝莓，果粒直径13-17mm，单盒125g',
    10,
    '澳大利亚昆士兰州',
    '每100克含：能量55千卡、碳水化合物14.0克、维生素C10.5毫克、花青素170毫克、锰0.28毫克',
    '蓝莓表面有天然果粉，不要清洗，有助于保鲜。',
    3,
    302,
    2709,
    39
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    708,
    'BN1766986042448302201',
    '实惠云南临沧市小米蕉 香蕉节日装',
    '实惠装，略有瑕疵，不影响食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/e44baba1-070a-43f4-943e-a4d4a8f638bf.jpg',
    '福建泉州市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    2.85,
    119,
    '斤',
    0.135,
    '进口蕉，单把重1.5-2kg',
    5,
    '福建泉州市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.2,
    319,
    2732,
    68
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    709,
    'BN1766986042603584539',
    '家庭装浙江丽水市芝麻蕉 香蕉体验装',
    '家庭装，性价比高，适合加工，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/93c52d04-8453-48bb-bca9-fb63d4fcdd48.jpg',
    '来自吉林通化市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    2.88,
    91,
    '斤',
    0.136,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '吉林通化市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    3.2,
    336,
    2755,
    97
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    710,
    'BN1766986042769387110',
    '次级海南文昌市进口蕉 香蕉小果',
    '处理果品，价格实惠，即时食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/594d9a22-9013-46b4-a3b4-38395824759d.jpg',
    '安徽黄山市精选香蕉香蕉，采用先进的保鲜技术，确保香蕉在最佳成熟度时送达。口感软糯，香气浓郁，是早餐和运动后的理想选择。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    2.91,
    92,
    '斤',
    0.138,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '安徽黄山市',
    '每100克含：能量88千卡、碳水化合物22.5克、膳食纤维2.7克、维生素B6 0.38毫克、钾365毫克',
    '香蕉柄用保鲜膜包裹可延缓成熟，延长保鲜时间。',
    3.4,
    353,
    2778,
    126
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    711,
    'AP1766986042929914653',
    '加工用湖南岳阳市阿克苏 苹果家庭装',
    '尾货处理，实惠之选，适合制作，高原苹果，果香浓郁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/b8e42fd5-d78d-4182-9c0c-d1e4ceba79ce.jpg',
    '产自河北保定市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.47,
    62,
    '斤',
    0.186,
    '有机苹果，单果重190-230g',
    35,
    '河北保定市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    2.2,
    65,
    796,
    55
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    712,
    'AP1766986043112554426',
    '即食内蒙古呼伦贝尔市国光 苹果商务装',
    '加工专用，价格特惠，适合深加工，红富士苹果，脆甜多汁',
    '苹果',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4e27dfff-a8e3-409f-adbb-f3ca0e2a647b.jpg',
    '河南开封市的核心产区出产的苹果苹果，采用300-600种植技术，日照充足管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.48,
    63,
    '斤',
    0.188,
    '红富士，单果重180-220g',
    25,
    '河南开封市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    2.3,
    82,
    819,
    84
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    713,
    'BN1766986043279237258',
    '特惠贵州贵阳市皇帝蕉 香蕉试用装',
    '即食装，轻微瑕疵，适合即时食用，小米蕉，口感细腻',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/fb07c7ee-58fc-43ee-8de8-e5b77d0ca367.jpg',
    '山东潍坊市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    0.89,
    45,
    '斤',
    0.142,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '山东潍坊市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    2.4,
    99,
    842,
    22
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    714,
    'BN1766986043434544624',
    '清仓重庆江北区小米蕉 香蕉单果',
    '清仓处理，价格优惠，适合加工，进口香蕉，软糯香甜',
    '香蕉',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4985bdf8-99ed-4efb-99e9-076b20265b2d.jpg',
    '来自辽宁锦州市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    0.9,
    46,
    '斤',
    0.144,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '辽宁锦州市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    2.5,
    116,
    865,
    51
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    715,
    'GP1766986043599414904',
    '尾货福建南平市夏黑 葡萄分享装',
    '尾货处理，实惠之选，适合制作，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/2e794b1c-73d4-4042-8671-bc41e8d090a7.jpg',
    '精选黑龙江七台河市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    2.15,
    46,
    '盒',
    0.485,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '黑龙江七台河市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    1.5,
    133,
    888,
    80
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    716,
    'GP1766986043760836965',
    '处理品安徽合肥市巨峰 葡萄礼品装',
    '加工专用，价格特惠，适合深加工，巨峰葡萄，酸甜可口',
    '葡萄',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/218215c8-253c-466d-9f24-f91c4fffee45.jpg',
    '产自广西百色市的优质葡萄葡萄，生长在阳光充足的葡萄园中，有机种植的气候条件赋予了葡萄独特的酸甜风味。果粒饱满圆润，果粉自然均匀，色泽紫黑亮丽。果肉柔软多汁，皮薄易剥，带有浓郁的果香。富含花青素、白藜芦醇等抗氧化物质，有助于美容养颜、保护心血管。

【完全坏掉】这些水果已经严重腐烂，无法直接食用，只能作为有机肥料或深加工原料。',
    2.17,
    47,
    '盒',
    0.49,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '广西百色市',
    '每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克',
    '冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。',
    1.6,
    150,
    911,
    18
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    717,
    'OG1766986043939322686',
    '加工用河南安阳市蜜橙 橙子精品装',
    '即食装，轻微瑕疵，适合即时食用，冰糖橙，甜而不腻',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/aaec7b9e-c5ac-42ce-8662-37875e4628f0.jpg',
    '山西阳泉市的核心产区出产的橙子橙子，采用温室种植种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【无法食用】水果已经彻底坏掉，失去了食用价值，只能用于其他用途。',
    1.24,
    68,
    '斤',
    0.178,
    '血橙，单果重180-220g',
    21,
    '山西阳泉市',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    1.7,
    167,
    934,
    47
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    718,
    'OG1766986044123712086',
    '即食辽宁锦州市纽荷尔 橙子组合装',
    '清仓处理，价格优惠，适合加工，脐橙，鲜甜多汁',
    '橙子',
    'bad',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a75c77d9-c1f6-4297-9d29-dce2c6a107e1.jpg',
    '来自江苏常州市的橙子橙子，得益于当地独特的微气候，橙子糖酸比完美，风味独特。果皮富含精油，果肉细腻无渣。

【完全变质】水果已经完全变质腐烂，不适宜人类食用，建议丢弃或作为堆肥材料。',
    1.25,
    69,
    '斤',
    0.18,
    '冰糖橙，单果重150-200g',
    20,
    '江苏常州市',
    '每100克含：能量50千卡、碳水化合物12.5克、维生素C60毫克、膳食纤维2.6克、钾190毫克',
    '冷藏保存时不要密封太严，保持适当通风。',
    1.8,
    184,
    957,
    76
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    719,
    'AP1766986044290269203',
    '至尊广西贵港市国光 苹果大果',
    '钻石级品质，精心挑选，无暇美果，高原苹果，果香浓郁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4cb6d018-9f7c-4875-8afc-3f9853601ba8.jpg',
    '广东中山市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    17.17,
    40,
    '斤',
    0.202,
    '有机苹果，单果重190-230g',
    35,
    '广东中山市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4.6,
    725,
    8488,
    321
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    720,
    'AP1766986044474658168',
    '贡品级江苏苏州市冰糖心 苹果',
    '精选特级品质，果形完美，送礼佳品，红富士苹果，脆甜多汁',
    '苹果',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/85f4bcf4-0a8f-4d87-92ce-49f6b3a21eee.jpg',
    '精选云南玉溪市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    17.33,
    41,
    '斤',
    0.204,
    '红富士，单果重180-220g',
    25,
    '云南玉溪市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.8,
    742,
    8511,
    350
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    721,
    'BN1766986044661368053',
    '出口级云南普洱市芝麻蕉 香蕉特惠装',
    '顶级品质，出口标准，口感绝佳，小米蕉，口感细腻',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a6a5c11c-192b-4b25-a792-a1d1ae157c23.jpg',
    '产自新疆吐鲁番市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    9.79,
    29,
    '斤',
    0.154,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '新疆吐鲁番市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4.8,
    759,
    8534,
    379
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    722,
    'BN1766986044840474696',
    '特级浙江衢州市进口蕉 香蕉尝鲜装',
    '特优级果品，大小均匀，色泽鲜艳，进口香蕉，软糯香甜',
    '香蕉',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/73ea215a-6e7f-4c92-a083-747780c3ddde.jpg',
    '浙江温州市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    8.01,
    30,
    '斤',
    0.156,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '浙江温州市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    5,
    776,
    8557,
    408
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    723,
    'GP1766986045015768809',
    '精品海南海口市红提 葡萄中果',
    '钻石级品质，精心挑选，无暇美果，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/0705d8c1-ec9f-4257-a41b-bc67f62d211f.jpg',
    '来自宁夏中卫市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    23.57,
    31,
    '盒',
    0.525,
    '红提葡萄，果粒直径22-26mm，单盒500g',
    7,
    '宁夏中卫市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    5,
    793,
    8580,
    437
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    724,
    'GP1766986045175196663',
    'AAA级湖南邵阳市马奶子 葡萄礼盒装',
    '精选特级品质，果形完美，送礼佳品，巨峰葡萄，酸甜可口',
    '葡萄',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6b02c968-6a78-45e1-b6f6-b44bc3f45032.jpg',
    '海南乐东县有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。',
    23.83,
    31,
    '盒',
    0.53,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '海南乐东县',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    5,
    810,
    8603,
    466
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    725,
    'WM1766986045349157093',
    '钻石级内蒙古呼和浩特市黄瓤瓜 西瓜节日装',
    '顶级品质，出口标准，口感绝佳，无籽西瓜，方便食用',
    '西瓜',
    'excellent',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/d300cec1-f1e9-42fa-9c54-6444a3d5f705.jpg',
    '精选江西萍乡市核心产区的西瓜西瓜，经过严格挑选，确保每一个都甜度达标。瓜瓤鲜红均匀，肉质细腻，适合家庭分享。

【精品等级】经过严格筛选的顶级果品，每一颗都达到出口标准。果形完美，色泽自然，口感绝佳。采用专业保鲜包装，保证最佳食用体验。',
    6.42,
    46,
    '个',
    5.35,
    '黑美人，单果重3-5kg',
    14,
    '江西萍乡市',
    '每100克含：能量31千卡、碳水化合物7.8克、番茄红素4.8毫克、维生素C7毫克、瓜氨酸0.65克',
    '西瓜冷藏前不要清洗表面，保持干燥。',
    5,
    827,
    8626,
    495
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    726,
    'AP1766986045510837771',
    '实惠贵州安顺市国光 苹果体验装',
    '标准等级，新鲜采摘，口感良好，红富士苹果，脆甜多汁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8d66b5dd-c134-4f57-b715-99fb64a618c3.jpg',
    '产自湖南长沙市的苹果苹果，生长于海拔800-1200米的高原地区，日照充足充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    9.31,
    197,
    '斤',
    0.216,
    '高原苹果，单果重170-210g',
    28,
    '湖南长沙市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3.5,
    337,
    1647,
    301
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    727,
    'AP1766986045684202054',
    '大众重庆渝中区冰糖心 苹果小果',
    '常规果品，适合家庭，量大优惠，高原苹果，果香浓郁',
    '苹果',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/1d17206c-f588-457d-b306-e37013d48ca7.jpg',
    '陕西宝鸡市的核心产区出产的苹果苹果，采用600-900种植技术，四季分明管理。果实经过精心挑选，确保每一颗都达到优质标准。果肉脆嫩多汁，甜酸适中，营养丰富，是健康生活的理想选择。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    9.4,
    198,
    '斤',
    0.218,
    '有机苹果，单果重190-230g',
    35,
    '陕西宝鸡市',
    '每100克含：能量50千卡、碳水化合物13克、膳食纤维2.2克、维生素C5毫克、钾110毫克',
    '建议冷藏保存，温度0-5°C，湿度85-90%。可保存25-30天。',
    3.5,
    354,
    1670,
    330
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    728,
    'BN1766986045875535840',
    '日常福建福州市进口蕉 香蕉家庭装',
    '新鲜供应，品质稳定，经济实惠，进口香蕉，软糯香甜',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/676972c4-7938-4943-887c-ca863f8ebfd2.jpg',
    '内蒙古呼伦贝尔市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    6.62,
    139,
    '斤',
    0.165,
    '进口蕉，单把重1.5-2kg',
    5,
    '内蒙古呼伦贝尔市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.5,
    371,
    1693,
    359
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    729,
    'BN1766986046036179082',
    '标准安徽阜阳市芭蕉 香蕉商务装',
    '大众果品，适合日常，价格亲民，小米蕉，口感细腻',
    '香蕉',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/5bff896d-dcb6-4a50-a1a8-eafb0f0b8469.jpg',
    '来自四川泸州市热带雨林地区的香蕉香蕉，得益于充沛的雨水和充足的日照，香蕉品质优良。果皮薄而富有弹性，果肉香甜滑嫩。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    6.69,
    140,
    '斤',
    0.166,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '四川泸州市',
    '每100克含：能量95千卡、碳水化合物24克、膳食纤维3.0克、维生素B6 0.35毫克、钾400毫克',
    '未成熟的香蕉可放在室温下催熟，成熟的香蕉需尽快食用。',
    3.6,
    388,
    1716,
    388
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    730,
    'GP1766986046188755969',
    '常规河南开封市马奶子 葡萄试用装',
    '标准等级，新鲜采摘，口感良好，巨峰葡萄，酸甜可口',
    '葡萄',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/6fce89f4-42ed-4694-8b16-0fc0671c0aeb.jpg',
    '精选贵州六盘水市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    15.58,
    141,
    '盒',
    0.56,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '贵州六盘水市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3.6,
    405,
    1739,
    96
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    731,
    'OG1766986046361447030',
    '普通辽宁丹东市夏橙 橙子单果',
    '常规果品，适合家庭，量大优惠，冰糖橙，甜而不腻',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/07443942-2790-4316-9557-288c620c31b9.jpg',
    '产自湖北武汉市的优质橙子橙子，生长于富含矿物质的丘陵地带，现代农艺充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    8.81,
    202,
    '斤',
    0.203,
    '蜜橙，单果重190-240g',
    25,
    '湖北武汉市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    3.8,
    422,
    1762,
    125
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    732,
    'OG1766986046532489552',
    '经济广西北海市冰糖橙 橙子分享装',
    '新鲜供应，品质稳定，经济实惠，脐橙，鲜甜多汁',
    '橙子',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/45682721-4447-422d-83a6-6ea743f28dcf.jpg',
    '重庆涪陵区的核心产区出产的橙子橙子，采用科学栽培种植管理，确保果实品质优良。果肉晶莹剔透，汁水充沛，每一口都是自然的甜美。

【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。',
    8.9,
    203,
    '斤',
    0.205,
    '脐橙，单果重200-250g',
    18,
    '重庆涪陵区',
    '每100克含：能量45千卡、碳水化合物11克、维生素C50毫克、膳食纤维2.2克、钾170毫克',
    '用网袋或透气的袋子装好，放在阴凉处保存。',
    3.8,
    439,
    1785,
    154
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    733,
    'WM1766986046701985260',
    '实惠江苏南京市黑美人 西瓜礼品装',
    '大众果品，适合日常，价格亲民，无籽西瓜，方便食用',
    '西瓜',
    'fair',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/8cfb1c2f-5bd8-4858-90ed-201a0e19eb56.jpg',
    '来自甘肃金昌市的西瓜西瓜，得益于充足的日照和纯净的灌溉水源，西瓜品质优良。瓜肉细腻，汁水丰富，是夏季消暑的绝佳选择。

【常规等级】大众果品，品质可靠，价格实惠。适合日常食用和加工制作，是经济实惠的选择。',
    4.95,
    204,
    '个',
    5.75,
    '黑美人，单果重3-5kg',
    14,
    '甘肃金昌市',
    '每100克含：能量32千卡、碳水化合物8.0克、番茄红素5.0毫克、维生素C6毫克、瓜氨酸0.8克',
    '切开的西瓜表面覆盖保鲜膜，冷藏不超过48小时。',
    4,
    456,
    1808,
    183
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    734,
    'AP1766986046857851317',
    '精选云南文山州冰糖心 苹果精品装',
    '精选优质，果形完整，新鲜直达，红富士苹果，脆甜多汁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/84aa0f3b-7229-46d2-b919-efd778f2eaea.jpg',
    '福建福州市地区特有的苹果苹果，得益于黄土高原的肥沃土壤和纯净水源，果实自然生长，不使用化学农药。果肉紧实爽脆，酸甜比例恰到好处，回味悠长。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    13.16,
    105,
    '斤',
    0.17,
    '高原苹果，单果重170-210g',
    28,
    '福建福州市',
    '每100克含：能量48千卡、碳水化合物12.5克、膳食纤维2.0克、维生素C3毫克、钾105毫克',
    '放在阴凉通风处可保存一周，冷藏可延长保鲜期至一个月。',
    4.5,
    1379,
    2832,
    547
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    735,
    'AP1766986047008324429',
    '上等浙江湖州市秦冠 苹果组合装',
    'A级果品，性价比高，日常食用，高原苹果，果香浓郁',
    '苹果',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/7123a2f1-1fe4-47be-9246-18927a3983a5.jpg',
    '精选吉林四平市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    13.29,
    106,
    '斤',
    0.172,
    '有机苹果，单果重190-230g',
    35,
    '吉林四平市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    4.5,
    1396,
    2855,
    576
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    736,
    'BN1766986047164303156',
    '优选海南三亚市牛奶蕉 香蕉大果',
    '优质果源，新鲜采摘，家庭首选，进口香蕉，软糯香甜',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/30c0c8c4-5b05-4b92-80ed-b0dc9d92a46f.jpg',
    '产自安徽合肥市的香蕉香蕉，采用生态种植方式，自然成熟。果实饱满弯曲，果皮金黄亮丽，果肉乳白细腻。口感软糯香甜，带有独特的香蕉风味。富含钾元素、维生素B6和膳食纤维，有助于维持血压稳定、改善神经系统功能。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    8.22,
    75,
    '斤',
    0.13,
    '进口蕉，单把重1.5-2kg',
    5,
    '安徽合肥市',
    '每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克',
    '常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。',
    4.5,
    1413,
    2878,
    154
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    737,
    'BN1766986047342481271',
    '精品湖南衡阳市皇帝蕉 香蕉',
    '一级品质，口感鲜美，营养丰富，小米蕉，口感细腻',
    '香蕉',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/11e9f269-3eda-4521-8b93-f4b7bd404be0.jpg',
    '河北唐山市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    8.3,
    76,
    '斤',
    0.132,
    '芝麻蕉，单把重1-1.5kg',
    7,
    '河北唐山市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    4,
    1430,
    2901,
    183
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    738,
    'GP1766986047493547721',
    'A级内蒙古赤峰市阳光玫瑰 葡萄特惠装',
    '精选优质，果形完整，新鲜直达，巨峰葡萄，酸甜可口',
    '葡萄',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/01482c12-2623-480a-a541-d282fb6550af.jpg',
    '来自河南新乡市的葡萄葡萄，得益于昼夜温差大的独特气候，葡萄含糖量高，风味浓郁。果肉紧实，汁水丰富，酸甜比例完美。

【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。',
    21.09,
    76,
    '盒',
    0.445,
    '夏黑葡萄，果粒直径16-20mm，单盒500g',
    6,
    '河南新乡市',
    '每100克含：能量65千卡、碳水化合物17克、维生素C8毫克、白藜芦醇0.3-1.5毫克、钾180毫克',
    '整串保存比单粒保存更耐储存，避免挤压。',
    4,
    1447,
    2924,
    212
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    739,
    'WM1766986047647623318',
    '一级贵州黔西南州黑美人 西瓜尝鲜装',
    'A级果品，性价比高，日常食用，无籽西瓜，方便食用',
    '西瓜',
    'good',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/3b786419-b0a2-4b6d-adfa-5211e6def498.jpg',
    '山东济宁市沙地种植的西瓜西瓜，沙质土壤透气性好，有利于根系生长。西瓜糖度高，口感脆爽，回味清甜。

【一级品质】源自优质产区的上等果品，新鲜度高，口感鲜美。适合日常食用和家庭聚会，性价比高。',
    6.31,
    110,
    '个',
    4.5,
    '黄瓤瓜，单果重2-3kg',
    16,
    '山东济宁市',
    '每100克含：能量26千卡、碳水化合物6.8克、番茄红素3.8毫克、维生素C9毫克、瓜氨酸0.5克',
    '西瓜不宜长时间冷藏，否则会影响口感。',
    4,
    1464,
    2947,
    241
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    740,
    'AP1766986047825336174',
    '次级重庆涪陵区国光 苹果中果',
    '实惠装，略有瑕疵，不影响食用，红富士苹果，脆甜多汁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4b06687a-3b2e-40a6-aa09-49067b7370b4.jpg',
    '精选辽宁阜新市高山果园的苹果苹果，生长周期长达180天以上，充分吸收阳光和养分。果面呈现自然果粉，果香浓郁持久，是真正的自然之味。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    4.47,
    161,
    '斤',
    0.182,
    '红富士，单果重180-220g',
    25,
    '辽宁阜新市',
    '每100克含：能量53千卡、碳水化合物13.5克、膳食纤维2.3克、维生素C4.5毫克、钾115毫克',
    '避免与成熟的水果一同存放，会加速成熟过程。',
    3,
    161,
    967,
    141
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    741,
    'AP1766986047994865491',
    '处理福建漳州市冰糖心 苹果礼盒装',
    '家庭装，性价比高，适合加工，高原苹果，果香浓郁',
    '苹果',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/9aefa859-1921-450e-a138-be0c95f6c2fb.jpg',
    '产自黑龙江哈尔滨市的苹果苹果，生长于海拔900-1300米的高原地区，四季分明充足，昼夜温差大，有利于糖分积累。果形端正饱满，果面光滑细腻，色泽鲜艳亮丽。果肉淡黄色，肉质细脆致密，汁多味甜，带有浓郁的苹果香气。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    4.51,
    162,
    '斤',
    0.184,
    '冰糖心，单果重200-250g',
    30,
    '黑龙江哈尔滨市',
    '每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克',
    '常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。',
    3.2,
    178,
    990,
    170
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    742,
    'BN1766986048180601161',
    '特价安徽黄山市牛奶蕉 香蕉节日装',
    '处理果品，价格实惠，即时食用，进口香蕉，软糯香甜',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/4fe937df-ffe0-4c1a-af41-a96f11dfc63e.jpg',
    '广西桂林市进口的优质香蕉香蕉，经过严格的品质筛选。果形匀称，成熟度适中，易于消化吸收。是补充能量、缓解疲劳的理想水果。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    3.23,
    114,
    '斤',
    0.139,
    '小米蕉，单把重0.8-1.2kg',
    6,
    '广西桂林市',
    '每100克含：能量92千卡、碳水化合物23.5克、膳食纤维2.8克、维生素B6 0.3毫克、钾370毫克',
    '悬挂保存可减少受压，成熟香蕉建议尽快食用或冷藏。',
    3.2,
    195,
    1013,
    199
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    743,
    'BN1766986048336933307',
    '促销河南洛阳市皇帝蕉 香蕉体验装',
    '促销装，轻微瑕疵，口感不变，小米蕉，口感细腻',
    '香蕉',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/58eb4228-b092-4133-8d66-0ec6340ff365.jpg',
    '山西晋城市有机种植园的香蕉香蕉，全程不使用农药化肥，自然熟成。果肉绵密细腻，甜度适中，营养保留完整，适合婴幼儿和老人食用。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    2.65,
    115,
    '斤',
    0.141,
    '牛奶蕉，单把重1.2-1.8kg',
    8,
    '山西晋城市',
    '每100克含：能量86千卡、碳水化合物22克、膳食纤维2.4克、维生素B6 0.5毫克、钾340毫克',
    '不要与苹果等水果放在一起，会加速成熟过程。',
    3.4,
    212,
    1036,
    57
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    744,
    'GP1766986048501469232',
    '实惠辽宁本溪市阳光玫瑰 葡萄小果',
    '实惠装，略有瑕疵，不影响食用，巨峰葡萄，酸甜可口',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/47f0e26c-2422-4498-b19c-c4f17cc06f53.jpg',
    '江苏扬州市有机葡萄园的葡萄葡萄，坚持生态种植，不使用化学农药。果粒晶莹剔透，口感清爽，回味甘甜，是纯正的自然风味。

【实惠之选】这些水果虽然有些瑕疵，但大部分果肉仍然可以食用，是经济实惠的选择，适合制作各种水果制品。',
    5.95,
    115,
    '盒',
    0.475,
    '巨峰葡萄，果粒直径18-22mm，单盒500g',
    4,
    '江苏扬州市',
    '每100克含：能量75千卡、碳水化合物20克、维生素C15毫克、白藜芦醇1-3毫克、钾220毫克',
    '冷藏温度控制在0-4°C，湿度85-90%。',
    3.4,
    229,
    1059,
    86
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    745,
    'GP1766986048643310951',
    '家庭装广西防城港市夏黑 葡萄家庭装',
    '家庭装，性价比高，适合加工，夏黑葡萄，皮薄肉厚',
    '葡萄',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/a4b33d23-80d6-4774-8d4f-4e528eaa34a6.jpg',
    '精选广东肇庆市核心产区的葡萄葡萄，经过多次筛选，确保每一颗都达到优质标准。果粒饱满，皮薄无籽，适合直接食用或制作葡萄酒。

【促销处理】因外观不佳或轻微损伤而特价处理的水果，部分果肉仍然完好可食，适合预算有限的消费者或用于加工。',
    6.02,
    116,
    '盒',
    0.48,
    '阳光玫瑰，果粒直径20-25mm，单盒500g',
    5,
    '广东肇庆市',
    '每100克含：能量70千卡、碳水化合物18.5克、维生素C11毫克、白藜芦醇0.7-2.2毫克、钾195毫克',
    '葡萄表面有一层天然果粉，不要清洗，有助于保鲜。',
    3.5,
    246,
    1082,
    115
);

INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, rating,
    sale_count, view_count, collect_count
) VALUES (
    746,
    'OG1766986048819250976',
    '次级江苏无锡市脐橙 橙子商务装',
    '处理果品，价格实惠，即时食用，脐橙，鲜甜多汁',
    '橙子',
    'poor',
    6,
    'https://fruit-trading-system.oss-cn-beijing.aliyuncs.com/081f3a40-b289-403b-8dce-2bb36a473749.jpg',
    '产自云南昭通市的优质橙子橙子，生长于富含矿物质的丘陵地带，有机种植充足，果实自然成熟。果形圆润饱满，果皮橙红亮丽，薄而易剥。果肉细腻多汁，甜酸适口，带有清新的橙香。富含维生素C、类黄酮和膳食纤维，有助于增强免疫力、促进消化。

【部分可食用】虽然外观有瑕疵，但内部部分果肉仍然可以食用，适合制作果酱、果汁等加工食品。促销价供应，性价比极高。',
    3.29,
    167,
    '斤',
    0.175,
    '冰糖橙，单果重150-200g',
    20,
    '云南昭通市',
    '每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克',
    '常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。',
    3.5,
    263,
    1105,
    144
);

