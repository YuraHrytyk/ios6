import SwiftUI
import Foundation
import Combine


struct SettingsView: View {
    @ObservedObject var settings: SettingsManager
    let colorOptions = ["Blue", "Red", "Green", "Orange"]
    
    var body: some View {
        Form {
            Section(header: Text("Колір інтерфейсу")) {
                Picker("Тема", selection: $settings.themeColor) {
                    ForEach(colorOptions, id: \.self) { color in
                        Text(color).tag(color)
                    }
                }
                .pickerStyle(.segmented)
            }
            
            Section(header: Text("Розмір шрифту: \(Int(settings.fontSize))")) {
                Slider(value: $settings.fontSize, in: 14...24, step: 1)
            }
        }
        .navigationTitle("Налаштування")
    }
}
