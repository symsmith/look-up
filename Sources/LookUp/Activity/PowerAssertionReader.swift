import Foundation
import IOKit.pwr_mgt
import LookUpCore

enum PowerAssertionReader {
    static func current() -> [PowerAssertion] {
        var unmanaged: Unmanaged<CFDictionary>?
        guard IOPMCopyAssertionsByProcess(&unmanaged) == kIOReturnSuccess,
              let byProcess = unmanaged?.takeRetainedValue() as NSDictionary? as? [NSNumber: [[String: Any]]]
        else { return [] }

        return byProcess.flatMap { pid, assertions in
            assertions.compactMap { assertion -> PowerAssertion? in
                if let level = assertion[kIOPMAssertionLevelKey] as? Int, level == 0 { return nil }
                return PowerAssertion(
                    pid: pid.int32Value,
                    processName: assertion["Process Name"] as? String ?? ProcessName.of(pid: pid.int32Value),
                    type: assertion[kIOPMAssertionTypeKey] as? String ?? "",
                    name: assertion[kIOPMAssertionNameKey] as? String ?? ""
                )
            }
        }
    }
}
