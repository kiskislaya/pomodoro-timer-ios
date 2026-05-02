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
            
            DisclosureGroup("Settings") {
                VStack(alignment: .leading, spacing: 8) {
                    settingStepper(
                        title: "Focus",
                        value: $viewModel.focusDuration,
                        range: 1...60,
                        unit: "min"
                    )
                    .onChange(of: viewModel.focusDuration) {
                        viewModel.updateRemainingTimeIfIdle()
                    }

                    settingStepper(
                        title: "Short Break",
                        value: $viewModel.shortBreakDuration,
                        range: 1...30,
                        unit: "min"
                    )
                    .onChange(of: viewModel.shortBreakDuration) {
                        viewModel.updateRemainingTimeIfIdle()
                    }

                    settingStepper(
                        title: "Long Break",
                        value: $viewModel.longBreakDuration,
                        range: 1...60,
                        unit: "min"
                    )
                    .onChange(of: viewModel.longBreakDuration) {
                        viewModel.updateRemainingTimeIfIdle()
                    }

                    settingStepper(
                        title: "Long Break After",
                        value: $viewModel.sessionsBeforeLongBreak,
                        range: 2...8,
                        unit: "focus"
                    )
                }
                .padding(.top, 8)
            }
            .disabled(areSettingsDisabled)
            .opacity(areSettingsDisabled ? 0.5 : 1)

            ZStack {
                CircleProgressView(progress: viewModel.progress, trackColor: sessionColor)
                
                Text(viewModel.formattedTime)
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .monospacedDigit()
            }
            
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
    
    private func settingStepper(
        title: String,
        value: Binding<Int>,
        range: ClosedRange<Int>,
        unit: String
    ) -> some View {
        Stepper(value: value, in: range) {
            HStack {
                Text(title)
                Spacer()
                Text("\(value.wrappedValue) \(unit)")
                    .foregroundStyle(.secondary)
            }
        }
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
    
    private var sessionColor: Color {
        switch viewModel.sessionType {
        case .focus:
            return .blue
        case .shortBreak:
            return .yellow
        case .longBreak:
            return .green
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
    
    private var areSettingsDisabled: Bool {
        viewModel.state != .idle
    }
}


#Preview {
    TimerView()
}
