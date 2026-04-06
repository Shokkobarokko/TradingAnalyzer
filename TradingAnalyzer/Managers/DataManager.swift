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
}
