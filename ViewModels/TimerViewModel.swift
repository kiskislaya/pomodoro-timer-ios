import Foundation
import AudioToolbox

final class TimerViewModel : ObservableObject {
    private var timer: Timer?
    
    @Published var state: TimerState = .idle
    @Published var sessionType: SessionType = .focus
    @Published var completedFocusSessions: Int = 0
    
    @Published var focusDuration: Int = 1
    @Published var shortBreakDuration: Int = 1
    @Published var longBreakDuration: Int = 1
    @Published var sessionsBeforeLongBreak: Int = 2
    
    @Published var remainingSeconds: Int = 1 * 60
    
    var formattedTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var totalSeconds: Int {
        switch sessionType {
        case .focus:
            return focusDuration * 60
        case .shortBreak:
            return shortBreakDuration * 60
        case .longBreak:
            return longBreakDuration * 60
        }
    }
    
    var progress: Double {
        if totalSeconds > 0 {
            return Double(remainingSeconds) / Double(totalSeconds)
        } else {
            return 0
        }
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
        completedFocusSessions = 0
    }
    
    private func playBreakStartSound() {
        AudioServicesPlaySystemSound(1009)
    }
    
    private func playFocusStartSound() {
        AudioServicesPlaySystemSound(1054)
    }
    
    private func tick() {
        if remainingSeconds > 0 {
            remainingSeconds -= 1
        } else {
            moveToNextSession()
            return
        }
    }
    
    private func moveToNextSession() {
        switch sessionType {
        case .focus:
            playFocusStartSound()
            
            completedFocusSessions += 1
            if completedFocusSessions % sessionsBeforeLongBreak == 0 {
                sessionType = .longBreak
                remainingSeconds = longBreakDuration * 60
            } else {
                sessionType = .shortBreak
                remainingSeconds = shortBreakDuration * 60
            }
        case .shortBreak, .longBreak:
            playBreakStartSound()
            
            sessionType = .focus
            remainingSeconds = focusDuration * 60
        }
        state = .running
    }
    
    func updateRemainingTimeIfIdle() {
        if state == .idle {
            switch sessionType {
            case .focus:
                remainingSeconds = focusDuration * 60
            case .shortBreak:
                remainingSeconds = shortBreakDuration * 60
            case .longBreak:
                remainingSeconds = longBreakDuration * 60
            }
        }
    }
}
