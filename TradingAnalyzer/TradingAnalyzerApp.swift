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
    
    init() {
        let testCandles = dataManager.generateTestCandles(count: 30)
        print("DataManager: сгенерировано \(testCandles.count) тестовых свечей")
        if let lastCandle = testCandles.last {
            print(" Последняя дата: \(lastCandle.date.formatted(date: .abbreviated, time: .omitted))")
            print(" Close последней свечи: \(lastCandle.close)")
        }
    }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
