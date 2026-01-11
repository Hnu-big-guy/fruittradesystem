package com.js.fruit_trade_system.config;

import com.js.fruit_trade_system.service.loadbalancer.ModelLoadBalancer;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Arrays;
import java.util.List;

@Configuration
public class AIConfig {

    @Value("${ai.models}")
    private String modelsConfig;

    @Value("${ai.loadbalancer.strategy:round-robin}")
    private String loadBalancerStrategy;

    @Bean
    public ModelLoadBalancer modelLoadBalancer() {
        // 将配置的模型字符串按逗号分割成列表
        List<String> models = Arrays.asList(modelsConfig.split(","));
        
        // 创建并返回ModelLoadBalancer实例，传入模型列表
        return new ModelLoadBalancer(models);
    }
}
