export interface Knowledge {
  id: number
  title: string
  content: string
  category: string
  nutrition?: string
  season?: string
  origin?: string
  source: string
  likes: number
}

export interface ColorScheme {
  main: string
  light: string
}

export const categoryColors: Record<string, ColorScheme> = {
  '水果科普': { main: '#52b788', light: '#e9f5ef' },
  '趣味知识': { main: '#f4a261', light: '#fef4eb' },
  '冷门知识': { main: '#9c89b8', light: '#f3f0f7' },
  '健康贴士': { main: '#e07a7a', light: '#fcefef' },
  '营养知识': { main: '#5e9ed6', light: '#edf4fb' },
  '历史故事': { main: '#c9a66b', light: '#f9f4eb' },
  '烹饪妙用': { main: '#e67e5a', light: '#fdf0ec' }
}

// 知识数据
export const knowledgeList: Knowledge[] = [
  { id: 1, title: '香蕉其实是浆果', content: '从植物学角度来说，香蕉实际上是一种浆果。浆果的定义是由单一子房发育而成的果实，而香蕉正是如此。相比之下，草莓反而不是浆果，因为它的种子长在外部。', category: '水果科普', nutrition: '富含钾、维生素B6和维生素C', season: '全年', origin: '东南亚', source: '植物学分类研究', likes: 128 },
  { id: 2, title: '菠萝的奇妙生长', content: '一个菠萝需要将近三年时间才能完全成熟。第一年生长叶子，第二年开花，第三年果实才会成熟。而且每个菠萝植株一生只能结一个果实！', category: '水果科普', nutrition: '富含维生素C和菠萝蛋白酶', season: '4-7月', origin: '南美洲', source: '热带水果研究', likes: 95 },
  { id: 3, title: '苹果漂浮的秘密', content: '苹果能够漂浮在水上是因为它们含有25%的空气。这也是为什么万圣节有"咬苹果"游戏的原因——苹果会浮在水面上，让人们可以用嘴去咬。', category: '趣味知识', nutrition: '富含膳食纤维和维生素C', season: '9-11月', origin: '中亚地区', source: '食品科学研究', likes: 87 },
  { id: 4, title: '西瓜是蔬菜的亲戚', content: '西瓜实际上属于葫芦科，和黄瓜、南瓜是近亲。在美国俄克拉荷马州，西瓜甚至被定为州蔬菜！西瓜的果皮也是可以食用的，在一些国家会被腌制或炒菜。', category: '冷门知识', nutrition: '富含番茄红素和维生素A', season: '6-9月', origin: '非洲', source: '植物分类学', likes: 156 },
  { id: 5, title: '榴莲的神奇气味', content: '榴莲的独特气味来自于超过50种化学物质的组合，其中包括硫化物。有趣的是，榴莲在东南亚被称为"水果之王"，但因为气味太强烈，很多酒店和公共交通都禁止携带。', category: '趣味知识', nutrition: '高热量，富含维生素B和C', season: '5-8月', origin: '马来西亚', source: '食品化学研究', likes: 203 },
  { id: 6, title: '草莓不是真正的莓', content: '从植物学角度，草莓不是真正的浆果，而是"聚合果"。草莓表面的小颗粒才是真正的果实（瘦果），每颗草莓上大约有200个这样的小果实。', category: '水果科普', nutrition: '富含维生素C和抗氧化剂', season: '3-5月', origin: '欧洲', source: '植物学研究', likes: 145 },
  { id: 7, title: '芒果与毒藤是亲戚', content: '芒果属于漆树科，和毒藤、腰果是近亲。这就是为什么有些人接触芒果皮后会出现过敏反应，就像接触毒藤一样。所以吃芒果时最好削皮食用。', category: '健康贴士', nutrition: '富含维生素A、C和叶酸', season: '5-7月', origin: '印度', source: '过敏学研究', likes: 178 },
  { id: 8, title: '猕猴桃的维C之王', content: '猕猴桃的维生素C含量是橙子的两倍！一个中等大小的猕猴桃就能满足成年人一天所需的维生素C。而且猕猴桃原产于中国，1904年才被引进到新西兰。', category: '营养知识', nutrition: '维生素C含量极高，还含有维生素K', season: '9-11月', origin: '中国', source: '营养学研究', likes: 134 },
  { id: 9, title: '葡萄会爆炸', content: '把葡萄切成两半（保持一点皮连着）放入微波炉加热，会产生等离子体并发出火花。这是因为微波在两半葡萄之间形成了电磁场，请不要在家尝试！', category: '趣味知识', nutrition: '富含白藜芦醇和维生素K', season: '7-10月', origin: '地中海地区', source: '物理学实验', likes: 267 },
  { id: 10, title: '柠檬比草莓甜', content: '听起来不可思议，但柠檬实际上含有比草莓更多的糖分！柠檬约含2%的糖，而草莓约含1%。柠檬尝起来酸是因为它含有5-6%的柠檬酸，掩盖了甜味。', category: '冷门知识', nutrition: '富含维生素C和柠檬酸', season: '全年', origin: '东南亚', source: '食品成分分析', likes: 312 },
  { id: 11, title: '樱桃和杏仁是亲戚', content: '樱桃和杏仁都属于蔷薇科李属。如果你打开樱桃核，会发现里面的种子闻起来像杏仁。但注意：樱桃核含有氰苷，不能食用！', category: '水果科普', nutrition: '富含花青素和维生素C', season: '5-7月', origin: '欧洲和西亚', source: '植物学分类', likes: 89 },
  { id: 12, title: '火龙果来自仙人掌', content: '火龙果是仙人掌科植物的果实，它的花只在夜间开放，由蝙蝠和飞蛾来授粉。火龙果花非常大且美丽，被称为"月下美人"或"夜皇后"。', category: '水果科普', nutrition: '富含膳食纤维和镁', season: '5-11月', origin: '中美洲', source: '热带园艺学', likes: 167 },
  { id: 13, title: '橙子曾是奢侈品', content: '在17世纪的欧洲，橙子是极其珍贵的奢侈品，只有贵族才能享用。当时欧洲人建造了专门的"橘园"温室来种植这种来自东方的水果。', category: '历史故事', nutrition: '富含维生素C和类黄酮', season: '11-3月', origin: '中国南方', source: '水果历史研究', likes: 145 },
  { id: 14, title: '无花果里有黄蜂', content: '无花果需要专门的无花果黄蜂来授粉。雌性黄蜂会钻进无花果内部产卵并死在里面，然后被无花果的酶分解。但别担心，商业种植的无花果大多不需要授粉。', category: '冷门知识', nutrition: '富含膳食纤维和钾', season: '8-10月', origin: '中东', source: '生态学研究', likes: 234 },
  { id: 15, title: '椰子能救命', content: '在紧急情况下，椰子水曾被用作静脉注射液的替代品！因为椰子水是无菌的，而且其电解质成分与人体血浆相似。二战期间就有这样的医疗记录。', category: '趣味知识', nutrition: '富含电解质和钾', season: '全年', origin: '太平洋岛屿', source: '医学历史记录', likes: 289 },
  { id: 16, title: '蓝莓天然防腐', content: '蓝莓表面的白色粉末叫做"果霜"，是蓝莓自身分泌的天然蜡质，可以保护果实防止水分流失和细菌入侵。这层果霜是蓝莓新鲜的标志，不要用力擦掉！', category: '健康贴士', nutrition: '富含花青素，抗氧化能力极强', season: '6-8月', origin: '北美洲', source: '果实保鲜研究', likes: 156 },
  { id: 17, title: '牛油果的名字由来', content: '牛油果的英文名Avocado来自阿兹特克语"ahuacatl"，意思是"睾丸"，因为古人觉得牛油果的形状像睾丸，而且两个果实常常成对挂在树上。', category: '冷门知识', nutrition: '富含健康脂肪和维生素E', season: '全年', origin: '墨西哥', source: '语言学研究', likes: 198 },
  { id: 18, title: '石榴籽可以吃', content: '石榴的每一颗红宝石般的果粒里都有一颗小籽，这个籽是完全可以吃的！籽里含有丰富的纤维和营养物质。一个石榴大约有600-800颗果粒。', category: '营养知识', nutrition: '富含多酚和维生素K', season: '9-12月', origin: '伊朗', source: '营养学研究', likes: 123 },
  { id: 19, title: '荔枝壳能判断新鲜度', content: '新鲜荔枝的外壳是鲜红色的，摸起来有弹性。如果外壳变成褐色或者干硬，说明荔枝已经不新鲜了。荔枝采摘后很快就会变质，所以"一日色变，二日香变"。', category: '健康贴士', nutrition: '富含维生素C和多酚', season: '6-7月', origin: '中国南方', source: '水果保鲜研究', likes: 87 },
  { id: 20, title: '桃子和杏仁更像', content: '桃子的果核打开后，里面的种子闻起来和尝起来都很像杏仁。事实上，杏仁味的香料很多就是从这类种子中提取的。但是不要吃太多，因为含有微量氰化物。', category: '水果科普', nutrition: '富含维生素A和维生素C', season: '7-9月', origin: '中国', source: '植物化学研究', likes: 94 },
  { id: 21, title: '百香果的神奇结构', content: '百香果的内部结构非常独特：果肉包裹着种子形成一个个小囊，每个百香果里大约有250颗种子。它的花被称为"时计草花"，因为形状像钟表。', category: '水果科普', nutrition: '富含维生素A、C和膳食纤维', season: '7-9月', origin: '南美洲', source: '热带果树研究', likes: 112 },
  { id: 22, title: '柿子能做防水剂', content: '未成熟的柿子含有大量单宁，自古以来就被用来制作天然防水涂料"柿漆"。日本人用它来处理雨伞、渔网，甚至房屋木材，防水效果非常好。', category: '趣味知识', nutrition: '富含维生素A和膳食纤维', season: '10-12月', origin: '东亚', source: '传统工艺研究', likes: 143 },
  { id: 23, title: '杨梅的隐藏秘密', content: '杨梅没有外皮保护，表面的小颗粒其实是果肉。因为这种结构，杨梅非常容易藏虫子。吃之前用盐水浸泡，如果有小白虫浮出来，不要害怕，它们是无害的。', category: '健康贴士', nutrition: '富含维生素C和花青素', season: '6-7月', origin: '中国', source: '果实清洗研究', likes: 176 },
  { id: 24, title: '木瓜能嫩化肉类', content: '木瓜含有一种叫"木瓜蛋白酶"的物质，能分解蛋白质。这就是为什么木瓜可以用来嫩化肉类，很多嫩肉粉的主要成分就是木瓜蛋白酶。', category: '烹饪妙用', nutrition: '富含维生素C和木瓜蛋白酶', season: '全年', origin: '中美洲', source: '食品科学研究', likes: 167 },
  { id: 25, title: '山竹被称为水果皇后', content: '山竹在东南亚被称为"水果皇后"，与"水果之王"榴莲相对。传说吃完榴莲后吃山竹可以"降火"，因为山竹性寒。山竹果壳里的紫色汁液会永久染色，小心衣服！', category: '水果科普', nutrition: '富含叶酸和抗氧化物', season: '5-9月', origin: '马来西亚', source: '东南亚水果研究', likes: 189 },
  { id: 26, title: '龙眼的药用价值', content: '龙眼在中医里被称为"桂圆"，是补血安神的良药。新鲜龙眼晒干后就是桂圆干，营养更加浓缩。古人认为龙眼能"开胃益脾，养血安神"。', category: '健康贴士', nutrition: '富含铁和维生素B', season: '7-9月', origin: '中国南方', source: '中医典籍', likes: 98 },
  { id: 27, title: '枇杷叶能止咳', content: '枇杷不仅果实美味，叶子还是常用的中药材。枇杷叶含有苦杏仁苷，有止咳化痰的功效。著名的"川贝枇杷膏"就是用枇杷叶为主要原料制成的。', category: '健康贴士', nutrition: '富含胡萝卜素和维生素A', season: '5-6月', origin: '中国', source: '中医药研究', likes: 134 },
  { id: 28, title: '李子的文化寓意', content: '中国人用"桃李满天下"来形容老师培养了很多学生。李子在中国文化中代表着繁荣和多子多福。"瓜田李下"这个成语告诫人们要避嫌。', category: '历史故事', nutrition: '富含维生素C和钾', season: '6-9月', origin: '中国', source: '中华文化研究', likes: 87 },
  { id: 29, title: '释迦果像佛头', content: '释迦果因为外形酷似佛祖的头部（螺髻）而得名。它还有个名字叫"番荔枝"。释迦果成熟后会自然裂开，果肉像奶油一样细腻香甜。', category: '水果科普', nutrition: '富含维生素C和膳食纤维', season: '8-10月', origin: '南美洲', source: '热带水果研究', likes: 109 },
  { id: 30, title: '菠萝蜜世界最大', content: '菠萝蜜是世界上最大的树生水果，一个菠萝蜜可以重达40公斤！它和榴莲的果肉结构相似，但味道完全不同。菠萝蜜的木材还可以用来制作乐器。', category: '水果科普', nutrition: '富含维生素C和膳食纤维', season: '6-10月', origin: '印度', source: '热带果树研究', likes: 178 },
  { id: 31, title: '车厘子只是大樱桃', content: '车厘子就是樱桃的一种！"车厘子"是英文"Cherry"的音译。国产樱桃和进口车厘子在植物学上是同一物种，只是品种和产地不同，所以口感和价格有差异。', category: '冷门知识', nutrition: '富含铁和花青素', season: '5-7月（国产）', origin: '欧洲', source: '水果贸易研究', likes: 234 },
  { id: 32, title: '橘子的白丝别扔', content: '橘子瓣外面的白丝叫"橘络"，虽然口感有点苦涩，但它富含维生素P和纤维素。中医认为橘络能理气化痰，很多人把它当垃圾扔掉太可惜了。', category: '健康贴士', nutrition: '白丝富含维生素P', season: '10-1月', origin: '中国', source: '营养学研究', likes: 156 },
  { id: 33, title: '柚子能解酒吗', content: '虽然民间认为柚子能解酒，但科学研究表明柚子反而会影响酒精代谢。柚子含有的成分会抑制肝脏中分解酒精的酶，可能让醉酒时间更长！', category: '冷门知识', nutrition: '富含维生素C和钾', season: '10-12月', origin: '东南亚', source: '药物相互作用研究', likes: 198 },
  { id: 34, title: '香瓜和甜瓜的关系', content: '香瓜、甜瓜、哈密瓜其实都是同一种植物的不同品种！它们都属于"甜瓜"这个物种，只是因为品种不同，形状、颜色和口感各有差异。', category: '水果科普', nutrition: '富含维生素A和钾', season: '6-9月', origin: '非洲', source: '植物分类学', likes: 123 },
  { id: 35, title: '杨桃能看星星', content: '杨桃横切面是完美的五角星形状，所以英文叫它"Star Fruit"（星星水果）。杨桃含有神经毒素，肾功能不好的人不宜食用，可能会导致中毒。', category: '健康贴士', nutrition: '富含维生素C和钾', season: '7-12月', origin: '东南亚', source: '肾脏病学研究', likes: 167 },
  { id: 36, title: '桑葚古时能染布', content: '桑葚除了美味，古时候还被用来染布。桑葚汁液是天然的紫红色染料，吃桑葚后手指和嘴唇变紫就是这个原因。所以吃桑葚时小心弄脏衣服！', category: '趣味知识', nutrition: '富含花青素和铁', season: '4-6月', origin: '中国', source: '传统染料研究', likes: 134 },
  { id: 37, title: '黑加仑和葡萄没关系', content: '黑加仑（黑醋栗）虽然长得像葡萄，但它们完全不是同一种植物。黑加仑属于茶藨子科，而葡萄属于葡萄科。黑加仑的维生素C含量是橙子的4倍！', category: '水果科普', nutrition: '维生素C含量极高', season: '7-8月', origin: '欧洲', source: '植物分类学', likes: 112 },
  { id: 38, title: '蛇皮果的独特风味', content: '蛇皮果因外皮像蛇鳞而得名，是东南亚独有的水果。它的口感脆甜，略带发酵的酒香，第一次吃的人可能会不习惯。剥皮时要沿着鳞片纹路剥。', category: '水果科普', nutrition: '富含钙和维生素C', season: '全年', origin: '印尼', source: '热带水果研究', likes: 98 },
  { id: 39, title: '人参果不是仙果', content: '《西游记》里的人参果是虚构的，但现实中确实有叫"人参果"的水果。它原产于南美安第斯山脉，外形有点像茄子，味道清香，营养丰富。', category: '冷门知识', nutrition: '富含硒和维生素C', season: '7-10月', origin: '南美洲', source: '水果名称研究', likes: 145 },
  { id: 40, title: '红毛丹需要技巧', content: '红毛丹的正确吃法是沿着中间的缝隙轻轻掰开，而不是像荔枝那样用指甲剥。果肉和核之间有一层膜，吃的时候小心别把膜也吃进去，会有点苦涩。', category: '健康贴士', nutrition: '富含维生素C和铁', season: '5-9月', origin: '马来西亚', source: '水果食用指南', likes: 123 },
  { id: 41, title: '莲雾90%是水', content: '莲雾的含水量高达90%以上，是夏天解暑的好选择。它的热量很低，100克只有约35卡路里。莲雾底部越开、颜色越深，通常越甜。', category: '营养知识', nutrition: '低热量，富含水分和维生素C', season: '5-7月', origin: '马来半岛', source: '营养成分分析', likes: 87 },
  { id: 42, title: '番石榴种子能消化', content: '番石榴（芭乐）的小种子是可以直接吃的，而且富含膳食纤维。如果你嚼碎种子，还能释放更多的营养物质。但如果肠胃不好，建议还是吐掉。', category: '健康贴士', nutrition: '富含维生素C和膳食纤维', season: '全年', origin: '中美洲', source: '消化学研究', likes: 109 },
  { id: 43, title: '刺梨维C爆表', content: '刺梨是维生素C含量最高的水果之一，每100克含有高达2585毫克维生素C，是猕猴桃的10倍，柠檬的50倍！它主要产于贵州，被称为"维C之王"。', category: '营养知识', nutrition: '维生素C含量全水果最高', season: '8-10月', origin: '中国西南', source: '营养成分检测', likes: 234 },
  { id: 44, title: '黄皮能消食', content: '黄皮是岭南独有的夏季水果，有"饥食荔枝，饱食黄皮"的说法。黄皮有促进消化的作用，饭后吃一些能帮助消化，缓解胃胀。', category: '健康贴士', nutrition: '富含有机酸和维生素C', season: '6-8月', origin: '中国南方', source: '传统饮食研究', likes: 98 },
  { id: 45, title: '佛手柑只能看', content: '佛手柑因形状像佛手而得名，但它几乎没有果肉，不能像普通柑橘那样吃。它主要用来观赏、熏香或入药。佛手的香气非常清雅，古人用它来熏屋子。', category: '趣味知识', nutrition: '主要用于药用和香料', season: '10-12月', origin: '印度', source: '传统香料研究', likes: 156 },
  { id: 46, title: '树莓和覆盆子', content: '树莓和覆盆子在中国经常被混用，但严格来说覆盆子是野生品种，而树莓是人工培育的品种。它们都属于蔷薇科悬钩子属，营养价值相近。', category: '水果科普', nutrition: '富含花青素和鞣花酸', season: '5-8月', origin: '北半球温带地区', source: '植物分类学', likes: 87 },
  { id: 47, title: '酸角古老的零食', content: '酸角是一种非常古老的水果，在公元前4000年就有种植记录。它的果肉酸甜可口，可以直接吃，也常被加工成酸角糖或饮料。在云南特别受欢迎。', category: '历史故事', nutrition: '富含有机酸和矿物质', season: '12-3月', origin: '非洲', source: '水果考古研究', likes: 112 },
  { id: 48, title: '水蜜桃有绒毛的原因', content: '水蜜桃表面的绒毛是一种保护机制，能够减少水分蒸发，防止病虫害，还能反射部分阳光避免晒伤。绒毛越密说明桃子越新鲜，但吃之前最好洗净或削皮。', category: '水果科普', nutrition: '富含维生素C和钾', season: '6-9月', origin: '中国', source: '植物保护研究', likes: 134 },
  { id: 49, title: '番木瓜和木瓜不同', content: '我们常吃的其实是"番木瓜"，真正的"木瓜"是另一种植物，果实较小，主要用于药用和观赏。超市里标注的木瓜，学名其实是番木瓜。', category: '冷门知识', nutrition: '富含木瓜蛋白酶和维生素C', season: '全年', origin: '中美洲', source: '植物学分类', likes: 167 },
  { id: 50, title: '世界上最贵的水果', content: '日本的夕张蜜瓜曾拍出一对300万日元（约20万人民币）的天价！日本有送高档水果当礼物的传统，这些水果都是精心培育，外观和口感都是顶级的。', category: '趣味知识', nutrition: '富含维生素A和钾', season: '5-7月', origin: '日本北海道', source: '水果拍卖记录', likes: 345 }
]