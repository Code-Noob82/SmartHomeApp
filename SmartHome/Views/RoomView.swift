//
//  RoomView.swift
//  SmartHome
//
//  Created by Dominik Baki on 10.02.25.
//

import SwiftUI

struct RoomView: View {
    @Binding var showRoomView: Bool // Binding für den Sichtbarkeitszustand
    
    var body: some View {
        ZStack {
            VStack {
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
            
            Text("Das ist eine Raumansicht!") // Inhalt der RoomView
                .padding(80)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.orange)
    }
}
#Preview {
//    struct PreviewWrapper: View {
//        @State var showRoomView: Bool = true
//        
//        var body: some View {
//            RoomView(showRoomView: $showRoomView)
//        }
//    }
//    return PreviewWrapper()
    RoomView(showRoomView: .constant(true))
}
