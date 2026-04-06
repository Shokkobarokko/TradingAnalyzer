import Foundation

class IndicatorCalculator {
    
    func sma14(_ candles: [Candle]) -> Double? {
        
        guard candles.count >= 14 else {
            return nil
        }
        
        let last14Candles = candles.suffix(14)
        
        let closePrices = last14Candles.map{$0.close}
        
        let sum = closePrices.reduce(0,+)
        
        let sma = sum / 14.0
        
        return sma
    }
}
