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
        let testCandles = dataManager.generateTestCandles(count: 30)
        print("DataManager: сгенерировано \(testCandles.count) тестовых свечей")
//        if let lastCandle = testCandles.last {
//            print(" Последняя дата: \(lastCandle.date.formatted(date: .abbreviated, time: .omitted))")
//            print(" Close последней свечи: \(lastCandle.close)")
//        }
        
        //MARK: Проверка индикатора
        if let sma = indicatorCalculator.sma14(testCandles) {
            print(" Indicator: SMA(14) для тестовых данных = \(sma)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
