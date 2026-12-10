//
//  Task+Extensions.swift
//  Wacoma
//
//  Created by Jim Hanson on 6/12/23.
//

import Foundation

extension Task where Success == Never, Failure == Never {

    public static func checkedSleep(seconds: TimeInterval) async throws {
        try await Task.sleep(nanoseconds: UInt64(1000000000 * seconds))
    }

    public static func uncheckedSleep(seconds dt: TimeInterval) async {
        do {
            try await checkedSleep(seconds: dt)
        }
        catch {
            // NOP
        }
    }
}
