import Darwin
import LookUpCore

final class SystemActivityMonitor: ActivityDetecting {
    private let ownPID = getpid()

    func currentPauseReason() -> PauseReason? {
        ActivityClassifier.pauseReason(
            assertions: PowerAssertionReader.current(),
            ownPID: ownPID,
            microphoneUsers: AudioInputProbe.users(),
            cameraInUse: CameraProbe.isInUse()
        )
    }
}
