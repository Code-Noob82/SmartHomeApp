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
        ZStack (alignment: .top) {
            VStack {
                
                //Lampen
                HStack {
                    ForEach(devices.filter { $0.type == .light }) { device in
                        Text(device.name)
                        Image(systemName: "lamp.ceiling.fill")
                            .imageScale(.large)
                            .foregroundStyle(device.isOn ? .yellow: .black)
                    }
                }
                .frame(maxWidth: .infinity)
                
                //Gauge
                Gauge(value: devices.first(where: {$0.type == .thermostat})?.temperature ?? 20, in: 15...30) {
                    
                } currentValueLabel: {
                    Text("\(Int(devices.first(where: {$0.type == .thermostat})?.temperature ?? 20))°C")
                }
                .gaugeStyle(.accessoryCircularCapacity)
                .tint(Gradient(colors: [.red, .yellow, .green, .blue]))
                .scaleEffect(0.8)
                
                //Thermostat
                HStack {
                    ForEach(devices.filter { $0.type == .thermostat }) { device in
                        Text(device.name)
                        Image(systemName: "thermometer")
                            .imageScale(.large)
                            .foregroundStyle(device.isOn ? .red: .blue)
                    }
                }
                .frame(maxWidth: .infinity)
                
                //Schlösser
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
            .padding(.all, 20)
            
            Text("") // Inhalt der RoomView
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .leading, endPoint: .trailing))
    }
}
#Preview {
    RoomView(showRoomView: .constant(false), devices: [])
}
