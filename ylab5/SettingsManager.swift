import SwiftUI
import Foundation
import Combine


class SettingsManager: ObservableObject {
    // Збереження кольору та розміру шрифту в UserDefaults
    @AppStorage("selectedThemeColor") var themeColor: String = "Blue"
    @AppStorage("userFontSize") var fontSize: Double = 16.0
    
    func getThemeColor() -> Color {
        switch themeColor {
        case "Red": return .red
        case "Green": return .green
        case "Orange": return .orange
        default: return .blue
        }
    }
}
