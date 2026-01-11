import { defineStore } from 'pinia';
import { ref, computed } from 'vue';
import type { 
  FruitFormData, 
  FruitDTO, 
  Fruit,
  EvaluationResult, 
  FruitResponse, 
  FruitDetail,
  RankedFruitDetail,
  UploadImagesResponse,
  Params,
  AllRankingsResponse,
  updateFruitFormData,
  SearchParams
  } from '@/types/fruitType';
import request from '@/utils/request';
import {fruitApi} from '@/apis/fruit';
interface SearchResult {
  total: number
  list: FruitDetail[]
  pageNum: number
  pageSize: number
  pages: number
}
export const useFruitStore = defineStore('fruit', () => {
  // State
  const fruits = ref<FruitDetail[]>([]);
  const currentFruit = ref<FruitDetail | null>(null);
  const loading = ref(false);
  const evaluationResult = ref<EvaluationResult>({
    qualityScore: 0,
    qualityText: '--',
    matchIcon: 'fas fa-question',
    matchIconColor: '#777',
    matchColor: '#f0f0f0',
    matchText: '等待评估',
    suggestion: '提交水果信息后，系统将提供针对性建议。'
  });
  const searchResults = ref<FruitDetail[]>([])
  const searchTotal = ref(0)
  const searchPageNum = ref(1)
  const searchPageSize = ref(10)
  const searchPages = ref(0)
  const searchLoading = ref(false)
  // 添加排行榜相关状态
  const rankings = ref<Record<string, RankedFruitDetail[]>>({})
  const allRankings = ref<AllRankingsResponse['data'] | null>(null)
  const rankingLoading = ref(false)
  const guessdata = ref<any>([])
  // Getters
  const topRatedFruits = computed(() => 
    fruits.value.filter(fruit => (fruit.rating || 0) >= 4.5)
  );

  const onSaleFruits = computed(() => 
    fruits.value.filter(fruit => fruit.status === 1)
  );

  // Actions
  const addFruit = async (formData: any): Promise<any> => {
    try {
      loading.value = true;
      const response = await fruitApi.addFruit(formData);
      
      if (response.code===1) {
        console.log('上架成功:'+response)
      }
      return response
    } catch (error) {
      console.error('添加水果失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  // const submitEvaluation = async (fruitData: FruitDTO): Promise<ApiResponse> => {
  //   try {
  //     loading.value = true;
  //     const response = await request.post<ApiResponse>('/api/fruit/submit-evaluation', fruitData);
  //     return response;
  //   } catch (error) {
  //     console.error('提交评估失败:', error);
  //     throw error;
  //   } finally {
  //     loading.value = false;
  //   }
  // };
  const analyseFruitImage = async (imageUrl: string): Promise<any> => {
    try {
      loading.value = true;
      const response = await fruitApi.analyseFruit(imageUrl);
      return response;
    } catch (error) {
      console.error('分析水果图片失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };
  const fetchFruits = async (params:Params) => {
    try {
      loading.value = true;
      const response = await fruitApi.getFruitList(params);
      
      if (response.data && response.code===1) {
        fruits.value = response.data.list || response.data;
      }
      
      return response;
    } catch (error) {
      console.error('获取水果列表失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  const getFruitDetail = async (id: number): Promise<FruitDetail | null> => {
    try {
      loading.value = true;
      const response = await fruitApi.getFruitDetail(id);
      
      if (response.code===1 && response.data) {
        currentFruit.value = response.data;
        return response.data;
      }
      
      return null;
    } catch (error) {
      console.error('获取水果详情失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  const updateFruit = async (formData: updateFruitFormData): Promise<FruitResponse> => {
    try {
      loading.value = true;
      const response = await fruitApi.updateFruit(formData);
      return response;
    } catch (error) {
      console.error('更新水果失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  const deleteFruit = async (id: number): Promise<FruitResponse> => {
    try {
      loading.value = true;
      const response = await fruitApi.deleteFruit(id);
      
      if (response.code===1) {
        // 删除成功后从列表中移除
        fruits.value = fruits.value.filter(fruit => fruit.id !== id);
      }
      
      return response;
    } catch (error) {
      console.error('删除水果失败:', error);
      throw error;
    } finally {
      loading.value = false;
    }
  };

  const uploadImage = async (file: File): Promise<any> => {
    try {
      const formData = new FormData();
      formData.append('file', file);
  
      // 使用类型断言
      const response = await request.post('/upload', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      }) ;
      
      console.log('上传响应:', response);
      
      // if (response.code === 1) {
      //   // 只更新表单中的头像，不更新 store
      //   const avatarUrl = response.data
      //   form.avatar = avatarUrl
        
      //   // 不更新 store 和 localStorage，只在表单中预览
      //   console.log('头像已上传，等待提交保存:', avatarUrl)
      //   // alert('头像上传成功！请在下方点击"提交"按钮保存更改。')
      // } else {
      //   alert(response.message || '头像上传失败')
      // }
      
      // throw new Error('上传失败: ' + (response.msg || '未知错误'));
    } catch (error) {
      console.error('图片上传失败:', error);
      throw error;
    }
  };
const fetchRankings = async (type: string, limit: number = 10): Promise<any> => {
  try {
    rankingLoading.value = true
    const response = await fruitApi.getRanking(type, limit)
    
    if (response.code === 1 && response.data) {
      rankings.value[type] = response.data
    }
    return response
  } catch (error) {
    console.error('获取排行榜失败:', error)
    throw error
  } finally {
    rankingLoading.value = false
  }
}
const fetchAllRankings = async (limit: number = 10): Promise<any> => {
  try {
    rankingLoading.value = true
    const response = await fruitApi.getAllRankings(limit)
    
    if (response.code === 1 && response.data) {
      allRankings.value = response.data
      
      // 同时更新对应的单独排行榜
      if (response.data.highestRated) {
        rankings.value['rating'] = response.data.highestRated.slice(0, limit)
      }
      if (response.data.bestSelling) {
        rankings.value['sales'] = response.data.bestSelling.slice(0, limit)
      }
    }
    
    return response
  } catch (error) {
    console.error('获取综合排行榜失败:', error)
    throw error
  } finally {
    rankingLoading.value = false
  }
}
  // 根据类型获取当前排行榜数据
  const getRankingByType = (type: string) => {
    return rankings.value[type] || []
  }

  const simulateEvaluation = (formData: FruitFormData) => {
    // 模拟评估过程（可以替换为真实的API调用）
    const qualityScore = Math.floor(Math.random() * 40) + 60;
    const matchScore = Math.random();
    
    evaluationResult.value.qualityScore = qualityScore;
    evaluationResult.value.qualityText = `${qualityScore}分`;
    
    if (matchScore > 0.7) {
      evaluationResult.value.matchIcon = 'fas fa-check';
      evaluationResult.value.matchIconColor = '#fff';
      evaluationResult.value.matchColor = '#27ba9b';
      evaluationResult.value.matchText = '高度匹配';
    } else if (matchScore > 0.4) {
      evaluationResult.value.matchIcon = 'fas fa-exclamation';
      evaluationResult.value.matchIconColor = '#fff';
      evaluationResult.value.matchColor = '#ffb300';
      evaluationResult.value.matchText = '一般匹配';
    } else {
      evaluationResult.value.matchIcon = 'fas fa-times';
      evaluationResult.value.matchIconColor = '#fff';
      evaluationResult.value.matchColor = '#e74c3c';
      evaluationResult.value.matchText = '匹配度低';
    }
    
    if (qualityScore >= 90) {
      evaluationResult.value.suggestion = '水果质量优秀，建议立即上架并适当提高定价。';
    } else if (qualityScore >= 80) {
      evaluationResult.value.suggestion = '水果质量良好，可以正常上架销售。';
    } else if (qualityScore >= 70) {
      evaluationResult.value.suggestion = '水果质量一般，建议调整定价策略或优化描述信息。';
    } else {
      evaluationResult.value.suggestion = '水果质量有待提升，建议重新选择或优化商品信息。';
    }
  };

  const resetEvaluation = () => {
    evaluationResult.value = {
      qualityScore: 0,
      qualityText: '--',
      matchIcon: 'fas fa-question',
      matchIconColor: '#777',
      matchColor: '#f0f0f0',
      matchText: '等待评估',
      suggestion: '提交水果信息后，系统将提供针对性建议。'
    };
  };
  const searchFruits = async (params: SearchParams): Promise<any> => {
    try {
      searchLoading.value = true
      const response = await fruitApi.searchFruits(params)
      
      if (response.code === 1 && response.data) {
        searchResults.value = response.data.list || []
        searchTotal.value = response.data.total || 0
        searchPageNum.value = response.data.pageNum || 1
        searchPageSize.value = response.data.pageSize || 10
        searchPages.value = response.data.pages || 0
      }
      
      return response
    } catch (error) {
      console.error('搜索水果失败:', error)
      throw error
    } finally {
      searchLoading.value = false
    }
  }
  // 清空搜索结果
  const clearSearchResults = () => {
    searchResults.value = []
    searchTotal.value = 0
    searchPageNum.value = 1
    searchPages.value = 0
  }
  
  // 获取低库存商品
  const fetchLowStockFruits = async (): Promise<any> => {
    try {
      loading.value = true
      const response = await fruitApi.getLowStockFruits()
      return response
    } catch (error) {
      console.error('获取低库存商品失败:', error)
      throw error
    } finally {
      loading.value = false
    }
  }

  const getRecommendFruit = async (limit:number): Promise<any> =>{
    try {
      loading.value = true
      const response = await fruitApi.getRecommendFruit(limit)
      return response
    } catch (error) {
      console.error('获取推荐商品失败:', error)
      throw error
    } finally {
      loading.value = false
    }
  }
  return {
    // State
    fruits,
    currentFruit,
    loading,
    evaluationResult,
    rankings,
    allRankings,
    rankingLoading,
    searchResults,
    searchTotal,  
    searchPageNum,       
    searchPageSize,     
    searchPages,           
    searchLoading,
    
    // Getters
    topRatedFruits,
    onSaleFruits,
    
    // Actions
    addFruit,
    // submitEvaluation,
    fetchFruits,
    getFruitDetail,
    updateFruit,
    deleteFruit,
    uploadImage,
    simulateEvaluation,
    resetEvaluation,
    fetchRankings,
    fetchAllRankings,
    getRankingByType,
    searchFruits,      
    clearSearchResults,
    analyseFruitImage,
    fetchLowStockFruits,
    getRecommendFruit
  };
});