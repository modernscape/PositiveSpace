// MARK: - 数字拡大縮小バッジ
import SwiftUI

struct PoppingCountText: View {
    let count: Int
    let color: Color
    let shouldAnimate: Bool
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        Text("\(count)")
            .font(.system(size: 11, weight: .bold))
            .foregroundColor(color)
            .scaleEffect(scale)
            .padding(3)
            .onChange(of: count) { _, newValue in
                guard shouldAnimate, newValue != 0 else {
                    scale = 1.0
                    return
                }
                scale = 1.75
                withAnimation(.spring(response: 0.28, dampingFraction: 0.45)) {
                    scale = 1.0
                }
            }
    }
}
