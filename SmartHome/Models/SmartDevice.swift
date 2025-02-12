//
//  SmartDevice.swift
//  SmartHome
//
//  Created by Dominik Baki on 11.02.25.
//

import Foundation

struct SmartDevice: Identifiable {
    let id = UUID()
    var name: String
    var type: DeviceType
    var isOn: Bool = false
    var temperature: Double = 20.0
    var isLocked: Bool = true
}
