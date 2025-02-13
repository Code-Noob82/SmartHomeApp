//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Dominik Baki on 10.02.25.
//

import SwiftUI

struct SmartHomeView: View {
    @State private var inputText = "" // Zustand für den Eingabetext
    //@State private var displayText = ""
    @State private var showRoomView = false // Zustand für den Toggle-Schalter
    @State private var selectedDeviceType: DeviceType? = nil
    @State var devices: [SmartDevice] = [
        SmartDevice(name: "Wohnzimmer", type: .light, isOn: true),
        SmartDevice(name: "Wohnzimmer", type: .thermostat),
        SmartDevice(name: "Haustüre", type: .lock)
    ]
    
    var body: some View {
        VStack (spacing: 10){
            Text("Smarthome Steuerung")
                .font(.title)
                .bold()
                .padding(.top)
            
            Menu {
                Picker("Gerätetyp", selection: $selectedDeviceType) {
                    ForEach(DeviceType.allCases) { type in
                        Text(type.rawValue).tag(type)
                    }
//                    Text("Licht").tag(DeviceType.light)
//                    Text("Thermostat").tag(DeviceType.thermostat)
//                    Text("Schloss").tag(DeviceType.lock)
                }
                .pickerStyle(MenuPickerStyle())
            } label: {
                Text("Smartdevice auswählen")
            }
        }
        HStack (spacing: 20){
            TextField("Smarthomegerät eingeben", text: $inputText) // Textfeld für die Eingabe
                .padding()
                .overlay(RoundedRectangle(cornerRadius: 5)
                    .stroke(Color.blue, lineWidth: 2))
            
            Button("Hinzufügen") {
                //displayText = inputText
                let newDevice = SmartDevice(name: inputText, type: selectedDeviceType!)
                devices.append(newDevice)
                inputText = ""
            }
            .padding()
            .background(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .leading, endPoint: .trailing))
            .foregroundColor(.white)
            .cornerRadius(15)
            .font(.headline)
        }
        .padding()
        Toggle("Raumvorschau anzeigen", isOn: $showRoomView)
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
        
        List {
            ForEach($devices, id: \.id) { device in
                HStack {
                    SmartDeviceView(device: device)
                    Spacer()
                   // Text(device.type.rawValue)
                }
                .swipeActions(edge:.trailing) {
                    Button(role:.destructive) {
                        if let index = devices.firstIndex(where: { $0.id == device.id}) {
                            devices.remove(at: index)
                        }
                    } label: {
                        Label("Löschen", systemImage: "trash")
                    }
                }
            }
            .padding(.top)
        }
        .padding(.horizontal, 11)
        .background(Color(white: 0.83))
        if !inputText.isEmpty { // Überprüfen, ob Text angezeigt werden soll
            Text("\(inputText)") // Zeigt den Text an
        }
        if showRoomView {
            RoomView(showRoomView: $showRoomView, devices: devices)
                .shadow(color:.gray, radius: 10, x: 0, y: 5)
        }
    }
}
#Preview {
    SmartHomeView()
}
