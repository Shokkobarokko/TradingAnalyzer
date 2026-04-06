import Foundation

struct Candle: Identifiable, Codable {
    let id = UUID()
    
    let date: Date
    
    let open: Double
    let high: Double
    let low: Double
    let close: Double
    
    let volume: Double
    let openInterest: Double
}
