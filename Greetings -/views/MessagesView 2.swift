//
//  MessagesView.swift
//  Greetings
//
//  Created by Thomas Daly on 3/30/26.
//

import SwiftUI

/// The erotic massage part contains some sexy colors
/// to add a touch of spiff.
struct MessagesView: View {
    let messages: [DataItemModel] = [
        .init(text: "Hello there!", color: .myGreen),
        .init(text: "Welcome to Swift Programming", color: .myGray),
        .init(text: "Are you ready to,", color: .myYellow),
        .init(text: "start exploring?", color: .myRed),
        .init(text: "Boom!", color: .myPurple),
        .init(text: "Erotic Massage", color: .sexyColors)
        
    ]
    var body: some View {
        VStack(alignment: .leading) {
            ForEach(messages) { dataItem in
                
                TextView(text: dataItem.text, color: dataItem.color)
            }
        }
    }
}

#Preview {
    MessagesView()
}
