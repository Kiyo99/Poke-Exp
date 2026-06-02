//
//  FifthScreen.swift
//  uikit_swiftui_crashapp
//
//  Created by Godsfavour Ngo Kio on 2026-06-01.
//

import SwiftUI

struct FifthScreen: View {
    let url: URL
    
    var body: some View {
        WebView(url: url)
            .ignoresSafeArea()
    }
}
