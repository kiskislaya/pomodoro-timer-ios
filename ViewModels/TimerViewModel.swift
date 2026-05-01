import Foundation

final class TimerViewModel : ObservableObject {
    @Published var state: TimerState = .idle
    @Published var sessionType: SessionType = .focus
    
    @Published var focusDuration: Int = 25
    @Published var shortBreakDuration: Int = 5
    @Published var longBreakDuration: Int = 15
    
    @Published var remainingSeconds: Int = 26 * 60
    
    var formattedTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
