import Foundation

final class TimerViewModel : ObservableObject {
    private var timer: Timer?
    
    @Published var state: TimerState = .idle
    @Published var sessionType: SessionType = .focus
    
    @Published var focusDuration: Int = 25
    @Published var shortBreakDuration: Int = 5
    @Published var longBreakDuration: Int = 15
    
    @Published var remainingSeconds: Int = 25 * 60
    
    var formattedTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    func start() {
        if state != .running {
            state = .running
            
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
                self?.tick()
            }
        }
    }
    
    func pause() {
        if state == .running {
            timer?.invalidate()
            timer = nil
            state = .paused
        }
    }
    
    func reset() {
        timer?.invalidate()
        timer = nil
        
        state = .idle
        sessionType = .focus
        remainingSeconds = focusDuration * 60
    }
    
    private func tick() {
        if remainingSeconds > 0 {
            remainingSeconds -= 1
        } else {
            timer?.invalidate()
            timer = nil
            state = .idle
            return
        }
    }
}
