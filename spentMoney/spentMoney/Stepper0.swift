//
//  Stepper0.swift
//  spentMoney
//
//  Created by Thomas Daly on 4/6/26.
//

import SwiftUI

struct Stepper0: View {
    @State private var money: Int16 = 0
    
    var body: some View {
        Text("This is your cash on hand")
            .font(.largeTitle)
        HStack(spacing: 15) {
            Button("+ $1", systemImage: "dollarsign.ring.dashed") {
                withAnimation {
                    money += 1
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money >= 500)
            
            Button("+ $10", systemImage: "singaporedollarsign.ring.dashed") {
                withAnimation {
                    money += 10
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money >= 490)
            
            Button("+ $100", systemImage: "australiandollarsign.circle") {
                withAnimation {
                    money += 100
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money >= 400)
        }
        
        Text(money, format: .number).font(.largeTitle)
        HStack(spacing: 15) {
            Button("- $1", systemImage: "australiandollarsign.arrow.trianglehead.counterclockwise.rotate.90") {
                withAnimation {
                    money -= 1
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money <= 0)
            
            Button("- $10", systemImage: "dollarsign.gauge.chart.lefthalf.righthalf") {
                withAnimation {
                    money -= 10
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money < 10)
            
            Button("- $100", systemImage: "dollarsign.circle.fill") {
                withAnimation {
                    money -= 100
                    
                }
            }
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money < 100)
           
            }
            
        }
        
    }



#Preview {
    Stepper0()
}
