//
//  addblinddata.swift
//  VQAapplication
//
//  Created by Macbook Pro on 11/09/2025.
//

import SwiftUI

struct addblinddata: View {
    @State private var name:String = ""
    
    var body: some View {
        ScrollView{
            VStack{
                Text("This is the End ")
            }
        }
            .padding()
            .navigationTitle("Blind information")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.white)
            .foregroundColor(Color.cyan)
    }
}


#Preview {
    NavigationView{
        addblinddata()
    }
}
