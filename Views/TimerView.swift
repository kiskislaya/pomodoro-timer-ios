import SwiftUI

struct TimerView: View {
    @StateObject private var viewModel = TimerViewModel()
    
    var body: some View {
        VStack(spacing: 24) {
            Text(sessionTitle)
                .font(.title)
                .fontWeight(.semibold)
            
            Text(viewModel.formattedTime)
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .monospacedDigit()
        }
        .padding()
    }
    
    private var sessionTitle: String {
        switch viewModel.sessionType {
        case .focus:
            return "Focus"
        case .shortBreak:
            return "Short Break"
        case .longBreak:
            return "Long Break"
        }
    }
}

#Preview {
    TimerView()
}
