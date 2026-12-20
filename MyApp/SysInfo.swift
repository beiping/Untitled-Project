//
//  SysInfo.swift
//  MyApp
//
//  Created by Leo Lee on 2026/12/19.
//

import Foundation
#if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
import UIKit
#endif

/// 返回当前系统名称与版本号，兼容 iOS / macOS
/// - Returns: (系统名称, 系统版本号)
func systemInfo() -> (name: String, version: String) {
    #if os(macOS)
    // macOS：ProcessInfo 不提供纯"名称"，需自行标注
    let name = "macOS"
    let version = ProcessInfo.processInfo.operatingSystemVersionString
    return (name, version)
    #elseif os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
    // iOS / iPadOS 等：UIDevice 直接提供 systemName
    let device = UIDevice.current
    return (device.systemName, device.systemVersion)
    #else
    // 兜底（如 Linux、Windows 等）
    return ("Unknown", "Unknown")
    #endif
}
