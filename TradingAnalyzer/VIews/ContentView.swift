//
//  ContentView.swift
//  TradingAnalyzer
//
//  Created by Аветис Парсаданян on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    //MARK: - Properties
    @State private var candles: [Candle] = []
    @State private var smaValue: Double? = nil
    
    //MARK: - Body
    var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 20) {
                Button("Выбрать CSV") {
                    //TODO: Реализую позже
                    print("Выбрать CSV - Заглушка")
                }
                
                Button("Проверить анализ") {
                    if let sma = smaValue {
                        print("Анализ выполнен: SMA(14) = \(sma)")
                    } else {
                        print("Анализ выполнен: недостаточно данных для SMA(14)")
                    }
                }
            }
            .padding(.horizontal)
            
            //MARK: - Таблица свечей
            //TODO: - Будет реализована позже
            Text("Таблица свечей")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.gray.opacity(0.1))
            //MARK: - Отображение SMA
            if let sma = smaValue {
                Text("SMA(14) Последней свечи: \(sma.formatted(.number.precision(.fractionLength(2))))").font(.headline)
            } else {
                Text("Недостаточно данных (нужно минимум 14 свечей").foregroundStyle(.secondary)
            }
        }
        .padding().frame(width: 800, height: 600).onAppear {
            loadTestData()
        }
    }
    
    //MARK: Private Methods
    private func loadTestData() {
        let dataManager = DataManager()
        let testCandles = dataManager.generateTestCandles(count: 30)
        let calculator = IndicatorCalculator()
        smaValue = calculator.sma14(candles)
        
        print("Загружено тестовых свече: \(candles.count), SMA: \(smaValue ?? 0)")
    }
}

#Preview {
    ContentView()
}
