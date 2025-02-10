//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Dominik Baki on 10.02.25.
//

import SwiftUI

struct SmartHomeView: View {
    @State private var inputText = "" // Zustand für den Eingabetext
    @State private var displayText = "" // Zustand für den angezeigten Text
    @State private var showRoomView = false // Zustand für den Toggle-Schalter
    
    var body: some View {
        VStack {
            HStack {
                TextField("Text eingeben", text: $inputText) // Textfeld für die Eingabe
                    .padding()
                    .border(Color.gray) // Rahmen um das Textfeld
                
                Button("Hinzufügen") {
                    displayText = inputText // Text anzeigen
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                }
            .padding()
                Toggle("Raumvorschau anzeigen", isOn: $showRoomView)
                    .padding()
            }
        if !displayText.isEmpty { // Überprüfen, ob Text angezeigt werden soll
            Text("\(displayText)") // Zeigt den Text an
        }
        if showRoomView {
            RoomView(showRoomView: $showRoomView) // Die RoomView wird unter dem Text angezeigt
        }
    }
}
#Preview {
    SmartHomeView()
}
