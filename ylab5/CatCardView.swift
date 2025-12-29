import SwiftUI
import Foundation
import Combine


struct CatCardView: View {
    let cat: CatImage
    let fontSize: Double
    let accentColor: Color
    
    var body: some View {
        HStack(spacing: 15) {
            AsyncImage(url: URL(string: cat.url)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 70, height: 70)
            .cornerRadius(10)
            
            Text("Кіт: \(cat.id.prefix(6))")
                .font(.system(size: fontSize))
                .foregroundColor(accentColor)
                .bold()
        }
        .padding(8)
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}
