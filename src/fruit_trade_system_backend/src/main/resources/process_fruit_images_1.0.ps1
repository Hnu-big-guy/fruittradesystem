<#
.SYNOPSIS
处理水果图片数据集，识别水果类型和质量等级，并调用上传接口

.DESCRIPTION
该脚本遍历指定目录下的水果图片，从文件夹名称获取质量等级，从文件名获取水果类型，
然后调用后端接口上传图片并添加商品信息

.PARAMETER DatasetPath
水果图片数据集的路径，默认值为：
D:\湖南大学文件\25秋\软件工程导论\水果交易智能管理系统的设计与实现\data\dataset1\train

.PARAMETER ApiUrl
后端上传图片接口的URL，默认值为：
http://localhost:8081/upload

.PARAMETER FruitApiUrl
后端添加水果商品接口的URL，默认值为：
http://localhost:8081/fruit/add

.PARAMETER MaxRetries
最大重试次数，默认值为 3

.PARAMETER StartId
起始ID，默认值为 176

.EXAMPLE
.process_fruit_images.ps1
使用默认参数处理图片

.EXAMPLE
.process_fruit_images.ps1 -DatasetPath "D:\custom\dataset\train" -ApiUrl "http://localhost:8080/upload"
使用自定义参数处理图片
#>

param (
    [string]$DatasetPath = "D:\湖南大学文件\25秋\软件工程导论\水果交易智能管理系统的设计与实现\data\dataset1",
    [string]$ApiUrl = "http://localhost:8081/upload",
    [string]$FruitApiUrl = "http://localhost:8081/fruit/add",
    [int]$MaxRetries = 3,
    [int]$StartId = 176
)

# 定义质量等级映射
$qualityMap = @{
    "bad" = "bad"
    "excellent" = "excellent"
    "fair" = "fair"
    "good" = "good"
    "poor" = "poor"
}

# 定义水果的中英文映射（根据您的数据集）
$fruitTypeMap = @{
    # 英文命名（您的数据集中有的）
    "apple" = "苹果"
    "banana" = "香蕉"
    "grape" = "葡萄"
    "orange" = "橙子"
    "water" = "西瓜"
    "watermelon" = "西瓜"
    
    # 中文命名（您的数据集中有的）
    "lemon" = "柠檬"
    "peach" = "桃子"
    "pear" = "梨"
    "durian" = "榴莲"
    "cherry" = "樱桃"
    "dragonfruit" = "火龙果"
    "avocado" = "牛油果"
    "pomegranate" = "石榴"
    "mango" = "芒果"
    "strawberry" = "草莓"
    "lychee" = "荔枝"
    "honeydew" = "哈密瓜"
    "coconut" = "椰子"
    "kiwi" = "猕猴桃"
    "pineapple" = "菠萝"
    "persimmon" = "柿子"
    "blueberry" = "蓝莓"
}

# 自动识别数据集中实际存在的水果类型
function Get-ActualFruitTypes {
    param(
        [string]$datasetPath
    )
    
    $actualFruits = @{}
    
    # 获取所有文件夹
    $folders = Get-ChildItem -Path $datasetPath -Directory -ErrorAction SilentlyContinue
    
    if (-not $folders) {
        Write-Warning "数据集路径中没有找到任何文件夹：$datasetPath"
        return $actualFruits
    }
    
    # 中文水果名称映射（用于匹配中文文件名）
    $chineseFruitMap = @{
        "柠檬" = "lemon"
        "桃子" = "peach"
        "梨" = "pear"
        "榴莲" = "durian"
        "樱桃" = "cherry"
        "橙子" = "orange"
        "火龙果" = "dragonfruit"
        "牛油果" = "avocado"
        "石榴" = "pomegranate"
        "芒果" = "mango"
        "苹果" = "apple"
        "草莓" = "strawberry"
        "荔枝" = "lychee"
        "葡萄" = "grape"
        "西瓜" = "watermelon"
        "香蕉" = "banana"
        "哈密瓜" = "honeydew"
        "椰子" = "coconut"
        "猕猴桃" = "kiwi"
        "菠萝" = "pineapple"
        "柿子" = "persimmon"
        "蓝莓" = "blueberry"
    }
    
    foreach ($folder in $folders) {
        # 获取该文件夹下的所有jpg文件
        $images = Get-ChildItem -Path $folder.FullName -Filter "*.jpg" -File -ErrorAction SilentlyContinue
        
        foreach ($image in $images) {
            $imageName = $image.BaseName.ToLower()  # 转换为小写方便匹配
            
            # 1. 先尝试匹配英文水果类型
            $matched = $false
            foreach ($fruitKey in $fruitTypeMap.Keys) {
                if ($imageName -match $fruitKey) {
                    if (-not $actualFruits.ContainsKey($fruitKey)) {
                        $actualFruits[$fruitKey] = @{
                            EnglishName = $fruitKey
                            ChineseName = $fruitTypeMap[$fruitKey]
                            Count = 1
                        }
                    } else {
                        $actualFruits[$fruitKey].Count++
                    }
                    $matched = $true
                    break
                }
            }
            
            # 2. 如果英文没匹配到，尝试匹配中文水果名称
            if (-not $matched) {
                foreach ($chineseName in $chineseFruitMap.Keys) {
                    if ($imageName -match $chineseName) {
                        $englishName = $chineseFruitMap[$chineseName]
                        if (-not $actualFruits.ContainsKey($englishName)) {
                            $actualFruits[$englishName] = @{
                                EnglishName = $englishName
                                ChineseName = $chineseName
                                Count = 1
                            }
                        } else {
                            $actualFruits[$englishName].Count++
                        }
                        $matched = $true
                        break
                    }
                }
            }
            
            # 3. 特殊处理water和watermelon
            if (-not $matched -and ($imageName -match "water")) {
                if (-not $actualFruits.ContainsKey("watermelon")) {
                    $actualFruits["watermelon"] = @{
                        EnglishName = "watermelon"
                        ChineseName = "西瓜"
                        Count = 1
                    }
                } else {
                    $actualFruits["watermelon"].Count++
                }
                $matched = $true
            }
            
            # 4. 如果都没匹配到，记录为未知水果
            if (-not $matched) {
                Write-Warning "无法识别图片中的水果类型：$imageName"
                if (-not $actualFruits.ContainsKey("unknown")) {
                    $actualFruits["unknown"] = @{
                        EnglishName = "unknown"
                        ChineseName = "未知水果"
                        Count = 1
                        FileNames = @($imageName)
                    }
                } else {
                    $actualFruits["unknown"].Count++
                    $actualFruits["unknown"].FileNames += $imageName
                }
            }
        }
    }
    
    return $actualFruits
}

# 检查数据集路径是否存在
if (-not (Test-Path -Path $DatasetPath -PathType Container)) {
    Write-Error "数据集路径不存在：$DatasetPath"
    exit 1
}

# 自动识别数据集中实际存在的水果类型
Write-Output "正在识别数据集中的水果类型..."
$actualFruitTypes = Get-ActualFruitTypes -datasetPath $DatasetPath

# 如果识别到的水果类型很少或没有，使用完整的22种水果
if ($actualFruitTypes.Count -eq 0 -or ($actualFruitTypes.Count -eq 1 -and $actualFruitTypes.ContainsKey("unknown"))) {
    Write-Warning "自动识别效果不佳，使用预设的22种水果类型"
    $actualFruitTypes = @{}
    foreach ($fruitKey in $fruitTypeMap.Keys) {
        $actualFruitTypes[$fruitKey] = @{
            EnglishName = $fruitKey
            ChineseName = $fruitTypeMap[$fruitKey]
            Count = 0
        }
    }
}

Write-Output "将处理的水果类型："
foreach ($fruit in $actualFruitTypes.Keys | Sort-Object) {
    if ($fruit -ne "unknown") {
        $fruitInfo = $actualFruitTypes[$fruit]
        Write-Output "  - $($fruitInfo.ChineseName) ($($fruitInfo.EnglishName)): $($fruitInfo.Count) 张图片"
    }
}

# 初始化计数器
$global:fruitId = $StartId
$processedCount = 0
$successCount = 0
$failedCount = 0

# 生成随机的product_no
function Generate-ProductNo {
    param(
        [string]$fruitType
    )
    $timestamp = [DateTimeOffset]::Now.ToUnixTimeMilliseconds()
    $random = Get-Random -Minimum 100000 -Maximum 999999
    $fruitCode = switch ($fruitType) {
        "apple" { "AP" }
        "banana" { "BN" }
        "grape" { "GP" }
        "orange" { "OG" }
        "watermelon" { "WM" }
        "lemon" { "LM" }
        "peach" { "PC" }
        "pear" { "PR" }
        "durian" { "DR" }
        "cherry" { "CH" }
        "dragonfruit" { "DF" }
        "avocado" { "AV" }
        "pomegranate" { "PG" }
        "mango" { "MG" }
        "strawberry" { "SB" }
        "lychee" { "LC" }
        "honeydew" { "HD" }
        "coconut" { "CC" }
        "kiwi" { "KW" }
        "pineapple" { "PP" }
        "persimmon" { "PS" }
        "blueberry" { "BB" }
        default { "FR" }
    }
    return "$($fruitCode)$timestamp$random"
}

# 生成中文名称
function Generate-ChineseName {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    $qualityChinese = @{
        "excellent" = "特级"
        "good" = "优质"
        "fair" = "一般"
        "poor" = "次级"
        "bad" = "烂"
    }
    
    $fruitTypeChinese = $fruitTypeMap[$fruitType]
    if (-not $fruitTypeChinese) {
        $fruitTypeChinese = $fruitType
    }
    
    $qualityChineseName = $qualityChinese[$quality]
    
    if ($qualityChineseName) {
        return "$qualityChineseName$fruitTypeChinese"
    } else {
        return $fruitTypeChinese
    }
}

# 生成副标题
function Generate-Subtitle {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    $qualityDescriptions = @{
        "excellent" = "精选特级品质，果形完美"
        "good" = "优质果源，新鲜采摘"
        "fair" = "新鲜供应，性价比高"
        "poor" = "实惠装，适合家庭"
        "bad" = "促销装，适合加工"
    }
    
    $fruitDetails = @{
        "apple" = "红富士苹果，脆甜多汁"
        "banana" = "进口香蕉，软糯香甜"
        "grape" = "巨峰葡萄，酸甜可口"
        "orange" = "赣南脐橙，鲜甜多汁"
        "watermelon" = "海南麒麟瓜，皮薄汁多"
        "lemon" = "安岳柠檬，香气浓郁"
        "peach" = "水蜜桃，汁水丰富"
        "pear" = "库尔勒香梨，细腻无渣"
        "durian" = "泰国金枕榴莲，浓郁香甜"
        "cherry" = "大连樱桃，脆甜可口"
        "dragonfruit" = "越南火龙果，清甜可口"
        "avocado" = "墨西哥牛油果，营养丰富"
        "pomegranate" = "云南石榴，籽粒饱满"
        "mango" = "广西芒果，果香浓郁"
        "strawberry" = "奶油草莓，香甜浓郁"
        "lychee" = "广东荔枝，晶莹剔透"
        "honeydew" = "新疆哈密瓜，香甜脆爽"
        "coconut" = "泰国椰子，椰香浓郁"
        "kiwi" = "奇异果，酸甜适中"
        "pineapple" = "海南菠萝，香甜不涩"
        "persimmon" = "陕西柿子，软糯香甜"
        "blueberry" = "智利蓝莓，果实饱满"
    }
    
    $fruitDetail = $fruitDetails[$fruitType]
    $qualityDescription = $qualityDescriptions[$quality]
    
    if ($fruitDetail -and $qualityDescription) {
        return "$qualityDescription，$fruitDetail"
    } elseif ($fruitDetail) {
        return $fruitDetail
    } elseif ($qualityDescription) {
        return $qualityDescription
    } else {
        return "新鲜水果，品质保证"
    }
}

# 生成详情描述
function Generate-Detail {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    # 水果描述映射
    $fruitDetails = @{
        "apple" = "红富士苹果，产自陕西黄土高原，海拔高，日照充足。果形端正，果面光滑细腻，色泽鲜艳。果肉淡黄色，肉质细脆致密，汁多味甜，有浓郁的苹果香味。富含维生素C、膳食纤维和多种微量元素，有助于促进消化、美容养颜。"
        "banana" = "进口香蕉，来自菲律宾优质产区。果实饱满，果皮金黄色，果肉乳白色。口感软糯香甜，带有独特的香蕉风味。富含钾元素，有助于维持血压稳定；维生素B6含量丰富，有助于改善神经系统功能。"
        "grape" = "巨峰葡萄，产自新疆吐鲁番。果实硕大，呈紫黑色，果粉均匀。果肉柔软多汁，酸甜适中，有浓郁的葡萄香气。富含白藜芦醇、花青素等抗氧化物质，有助于延缓衰老、保护心血管健康。"
        "orange" = "赣南脐橙，中国国家地理标志产品。果实呈椭圆形，果皮橙红色，光滑细腻。果肉橙黄色，脆嫩化渣，汁多味甜，带有独特的橙香。富含维生素C、胡萝卜素和膳食纤维，有助于增强免疫力和促进消化。"
        "watermelon" = "海南麒麟瓜，采用吊蔓栽培技术。瓜形圆整，瓜皮薄而坚韧，花纹清晰。瓜肉鲜红，肉质细脆，汁多味甜，含糖量高。富含番茄红素、瓜氨酸和多种维生素，有助于消暑解渴、利尿消肿。"
        "lemon" = "安岳柠檬，中国柠檬之乡。果实椭圆形，果皮鲜黄色，油胞细密。果肉淡黄色，汁多味酸，香气浓郁。富含柠檬酸、维生素C和类黄酮，有助于美白肌肤、促进新陈代谢。"
        "peach" = "阳山水蜜桃，江苏特产。果实圆形，果顶平圆，果皮乳白色带红晕。果肉白色，近核处紫红色，肉质柔软，汁液丰富，香甜如蜜。富含铁质和果胶，有助于补血养颜、改善便秘。"
        "pear" = "库尔勒香梨，新疆特产。果实小巧，呈纺锤形，果皮黄绿色带红晕。果肉白色，肉质细嫩，汁多味甜，石细胞少，入口即化。有润肺止咳、清热化痰的功效，秋季食用尤为适宜。"
        "durian" = "泰国金枕榴莲，树熟采摘。果实卵圆形，果刺粗大。果肉淡黄色，质地绵密，味道浓郁香甜。营养丰富，富含蛋白质、脂肪和多种维生素，号称'水果之王'。"
        "cherry" = "大连樱桃，温室栽培。果实心脏形，果皮深红色，光亮如珠。果肉硬脆，汁多味甜，核小肉厚。富含铁元素和花青素，有助于补血益气、缓解疲劳。"
        "dragonfruit" = "越南红心火龙果。果实椭圆形，果皮粉红色，鳞片鲜绿色。果肉紫红色，布满了黑色的小籽，口感清甜，有芝麻般的脆感。富含植物性白蛋白和花青素，有助于排毒护胃、抗氧化。"
        "avocado" = "墨西哥哈斯牛油果。果实梨形，果皮深绿色。果肉黄绿色，质地细腻，有黄油般的口感。富含不饱和脂肪酸和多种维生素，是健康的脂肪来源。"
        "pomegranate" = "云南软籽石榴，突尼斯品种。果实近球形，果皮鲜红色。籽粒深红色，晶莹剔透，汁多味甜，籽软可食。富含石榴多酚和花青素，有助于抗衰老、保护心血管。"
        "mango" = "广西芒果，产自百色地区。果实呈椭圆形，果皮橙黄色带红晕。果肉橙黄色，肉质细滑，纤维少，香甜浓郁。富含维生素A、维生素C和胡萝卜素，有助于保护视力、增强免疫力。"
        "strawberry" = "奶油草莓，采用无土栽培技术。果实圆锥形，色泽鲜红亮丽，表面籽粒均匀。果肉粉白色，口感细腻，香甜浓郁，带有奶油般的丝滑口感。富含维生素C、鞣花酸和花青素，有助于美白肌肤、抗氧化。"
        "lychee" = "广东妃子笑荔枝。果实心形，果皮红绿相间。果肉乳白色，晶莹剔透，汁多味甜，有独特的荔枝香气。富含维生素C和葡萄糖，有助于补充能量、美容养颜。"
        "honeydew" = "新疆哈密瓜，传统品种。果实椭圆形，果皮黄绿色带网纹。果肉橙红色，肉质脆嫩，香甜多汁，含糖量高。富含维生素C和胡萝卜素，有助于清热解暑、补充水分。"
        "coconut" = "泰国香水椰。果实圆形，椰汁清甜可口，带有独特的芋头香气。椰肉雪白细腻，香脆可口。富含电解质和月桂酸，有助于补充水分、增强免疫力。"
        "kiwi" = "新西兰奇异果，黄金品种。果实椭圆形，果皮黄褐色，果肉金黄色。口感酸甜适中，带有热带水果的复合香气。维生素C含量是橙子的2-3倍，还含有叶酸和膳食纤维。"
        "pineapple" = "海南菠萝，经过特殊技术处理不涩口。果实呈圆筒形，果眼浅平。果肉金黄色，纤维细腻，酸甜可口，香气浓郁。伴有菠萝蛋白酶，有助于分解蛋白质、促进消化吸收。"
        "persimmon" = "陕西富平尖柿。果实圆锥形，果皮橙红色。果肉橙黄色，质地柔软，汁液丰富，味甜如蜜。伴有维生素A和果胶，有助于保护视力、润肠通便。"
        "blueberry" = "智利蓝莓，有机种植。果实圆球形，果皮深蓝色，果粉均匀。果肉细腻，酸甜可口。花青素含量极高，是天然的抗氧化剂，有助于保护视力、改善记忆力。"
    }
    
    # 质量描述映射
    $qualityDetails = @{
        "excellent" = "【特级品质】精选果园最优果品，大小均匀一致，色泽鲜艳亮丽，果形完美端正，表面无任何瑕疵或损伤。采用先进的冷链运输，确保新鲜度达到最佳状态。适合高端送礼、商务接待等场合。"
        "good" = "【优质等级】挑选自优质果园，新鲜采摘，果形完整饱满，色泽自然美观，表面无明显瑕疵。采用标准保鲜包装，保证口感和营养。适合家庭日常食用、朋友聚会分享。"
        "fair" = "【标准等级】新鲜供应，品质稳定，果形基本端正，色泽正常，允许有轻微的自然生长痕迹。采用环保包装，经济实惠。适合日常消费、批量采购。"
        "poor" = "【普通等级】外观略有瑕疵或大小不均，但不影响食用口感和营养价值。可能有个别果皮擦伤或形状不规则的情况。适合预算有限、注重实惠的消费者，也适合制作果汁、果酱等加工用途。"
        "bad" = "【次级等级】外观有明显瑕疵，包括擦伤、轻微压伤、形状不规则等，但内部果肉完好。价格实惠，适合即时食用或加工使用。不建议长期储存，收到后请尽快食用。"
    }
    
    $fruitDetail = $fruitDetails[$fruitType]
    $qualityDetail = $qualityDetails[$quality]
    
    if ($fruitDetail -and $qualityDetail) {
        return "$fruitDetail`n`n$qualityDetail"
    } elseif ($fruitDetail) {
        return $fruitDetail
    } else {
        $chineseName = $fruitTypeMap[$fruitType]
        if ($chineseName) {
            return "新鲜$chineseName，产自优质果园，采用科学的种植和采收技术，确保水果的新鲜度和营养价值。富含多种维生素和矿物质，是健康饮食的理想选择。"
        } else {
            return "新鲜水果，产自优质果园，采用科学的种植和采收技术，确保水果的新鲜度和营养价值。富含多种维生素和矿物质，是健康饮食的理想选择。"
        }
    }
}

# 生成随机价格（元/斤或元/个）
function Generate-Price {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    # 基础价格映射（元/斤或元/个）
    $basePrices = @{
        "apple" = @{"excellent" = 15.90; "good" = 12.90; "fair" = 9.90; "poor" = 6.90; "bad" = 4.90}
        "banana" = @{"excellent" = 8.90; "good" = 7.90; "fair" = 6.90; "poor" = 4.90; "bad" = 2.90}
        "grape" = @{"excellent" = 25.90; "good" = 19.90; "fair" = 15.90; "poor" = 10.90; "bad" = 6.90}
        "orange" = @{"excellent" = 12.90; "good" = 10.90; "fair" = 8.90; "poor" = 5.90; "bad" = 3.90}
        "watermelon" = @{"excellent" = 6.90; "good" = 5.90; "fair" = 4.90; "poor" = 3.90; "bad" = 1.90}
        "lemon" = @{"excellent" = 12.90; "good" = 9.90; "fair" = 7.90; "poor" = 4.90; "bad" = 2.90}
        "peach" = @{"excellent" = 16.90; "good" = 13.90; "fair" = 10.90; "poor" = 7.90; "bad" = 4.90}
        "pear" = @{"excellent" = 14.90; "good" = 11.90; "fair" = 8.90; "poor" = 5.90; "bad" = 3.90}
        "durian" = @{"excellent" = 85.90; "good" = 68.90; "fair" = 55.90; "poor" = 42.90; "bad" = 28.90}
        "cherry" = @{"excellent" = 45.90; "good" = 38.90; "fair" = 32.90; "poor" = 25.90; "bad" = 15.90}
        "dragonfruit" = @{"excellent" = 32.90; "good" = 26.90; "fair" = 22.90; "poor" = 18.90; "bad" = 12.90}
        "avocado" = @{"excellent" = 28.90; "good" = 22.90; "fair" = 18.90; "poor" = 14.90; "bad" = 9.90}
        "pomegranate" = @{"excellent" = 26.90; "good" = 22.90; "fair" = 18.90; "poor" = 14.90; "bad" = 9.90}
        "mango" = @{"excellent" = 28.90; "good" = 22.90; "fair" = 17.90; "poor" = 12.90; "bad" = 7.90}
        "strawberry" = @{"excellent" = 35.90; "good" = 28.90; "fair" = 22.90; "poor" = 16.90; "bad" = 9.90}
        "lychee" = @{"excellent" = 38.90; "good" = 32.90; "fair" = 28.90; "poor" = 22.90; "bad" = 15.90}
        "honeydew" = @{"excellent" = 9.90; "good" = 7.90; "fair" = 5.90; "poor" = 3.90; "bad" = 1.90}
        "coconut" = @{"excellent" = 18.90; "good" = 15.90; "fair" = 12.90; "poor" = 9.90; "bad" = 6.90}
        "kiwi" = @{"excellent" = 24.90; "good" = 19.90; "fair" = 14.90; "poor" = 9.90; "bad" = 5.90}
        "pineapple" = @{"excellent" = 22.90; "good" = 18.90; "fair" = 14.90; "poor" = 9.90; "bad" = 5.90}
        "persimmon" = @{"excellent" = 14.90; "good" = 11.90; "fair" = 8.90; "poor" = 5.90; "bad" = 3.90}
        "blueberry" = @{"excellent" = 58.90; "good" = 48.90; "fair" = 38.90; "poor" = 28.90; "bad" = 18.90}
    }
    
    $basePrice = $basePrices[$fruitType][$quality]
    if ($basePrice) {
        # 在基础价格上随机波动±5%
        $randomOffset = (Get-Random -Minimum -5 -Maximum 6) / 100 * $basePrice
        $price = [math]::Round($basePrice + $randomOffset, 2)
        # 确保价格不为0或负数
        return [math]::Max($price, 0.01)
    } else {
        # 如果没有对应价格，生成一个合理的价格
        $price = [math]::Round(10.0 + (Get-Random -Maximum 50), 2)
        return [math]::Max($price, 0.01)
    }
}

# 生成重量（千克）
function Generate-Weight {
    param(
        [string]$fruitType
    )
    
    $weights = @{
        "apple" = 0.20  # 苹果约200克
        "banana" = 0.15  # 香蕉约150克
        "grape" = 0.50  # 葡萄约500克（一斤装）
        "orange" = 0.18  # 橙子约180克
        "watermelon" = 5.00  # 西瓜约5公斤
        "lemon" = 0.10  # 柠檬约100克
        "peach" = 0.18  # 桃子约180克
        "pear" = 0.25  # 梨约250克
        "durian" = 2.00  # 榴莲约2公斤
        "cherry" = 0.25  # 樱桃约250克（一盒）
        "dragonfruit" = 0.50  # 火龙果约500克
        "avocado" = 0.20  # 牛油果约200克
        "pomegranate" = 0.35  # 石榴约350克
        "mango" = 0.30  # 芒果约300克
        "strawberry" = 0.25  # 草莓约250克（一盒）
        "lychee" = 0.50  # 荔枝约500克
        "honeydew" = 2.50  # 哈密瓜约2.5公斤
        "coconut" = 1.50  # 椰子约1.5公斤
        "kiwi" = 0.10  # 猕猴桃约100克
        "pineapple" = 1.20  # 菠萝约1.2公斤
        "persimmon" = 0.15  # 柿子约150克
        "blueberry" = 0.125  # 蓝莓约125克（一盒）
    }
    
    $baseWeight = $weights[$fruitType]
    if ($baseWeight) {
        # 随机波动±10%
        $randomFactor = (Get-Random -Minimum 90 -Maximum 110) / 100
        $weight = [math]::Round($baseWeight * $randomFactor, 3)
        # 确保重量不为0
        return [math]::Max($weight, 0.001)
    } else {
        $weight = [math]::Round(0.5 + (Get-Random -Maximum 5) / 10, 3)
        return [math]::Max($weight, 0.001)
    }
}

# 生成库存
function Generate-Stock {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    # 不同品质和水果的库存基数不同
    $baseStocks = @{
        "excellent" = 50
        "good" = 100
        "fair" = 200
        "poor" = 150
        "bad" = 80
    }
    
    # 易腐水果库存较少
    $perishableFruits = @("strawberry", "grape", "blueberry", "cherry", "lychee", "banana", "peach", "mango")
    if ($fruitType -in $perishableFruits) {
        $adjustment = 0.7  # 减少30%库存
    } else {
        $adjustment = 1.0
    }
    
    $baseStock = $baseStocks[$quality]
    if ($baseStock) {
        # 随机波动±20%
        $randomOffset = Get-Random -Minimum -20 -Maximum 21
        $stock = [math]::Round(($baseStock + $randomOffset) * $adjustment)
        # 确保库存不为负数且至少为1
        return [math]::Max($stock, 1)
    } else {
        $stock = 100 + (Get-Random -Maximum 200)
        return [math]::Max($stock, 1)
    }
}

# 生成单位
function Generate-Unit {
    param(
        [string]$fruitType
    )
    
    # 按个卖的水果
    $byPiece = @("watermelon", "pineapple", "durian", "honeydew", "coconut", "dragonfruit", "pomegranate")
    # 按盒卖的水果
    $byBox = @("strawberry", "grape", "blueberry", "cherry")
    # 按斤卖的水果
    $byJin = @("apple", "banana", "orange", "pear", "mango", "peach", "kiwi", "lemon", "persimmon", "avocado", "lychee")
    
    if ($fruitType -in $byPiece) {
        return "个"
    } elseif ($fruitType -in $byBox) {
        return "盒"
    } else {
        return "斤"
    }
}

# 生成规格
function Generate-Specification {
    param(
        [string]$fruitType,
        [string]$quality
    )
    
    $specs = @{
        "apple" = "红富士，单果重180-220g"
        "banana" = "进口蕉，单把重1.5-2kg"
        "grape" = "巨峰葡萄，果粒直径18-22mm，单盒500g"
        "orange" = "赣南脐橙，单果重200-250g"
        "watermelon" = "麒麟瓜，单果重4-6kg"
        "lemon" = "安岳柠檬，单果重80-120g"
        "peach" = "阳山水蜜桃，单果重180-220g"
        "pear" = "库尔勒香梨，单果重100-120g"
        "durian" = "泰国金枕，单果重1.8-2.5kg"
        "cherry" = "大连樱桃，单果重8-10g，单盒250g"
        "dragonfruit" = "红心火龙果，单果重450-550g"
        "avocado" = "墨西哥牛油果，单果重180-220g"
        "pomegranate" = "软籽石榴，单果重350-450g"
        "mango" = "广西芒果，单果重300-400g"
        "strawberry" = "奶油草莓，单果重15-20g，单盒250g"
        "lychee" = "妃子笑荔枝，单果重20-25g"
        "honeydew" = "新疆哈密瓜，单果重2-3kg"
        "coconut" = "泰国香水椰，单果重1.3-1.8kg"
        "kiwi" = "新西兰金果，单果重80-100g"
        "pineapple" = "海南菠萝，单果重1-1.5kg"
        "persimmon" = "富平尖柿，单果重130-180g"
        "blueberry" = "智利蓝莓，果粒直径14-18mm，单盒125g"
    }
    
    $baseSpec = $specs[$fruitType]
    if ($baseSpec) {
        return $baseSpec
    } else {
        return "标准规格，新鲜采摘"
    }
}

# 生成保质期（天）
function Generate-ShelfLife {
    param(
        [string]$fruitType
    )
    
    $shelfLives = @{
        "apple" = 30
        "banana" = 7
        "grape" = 5
        "orange" = 21
        "watermelon" = 14
        "lemon" = 30
        "peach" = 5
        "pear" = 21
        "durian" = 3
        "cherry" = 5
        "dragonfruit" = 10
        "avocado" = 7
        "pomegranate" = 21
        "mango" = 10
        "strawberry" = 3
        "lychee" = 5
        "honeydew" = 10
        "coconut" = 14
        "kiwi" = 14
        "pineapple" = 7
        "persimmon" = 7
        "blueberry" = 7
    }
    
    $shelfLife = $shelfLives[$fruitType]
    if ($shelfLife) {
        return $shelfLife
    } else {
        return 7
    }
}

# 生成产地
function Generate-OriginPlace {
    param(
        [string]$fruitType
    )
    
    $origins = @{
        "apple" = "陕西省延安市"
        "banana" = "菲律宾棉兰老岛"
        "grape" = "新疆维吾尔自治区吐鲁番市"
        "orange" = "江西省赣州市"
        "watermelon" = "海南省三亚市"
        "lemon" = "四川省资阳市安岳县"
        "peach" = "江苏省无锡市阳山镇"
        "pear" = "新疆维吾尔自治区库尔勒市"
        "durian" = "泰国尖竹汶府"
        "cherry" = "辽宁省大连市"
        "dragonfruit" = "越南平顺省"
        "avocado" = "墨西哥米却肯州"
        "pomegranate" = "云南省红河哈尼族彝族自治州"
        "mango" = "广西壮族自治区百色市"
        "strawberry" = "辽宁省大连市"
        "lychee" = "广东省茂名市"
        "honeydew" = "新疆维吾尔自治区哈密市"
        "coconut" = "泰国春蓬府"
        "kiwi" = "新西兰普伦蒂湾"
        "pineapple" = "海南省文昌市"
        "persimmon" = "陕西省渭南市富平县"
        "blueberry" = "智利科金博大区"
    }
    
    $origin = $origins[$fruitType]
    if ($origin) {
        return $origin
    } else {
        return "中国"
    }
}

# 生成营养信息
function Generate-NutritionInfo {
    param(
        [string]$fruitType
    )
    
    $nutritions = @{
        "apple" = "每100克含：能量52千卡、碳水化合物13.8克、膳食纤维2.4克、维生素C4毫克、钾119毫克"
        "banana" = "每100克含：能量89千卡、碳水化合物22.8克、膳食纤维2.6克、维生素B6 0.4毫克、钾358毫克"
        "grape" = "每100克含：能量69千卡、碳水化合物18.1克、维生素C10毫克、白藜芦醇0.5-2毫克、钾191毫克"
        "orange" = "每100克含：能量47千卡、碳水化合物11.8克、维生素C53毫克、膳食纤维2.4克、钾181毫克"
        "watermelon" = "每100克含：能量30千卡、碳水化合物7.6克、番茄红素4.5毫克、维生素C8毫克、瓜氨酸0.7克"
        "lemon" = "每100克含：能量29千卡、碳水化合物9.3克、维生素C53毫克、柠檬酸5克、钾138毫克"
        "peach" = "每100克含：能量39千卡、碳水化合物9.5克、维生素C6.6毫克、钾190毫克、铁0.3毫克"
        "pear" = "每100克含：能量42千卡、碳水化合物10.6克、膳食纤维3.1克、维生素C4毫克、钾116毫克"
        "durian" = "每100克含：能量147千卡、蛋白质1.5克、脂肪5.3克、碳水化合物27克、维生素C20毫克"
        "cherry" = "每100克含：能量63千卡、碳水化合物16克、维生素C7毫克、铁0.4毫克、花青素80毫克"
        "dragonfruit" = "每100克含：能量60千卡、碳水化合物13克、膳食纤维1.6克、维生素C3毫克、镁29毫克"
        "avocado" = "每100克含：能量160千卡、脂肪15克、膳食纤维7克、维生素C10毫克、钾485毫克"
        "pomegranate" = "每100克含：能量83千卡、碳水化合物18.7克、维生素C10毫克、维生素K16微克、钾236毫克"
        "mango" = "每100克含：能量60千卡、碳水化合物15克、维生素A54微克、维生素C36毫克、叶酸43微克"
        "strawberry" = "每100克含：能量32千卡、碳水化合物7.7克、维生素C59毫克、叶酸24微克、钾153毫克"
        "lychee" = "每100克含：能量66千卡、碳水化合物16.5克、维生素C71毫克、维生素B6 0.1毫克、钾171毫克"
        "honeydew" = "每100克含：能量36千卡、碳水化合物9.1克、维生素C18毫克、胡萝卜素202微克、钾228毫克"
        "coconut" = "每100克含：能量354千卡、脂肪33克、碳水化合物15克、膳食纤维9克、锰1.5毫克"
        "kiwi" = "每100克含：能量61千卡、碳水化合物14.7克、维生素C92毫克、维生素K40微克、叶酸25微克"
        "pineapple" = "每100克含：能量50千卡、碳水化合物13.1克、维生素C48毫克、锰0.9毫克、蛋白酶89单位"
        "persimmon" = "每100克含：能量70千卡、碳水化合物18.6克、维生素A81微克、维生素C7.5毫克、锰0.4毫克"
        "blueberry" = "每100克含：能量57千卡、碳水化合物14.5克、维生素C9.7毫克、花青素163毫克、锰0.3毫克"
    }
    
    $nutrition = $nutritions[$fruitType]
    if ($nutrition) {
        return $nutrition
    } else {
        $chineseName = $fruitTypeMap[$fruitType]
        if ($chineseName) {
            return "新鲜$chineseName富含维生素、矿物质和膳食纤维，低热量，营养丰富"
        } else {
            return "富含维生素、矿物质和膳食纤维，低热量，营养丰富"
        }
    }
}

# 生成储存方式
function Generate-StorageMethod {
    param(
        [string]$fruitType
    )
    
    $storageMethods = @{
        "apple" = "常温保存7天，冷藏可保存30天。避免与香蕉、猕猴桃等释放乙烯的水果混放。"
        "banana" = "常温保存，避免冷藏（会使果皮变黑）。成熟后尽快食用，如需延缓成熟，可用保鲜膜包裹根部。"
        "grape" = "冷藏保存，建议用保鲜袋包装防止水分流失。最佳保存温度0-2°C，可保存5-7天。"
        "orange" = "常温通风处保存，避免阳光直射。冷藏可延长保存时间至2-3周。"
        "watermelon" = "完整西瓜常温保存，切开后需用保鲜膜包裹冷藏，24小时内食用完毕。"
        "lemon" = "冷藏保存，最佳保存温度4-8°C。也可切片冷冻保存。"
        "peach" = "未成熟时常温保存，成熟后冷藏可延缓进一步成熟。最佳保存温度0-5°C。"
        "pear" = "常温或冷藏保存，最佳保存温度0-5°C。避免与苹果等释放乙烯的水果混放。"
        "durian" = "冷藏保存，去壳后用保鲜盒密封，可保存2-3天。也可冷冻保存更长时间。"
        "cherry" = "冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。"
        "dragonfruit" = "冷藏保存，最佳保存温度5-7°C。切开后需用保鲜膜包裹，2天内食用完毕。"
        "avocado" = "未成熟时常温保存，成熟后冷藏可延缓进一步成熟。"
        "pomegranate" = "冷藏保存，可保存2-3周。完整的石榴比剥开的石榴保存时间更长。"
        "mango" = "未成熟时常温保存，成熟后冷藏可延缓进一步成熟。"
        "strawberry" = "冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，3天内食用完毕。"
        "lychee" = "冷藏保存，用保鲜袋包装防止水分流失。最佳保存温度2-5°C，5天内食用完毕。"
        "honeydew" = "完整瓜常温保存，切开后需用保鲜膜包裹冷藏，3天内食用完毕。"
        "coconut" = "完整椰子常温保存，开口后需冷藏并在24小时内饮用完毕。"
        "kiwi" = "冷藏保存，最佳保存温度0-2°C。与苹果、香蕉分开存放，避免加速成熟。"
        "pineapple" = "未切开常温保存，切开后需用保鲜膜包裹冷藏，2天内食用完毕。"
        "persimmon" = "未成熟时常温保存，成熟后冷藏可延缓进一步成熟。"
        "blueberry" = "冷藏保存，不要清洗。用有孔的保鲜盒存放，最佳保存温度0-2°C，7天内食用完毕。"
    }
    
    $storageMethod = $storageMethods[$fruitType]
    if ($storageMethod) {
        return $storageMethod
    } else {
        return "建议冷藏保存，最佳保存温度0-5°C。避免阳光直射和高温环境。"
    }
}

# 对字符串进行SQL转义
function Escape-SqlString {
    param([string]$value)
    if ([string]::IsNullOrEmpty($value)) { return "NULL" }
    return "'$($value.Replace("'", "''"))'"
}

# 获取所有质量等级文件夹
# 原代码：$qualityFolders = Get-ChildItem -Path $DatasetPath -Directory

# 修改为：先获取split文件夹（train/val），再获取每个split下的质量等级文件夹
$splitFolders = Get-ChildItem -Path $DatasetPath -Directory | Where-Object { $_.Name -in @("train", "val") }

if ($splitFolders.Count -eq 0) {
    Write-Warning "在数据集路径下没有找到train或val文件夹：$DatasetPath"
    Write-Warning "将尝试直接在当前路径下查找质量等级文件夹"
    $splitFolders = @(@{FullName = $DatasetPath; Name = "default"})
}

# 创建SQL输出文件
$outputFile = "fruit_insert_statements.sql"
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

# 添加文件头部注释
Add-Content -Path $outputFile -Value "-- 水果商品数据插入语句"
Add-Content -Path $outputFile -Value "-- 生成时间: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Add-Content -Path $outputFile -Value "-- 数据集路径: $DatasetPath"
Add-Content -Path $outputFile -Value "-- 支持的水果类型: $(($actualFruitTypes.Keys | Where-Object { $_ -ne 'unknown' } | ForEach-Object { $actualFruitTypes[$_].ChineseName }) -join ', '))"
Add-Content -Path $outputFile -Value "`n"

# 遍历每个split文件夹（train/val）
foreach ($splitFolder in $splitFolders) {
    $splitName = $splitFolder.Name
    Write-Output "`n处理数据集分割：$splitName"
    
    # 获取该split下的所有质量等级文件夹
    $qualityFolders = Get-ChildItem -Path $splitFolder.FullName -Directory
    
    # 遍历每个质量等级文件夹
    foreach ($qualityFolder in $qualityFolders) {
        $quality = $qualityFolder.Name
        Write-Output "  处理质量等级：$quality"
        
        # 检查质量等级是否在映射中
        if (-not $qualityMap.ContainsKey($quality)) {
            Write-Warning "未知的质量等级：$quality，跳过该文件夹"
            continue
        }
        
        # 获取该质量等级下的所有图片
        $images = Get-ChildItem -Path $qualityFolder.FullName -Filter "*.jpg" -File
        
        Write-Output "    找到 $($images.Count) 张图片"
        
        # 遍历每张图片
        foreach ($image in $images) {
            $imageName = $image.BaseName.ToLower()
            $imagePath = $image.FullName
            
            Write-Output "    处理图片：$imageName.jpg"
            
            # 识别水果类型
            $fruitTypeEnglish = $null
            $fruitTypeChinese = $null
            
            # 1. 特殊处理water和watermelon
            if (-not $fruitTypeEnglish -and ($imageName -match "water")) {
                $fruitTypeEnglish = "watermelon"
                $fruitTypeChinese = "西瓜"
            }
            
            # 2. 如果英文没匹配到，尝试匹配中文水果名称
            if (-not $fruitTypeEnglish) {
                $chineseFruitMap = @{
                    "柠檬" = "lemon"
                    "桃子" = "peach"
                    "梨" = "pear"
                    "榴莲" = "durian"
                    "樱桃" = "cherry"
                    "橙子" = "orange"
                    "火龙果" = "dragonfruit"
                    "牛油果" = "avocado"
                    "石榴" = "pomegranate"
                    "芒果" = "mango"
                    "苹果" = "apple"
                    "草莓" = "strawberry"
                    "荔枝" = "lychee"
                    "葡萄" = "grape"
                    "西瓜" = "watermelon"
                    "香蕉" = "banana"
                    "哈密瓜" = "honeydew"
                    "椰子" = "coconut"
                    "猕猴桃" = "kiwi"
                    "菠萝" = "pineapple"
                    "柿子" = "persimmon"
                    "蓝莓" = "blueberry"
                }
                
                foreach ($chineseName in $chineseFruitMap.Keys) {
                    if ($imageName -match $chineseName) {
                        $fruitTypeEnglish = $chineseFruitMap[$chineseName]
                        $fruitTypeChinese = $chineseName
                        break
                    }
                }
            }
            
            # 3. 最后尝试匹配英文水果名称
            if (-not $fruitTypeEnglish) {
                foreach ($key in $actualFruitTypes.Keys) {
                    if ($key -ne "unknown" -and $imageName -match $key) {
                        $fruitTypeEnglish = $key
                        $fruitTypeChinese = $actualFruitTypes[$key].ChineseName
                        break
                    }
                }
            }
            
            if (-not $fruitTypeEnglish) {
                Write-Warning "  无法识别图片中的水果类型：$imageName，跳过该图片"
                $failedCount++
                continue
            }
            
            Write-Output "    识别到水果类型：$fruitTypeEnglish ($fruitTypeChinese)"
            Write-Output "  质量等级：$quality"
            
            # 上传图片重试机制
            $uploadSuccess = $false
            $imageUrl = $null
            $retryCount = 0
            
            while (-not $uploadSuccess -and $retryCount -lt $MaxRetries) {
                try {
                    if ($retryCount -gt 0) {
                        Write-Output "  第 $($retryCount + 1) 次重试上传..."
                    }
                    
                    # 调用上传图片接口
                    Write-Output "  上传图片到：$ApiUrl"
                    
                    # 使用HttpClient上传图片
                    Add-Type -AssemblyName System.Net.Http
                    
                    $httpClient = New-Object System.Net.Http.HttpClient
                    $content = New-Object System.Net.Http.MultipartFormDataContent
                    
                    $fileStream = [System.IO.File]::OpenRead($imagePath)
                    $streamContent = New-Object System.Net.Http.StreamContent($fileStream)
                    $content.Add($streamContent, "image", $image.Name)
                    
                    # 设置超时时间
                    $httpClient.Timeout = [System.TimeSpan]::FromSeconds(30)
                    
                    $response = $httpClient.PostAsync($ApiUrl, $content).Result
                    $responseContent = $response.Content.ReadAsStringAsync().Result
                    
                    # 关闭文件流
                    $fileStream.Dispose()
                    
                    # 尝试解析JSON
                    try {
                        $responseObj = ConvertFrom-Json $responseContent
                        
                        if ($responseObj.code -eq 1 -and $responseObj.data) {
                            $imageUrl = $responseObj.data.Trim()
                            Write-Output "  图片上传成功，URL：$imageUrl"
                            $uploadSuccess = $true
                            $successCount++
                        } else {
                            Write-Error "  图片上传失败：$($responseObj.message)"
                            $retryCount++
                            if ($retryCount -lt $MaxRetries) {
                                Start-Sleep -Seconds 2  # 等待2秒后重试
                            }
                        }
                    } catch {
                        Write-Error "  JSON解析失败：$responseContent"
                        $retryCount++
                        if ($retryCount -lt $MaxRetries) {
                            Start-Sleep -Seconds 2
                        }
                    }
                    
                } catch {
                    Write-Error "  上传请求失败：$($_.Exception.Message)"
                    $retryCount++
                    if ($retryCount -lt $MaxRetries) {
                        Start-Sleep -Seconds 2
                    }
                }
            }
            
            if (-not $uploadSuccess) {
                Write-Error "  图片上传失败，已达到最大重试次数 $MaxRetries"
                $failedCount++
                continue
            }
            
            try {
                # 生成各项数据
                $id = $global:fruitId++
                $productNo = Generate-ProductNo -fruitType $fruitTypeEnglish
                $name = Generate-ChineseName -fruitType $fruitTypeEnglish -quality $quality
                $subtitle = Generate-Subtitle -fruitType $fruitTypeEnglish -quality $quality
                $type = $fruitTypeChinese
                $qualityValue = $qualityMap[$quality]
                $sellerId = 6  # 使用您的示例中的seller_id
                $mainImage = $imageUrl
                $detail = Generate-Detail -fruitType $fruitTypeEnglish -quality $quality
                $price = Generate-Price -fruitType $fruitTypeEnglish -quality $quality
                $stock = Generate-Stock -fruitType $fruitTypeEnglish -quality $quality
                $unit = Generate-Unit -fruitType $fruitTypeEnglish
                $weight = Generate-Weight -fruitType $fruitTypeEnglish
                $specification = Generate-Specification -fruitType $fruitTypeEnglish -quality $quality
                $shelfLife = Generate-ShelfLife -fruitType $fruitTypeEnglish
                $originPlace = Generate-OriginPlace -fruitType $fruitTypeEnglish
                $nutritionInfo = Generate-NutritionInfo -fruitType $fruitTypeEnglish
                $storageMethod = Generate-StorageMethod -fruitType $fruitTypeEnglish
                
                # 新增字段：stock_warning设为null，sale_count、view_count和collect_count随机生成0-10000之间的值
                $stockWarning = $null
                $saleCount = Get-Random -Minimum 0 -Maximum 10001
                $viewCount = Get-Random -Minimum 0 -Maximum 10001
                $collectCount = Get-Random -Minimum 0 -Maximum 10001
                
                # 生成SQL插入语句（根据Fruit类字段）
                $sql = @"
INSERT INTO tb_fruit (
    id, product_no, name, subtitle, type, quality, seller_id, main_image, 
    detail, price, stock, unit, weight, specification, shelf_life, 
    origin_place, nutrition_info, storage_method, stock_warning, sale_count, view_count, collect_count
) VALUES (
    $id,
    $(Escape-SqlString $productNo),
    $(Escape-SqlString $name),
    $(Escape-SqlString $subtitle),
    $(Escape-SqlString $type),
    $(Escape-SqlString $qualityValue),
    $sellerId,
    $(Escape-SqlString $mainImage),
    $(Escape-SqlString $detail),
    $price,
    $stock,
    $(Escape-SqlString $unit),
    $weight,
    $(Escape-SqlString $specification),
    $shelfLife,
    $(Escape-SqlString $originPlace),
    $(Escape-SqlString $nutritionInfo),
    $(Escape-SqlString $storageMethod),
    $($stockWarning),
    $saleCount,
    $viewCount,
    $collectCount
);
"@
                
                Write-Output "  生成SQL插入语句 (ID: $id)"
                
                # 将SQL语句保存到文件
                Add-Content -Path $outputFile -Value $sql
                Add-Content -Path $outputFile -Value ""
                
                $processedCount++
                
            } catch {
                Write-Error "  生成SQL语句时发生错误：$($_.Exception.Message)"
                Write-Error "  错误详情：$($_.Exception.StackTrace)"
                $failedCount++
            }
        }
        Write-Output "    处理完成"
    }
    Write-Output "  处理完成"
}
Write-Output "--------------------"

Write-Output "所有图片处理完成"
Write-Output "========================================"
Write-Output "处理统计："
Write-Output "  总图片数: $processedCount"
Write-Output "  成功上传: $successCount"
Write-Output "  失败数: $failedCount"
Write-Output "  起始ID: $StartId"
Write-Output "  结束ID: $($global:fruitId - 1)"
Write-Output "SQL语句已保存到: $outputFile"
Write-Output "========================================"