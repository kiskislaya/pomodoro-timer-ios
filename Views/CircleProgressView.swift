import SwiftUI

struct CircleProgressView: View {
    let progress: Double
    let trackColor: Color
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(trackColor.opacity(0.2), lineWidth: 12)
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(trackColor, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .frame(width: 220, height: 220)
    }
}

#Preview {
    CircleProgressView(progress: 0.7, trackColor: .red)
}
