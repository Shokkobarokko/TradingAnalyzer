//
//  ContentView.swift
//  TradingAnalyzer
//
//  Created by Аветис Парсаданян on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Проверка модели Candle").padding()
            Button("Создать тестовую свечу") {
                let testCandle = Candle(date: Date(), open: 100.0, high: 105.0, low: 99, close: 104.0, volume: 10000, openInterest: 5000)
                print("Тестовая свеча")
                print("Дата: \(testCandle.date), Close: \(testCandle.close)")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
