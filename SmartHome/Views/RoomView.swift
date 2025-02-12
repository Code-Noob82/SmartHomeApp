//
//  RoomView.swift
//  SmartHome
//
//  Created by Dominik Baki on 10.02.25.
//

import SwiftUI

struct RoomView: View {
    @Binding var showRoomView: Bool// Binding für den Sichtbarkeitszustand
    let devices: [SmartDevice]
    
    var body: some View {
        ZStack {
            VStack {
                HStack {
                    ForEach(devices.filter { $0.type == .light }) { device in
                        Text(device.name)
                        Image(systemName: "lamp.ceiling.fill")
                            .imageScale(.large)
                            .foregroundStyle(device.isOn ? .yellow: .black)
                    }
                }
                .frame(maxWidth: .infinity)
                HStack {
                    ForEach(devices.filter { $0.type == .thermostat }) { device in
                        Text(device.name)
                        Image(systemName: "thermometer")
                            .imageScale(.large)
                            .foregroundStyle(device.isOn ? .red: .blue)
                    }
                }
                .frame(maxWidth: .infinity)
                HStack {
                    ForEach(devices.filter { $0.type == .lock}) { device in
                        Text(device.name)
                        Image(systemName: device.isLocked ? "lock.fill" : "lock.open.fill")
                            .imageScale(.large)
                            
                    }
                }
                .frame(maxWidth: .infinity)
                Spacer()
                Button(action: {
                    showRoomView = false
                }) {
                    Image(systemName: "xmark")
                        .padding(5)
                        .background(Color.gray)
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .fill(Color.black.opacity(0.2))
                                .offset(x: 2, y: 2)
                                .blur(radius: 2))
                }
            }
            .padding(.top)
            
            Text("Das ist die Raumansicht!") // Inhalt der RoomView
                .padding(80)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.orange)
    }
}
#Preview {
    RoomView(showRoomView: .constant(false), devices: [])
}
