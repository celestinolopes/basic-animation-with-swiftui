//
//  ContentView.swift
//  AnimationEverithing
//
//  Created by Celestino Lopes on 23/03/26.
//

import SwiftUI

struct ContentView: View {
    
    var offset :CGSize {
        CGSize(width:0,height: tooglePosition ? 100:200)
    }
    var textColor: Color {
        tooglePosition ? .black : .red
    }
    
    var font : Font {
        tooglePosition ? .headline : .title
    }
    
    var rotate : CGFloat {
        tooglePosition ? 0 : 360
    }
    
    
    let text : String = "Hello Worlds"
    @State private var tooglePosition:Bool = false
    @State private var color: Color = .black
    
    var body: some View {
        VStack {
           Text(text)
                .font(font)
                .fontWeight(.semibold)
                .foregroundColor(textColor)
                .rotationEffect(Angle(degrees: rotate))
                .offset(offset)
            
            Spacer()
            
            Button(
                action: {
                    withAnimation(.bouncy(duration: 1)){
                        tooglePosition.toggle()
                    }
                }, label: {
                    Text("Animate")
                        .font(.title)
                        .fontWeight(.semibold)
                      
                    
                }
            ).buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
