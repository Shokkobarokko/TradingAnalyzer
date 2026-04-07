import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    //MARK: - Properties
    @State private var candles: [Candle] = []
    @State private var smaValue: Double? = nil
    @State private var isFileImporterShowing = false
    
    //MARK: - Body
    var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 20) {
                Button("Выбрать CSV") {
                    isFileImporterShowing = true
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
            Table(candles) {
                TableColumn("Date") {
                    candle in Text(candle.date.formatted(date: .abbreviated, time: .omitted))
                }.width(min: 100, ideal: 120)
                
                TableColumn("Open") { candle in
                    Text(candle.open, format: .number.precision(.fractionLength(2)))
                }.width(min: 80, ideal: 100)
                
                TableColumn("High") { candle in
                    Text(candle.high, format: .number.precision(.fractionLength(2)))
                }.width(min: 80, ideal: 100)
                
                TableColumn("Low") { candle in
                    Text(candle.low, format: .number.precision(.fractionLength(2)))
                }.width(min: 80, ideal: 100)
                
                TableColumn("Close") { candle in
                    Text(candle.close, format: .number.precision(.fractionLength(2)))
                }.width(min: 80, ideal: 100)
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
            
//            //TODO: - Будет реализована позже
//            Text("Таблица свечей")
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                .background(Color.gray.opacity(0.1))
            //MARK: - Отображение SMA
            if let sma = smaValue {
                Text("SMA(14) Последней свечи: \(sma.formatted(.number.precision(.fractionLength(2))))").font(.headline)
            } else {
                Text("Недостаточно данных (нужно минимум 14 свечей").foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(width: 800, height: 600)
        .fileImporter(isPresented: $isFileImporterShowing,
                      allowedContentTypes: [UTType(filenameExtension: "csv") ?? .text],
                      allowsMultipleSelection: false
        ){ result in
            switch result {
            case .success(let urls):
                guard let url = urls.first else { return }
                // Получаем доступ к файлу
                let gotAccess = url.startAccessingSecurityScopedResource()
                defer {
                    if gotAccess {
                        url.stopAccessingSecurityScopedResource()
                    }
                }
                // Загружаем данные
                let dataManager = DataManager()
                let loadedCandles = dataManager.loadFromCSV(url: url)
                DispatchQueue.main.async {
                                    candles = loadedCandles
                                    updateSMA()
                                }
                
            case .failure(let error):
                print("Ошибка выбора файла: \(error.localizedDescription)")
            }
        }
        .onAppear {
            loadTestData()
        }
    }

    //MARK: Private Methods
    private func loadTestData() {
        let dataManager = DataManager()
        let testCandles = dataManager.generateTestCandles(count: 30)
        candles = testCandles
        updateSMA()
        print("Загружено тестовых свече: \(candles.count), SMA: \(smaValue ?? 0)")
    }
    
    private func updateSMA() {
        let calculator = IndicatorCalculator()
        smaValue = calculator.sma14(candles)
    }
}

#Preview {
    ContentView()
}
