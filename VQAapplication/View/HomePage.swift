//
//  HomePage.swift
//  VQAapplication
//
//  Created by Macbook Pro on 17/08/2025.
//

import SwiftUI

struct HomePage: View {
    var body: some View {
        List{
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
        }.navigationTitle("HomePage")
    
    }
}

#Preview {
    NavigationView{
        HomePage()
    }
}
