import SwiftUI

struct TimerView: View {
    @StateObject private var viewModel = TimerViewModel()
    
    var body: some View {
        VStack(spacing: 24) {
            Text(sessionTitle)
                .font(.title)
                .fontWeight(.semibold)
            Text("Focus sessions: \(viewModel.completedFocusSessions)/\(viewModel.sessionsBeforeLongBreak)")
                .font(.caption)
                .foregroundStyle(.secondary)
            
            Text(viewModel.formattedTime)
                .font(.system(size: 64, weight: .bold, design: .rounded))
                .monospacedDigit()
            
            HStack(spacing: 16) {
                Button("Start") {
                    viewModel.start()
                }
                
                Button("Pause") {
                    viewModel.pause()
                }
                
                Button("Reset") {
                    viewModel.reset()
                }
            }
            .buttonStyle(.borderedProminent)
            
            Text(stateTitle)
                .font(.caption)
                .foregroundStyle(.secondary)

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
    
    private var stateTitle: String {
        switch viewModel.state {
        case .idle:
            return "Idle"
        case .running:
            return "Running"
        case .paused:
            return "Paused"
        }
    }
}

#Preview {
    TimerView()
}
