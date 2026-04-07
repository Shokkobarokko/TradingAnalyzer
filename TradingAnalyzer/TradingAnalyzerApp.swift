//
//  TradingAnalyzerApp.swift
//  TradingAnalyzer
//
//  Created by Аветис Парсаданян on 4/6/26.
//

import SwiftUI

@main
struct TradingAnalyzerApp: App {
    
    let dataManager = DataManager()
    let indicatorCalculator = IndicatorCalculator()
    
    init() {
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
              print("📊 Trading Analyzer запущен (macOS 26, Apple Silicon)")
              print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
              
              // Генерируем тестовые свечи
              let testCandles = dataManager.generateTestCandles(count: 30)
              print("📁 DataManager: сгенерировано \(testCandles.count) тестовых свечей")
              
              if let lastCandle = testCandles.last {
                  let formatter = DateFormatter()
                  formatter.dateFormat = "yyyy-MM-dd"
                  print("   Последняя дата: \(formatter.string(from: lastCandle.date))")
                  print("   Close последней свечи: \(String(format: "%.2f", lastCandle.close))")
              }
              
              // Рассчитываем SMA
              if let sma = indicatorCalculator.sma14(testCandles) {
                  print("📈 IndicatorCalculator: SMA(14) для тестовых данных = \(String(format: "%.2f", sma))")
              } else {
                  print("⚠️ IndicatorCalculator: недостаточно данных (нужно минимум 14 свечей)")
              }
              
              print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
              print("✅ Приложение готово. Используйте кнопку «Выбрать CSV» для загрузки своих данных.")
              print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
