import Foundation

class DataManager {
    func generateTestCandles(count: Int = 30) -> [Candle] {
        var candles: [Candle] = []
        
        let calendar = Calendar.current
        let endDate = Date()
        let starDate = calendar.date(byAdding: .day, value: -(count-1), to: endDate)!
        
        var currentDate = starDate
        var previousClose: Double? = nil
        
        for _ in 0..<count {
            let open: Double
            if let prevClose = previousClose {
                open = prevClose + Double.random(in: -5...5)
            } else {
                open = Double.random(in: 100...200)
            }
            
            let high = open + Double.random(in: 0...10)
            let low = open - Double.random(in: 0...10)
            
            let finalLow = min(low, high)
            let finalHigh = max(high, open)
            
            let close = Double.random(in: finalLow...finalHigh)
            
            let volume = Double.random(in: 1000...100000)
            let openInterest = Double.random(in: 500...50000)
            
            let candle = Candle(date: currentDate, open: open, high: finalHigh, low: finalLow, close: close, volume: volume, openInterest: openInterest)
            candles.append(candle)
            previousClose = close
        }
        
        return candles
    }
    
    //MARK: - CSV Parsing
    func loadFromCSV(url: URL) -> [Candle] {
        var candles: [Candle] = []
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        
        do {
            let content = try String(contentsOf: url, encoding: .utf8)
            let lines = content.components(separatedBy: .newlines)
            let startIndex = lines.first?.hasPrefix("Data") == true ? 1 : 0
            
            for (index, line) in lines[startIndex...].enumerated() {
                let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !trimmed.isEmpty else { continue }
                let columns = trimmed.components(separatedBy: ",")
                guard columns.count == 7 else {
                    print(" Строка \(index + startIndex + 1) пропущена: ожидалось 7 колонок, получено \(columns.count)")
                    continue
                }
                guard let date = dateFormatter.date(from: columns[0]) else {
                    print(" Строка \(index + startIndex + 1) пропушена: неверный формат даты '\(columns[0])'")
                     continue
                }
                
                guard let open = Double(columns[1]),
                      let high = Double(columns[2]),
                      let low = Double(columns[3]),
                      let close = Double(columns[4]),
                      let volume = Double(columns[5]),
                      let openInterest = Double(columns[6]) else {
                    print(" Строка \(index + startIndex + 1) пропущена: ошибка преобразования чисел")
                    continue
                }
                
                let candle = Candle(
                    date: date,
                    open: open,
                    high: high,
                    low: low,
                    close: close,
                    volume: volume,
                    openInterest: openInterest
                )
                candles.append(candle)
            }
        } catch {
            print(" Ошибка чтения файла: \(error.localizedDescription)")
            return []
        }
        
        let sorted = candles.sorted { $0.date < $1.date}
        print(" Загружено \(sorted.count) свечей из CSV")
        return sorted
    }
}
