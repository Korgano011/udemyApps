//
//  ContentView.swift
//  QuinnieCard
//
//  Created by Thomas Daly on 8/25/25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack {
            Color(red: 0.09, green: 0.63, blue: 0.52)
                .edgesIgnoringSafeArea(.all)
            VStack {
                Image("tender")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 150, height: 150)
                    .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
                    .overlay(
                        Circle().stroke(Color.white, lineWidth: 5))
                Text("Quinnie Card")
                   
                    .font(Font.custom("Pacifico-Regular", size: 40))
                    .bold()
                    .foregroundColor(.white)
                
                Text("Cruise Enthusiast")
                    .font(.system(size: 25))
                    .foregroundColor(.white)
                Divider()
        
                InfoView(text: "987-654-u812", imageName: "phone.fill")
                        
                Text("tdaly@u812.com")
                    .background(Color.white)
                    .font(.system(size: 40))
                    .cornerRadius(10)
            }
        }
        
    }
}

#Preview {
    ContentView()
}

struct InfoView: View {
    
    let text: String
    let imageName: String
    
    var body: some View {
        RoundedRectangle(cornerRadius: 25)
            .fill(Color.white)
            .frame(height: 50)
            .overlay(HStack {
                Image(systemName: imageName)
                    .foregroundColor(.green)
                (Text(text))
            })
            .padding(.all)
    }
}
