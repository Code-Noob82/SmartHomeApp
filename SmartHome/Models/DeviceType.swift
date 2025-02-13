//
//  DeviceType.swift
//  SmartHome
//
//  Created by Dominik Baki on 11.02.25.
//

import Foundation

enum DeviceType: String, CaseIterable, Identifiable {
    var id: String { rawValue }
    case light = "Licht 💡"
    case thermostat = "Thermostat 🌡️"
    case lock = "Schloss 🔐"
}
