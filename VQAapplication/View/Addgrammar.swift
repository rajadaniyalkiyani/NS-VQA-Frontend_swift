//
//  Addgrammar.swift
//  VQAapplication
//
//  Created by Macbook Pro on 15/08/2025.
//

import SwiftUI

struct Addgrammar: View {
    @State private var LHS : String = ""
    @State private var RHS : String = ""
    @State private var entity : String = ""
    @State private var Voca : String = ""
    var body: some View {
        VStack(alignment: .leading, spacing: 16){
            //LHS
            Text("Enter Left Hand side")
            //
                .padding(.top,20)
            
            TextField("enter LHS ", text : $LHS)
                .padding(8)
                .background(Color(.systemGray6))
                .shadow(color:Color.gray , radius: 10)
                .cornerRadius(10)
            
            //RHS
            Text("Enter RHS Hand side")
            //
            
            TextField("enter RHS ", text : $RHS)
                .padding(8)
                .background(Color(.systemGray6))
                .shadow(color:Color.gray , radius: 10)
                .cornerRadius(10)
            //ENTITY INPUT
            Text("Add Vocabulary Against ")
            //
            
            TextField("enter CFG genaric form ", text : $entity)
                .padding(8)
                .background(Color(.systemGray6))
                .shadow(color:Color.gray , radius: 10)
                .cornerRadius(10)
            //ADD VOCABULARY
            Text("Add Vocabulary ")
            //
            
            TextField("enter vocabulary ", text : $Voca)
                .padding(8)
                .background(Color(.systemGray6))
                .shadow(color:Color.gray , radius: 10)
                .cornerRadius(10)
            Spacer(minLength: nil)
            Button("Submit", action: {
                print("data submitted")
            })
            .padding(7)
            .frame(maxWidth: .infinity)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .shadow(radius: 5)
            
            Spacer()
            Spacer()
            Spacer()
            
        }.padding(10)
        .navigationTitle("Add Grammar")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.cyan)
        .cornerRadius(20)
        .cornerRadius(30)
        //        .background(Color.gray)
    }
}


#Preview {
    NavigationView{
        Addgrammar()
    }
}
