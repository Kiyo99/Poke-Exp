//
//  FourthScreen.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import SwiftUI

struct FourthScreen: View {
    weak var coordinator: MainCoordinator?
    @State var urlTitle: String = ""
    
    var body: some View {
        VStack{
            Spacer()
            
            Text("You're on the fourth screen now buddy")
                .bold()
                .font(.title2)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.purple)
                )
            
            TextField("Enter a url", text: $urlTitle)
            
            Spacer()
            
            Button(action: {
                coordinator?.showPokemonList()
            }){
                Text("Go to Pokemon screen")
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(.blue)
            )
            .buttonStyle(.plain)
            
            Button(action: {
                coordinator?.showWebView(urlTitle)
            }){
                Text("We're go to the web bro")
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .disabled({
                guard let url = URL(string: urlTitle),
                      url.scheme != nil,
                      url.host != nil else { return true }
                return false
            }())
        }
        .padding()
        .onAppear {
            print("We're in the 4th screen now")
        }
    }
}

#Preview {
    FourthScreen()
}
