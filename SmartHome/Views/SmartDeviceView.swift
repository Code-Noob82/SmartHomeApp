//
//  SmartDeviceView.swift
//  SmartHome
//
//  Created by Dominik Baki on 13.02.25.
//

// SmartDeviceView.swift (Neue Datei)

import SwiftUI

struct SmartDeviceView: View {
    @Binding var device: SmartDevice

    var body: some View {
        HStack (alignment: .center) {
            Image(systemName: device.type == .light ? "lamp.ceiling.fill" : device.type == .thermostat ? "thermometer" : device.type == .lock ? "lock.fill" : "questionmark.circle")
                .imageScale(.large)
                .foregroundColor(device.type == .light && device.isOn ? .yellow : device.type == .thermostat && device.isOn ? .red : .black)

            VStack(alignment: .leading) {
                Text(device.name)
                Text(device.type.rawValue)
            }

            Spacer()

            if device.type == .light {
                Toggle(isOn: $device.isOn) {
                }
            } else if device.type == .thermostat {
                Slider(value: $device.temperature, in: 15...30, step: 0.5) {
                    Text("Temperatur")
                }
            } else if device.type == .lock {
                Button(device.isLocked ? "Entsperren" : "Verriegeln") {
                    device.isLocked.toggle()
                }
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    SmartDeviceView(device: .constant(
        SmartDevice(name: "Wohnzimmer", type: .light)
    ))
}
