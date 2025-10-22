//
//  Signup.swift
//  VQAapplication
//
//  Created by Macbook Pro on 11/08/2025.
//

import SwiftUI

struct Signup: View {
    @State private var text:String = ""
    @State private var isChecked: Bool = false
    @State private var selection = "user"
    let options = ["assistant" ]
    

    var body: some View {
        NavigationView{
            VStack{
                Text("Create the account to access the personalized  features.")
                
                Spacer(minLength: 20)
                HStack {
                    Image(systemName: "envelope.fill") // your icon
                        .foregroundColor(.gray)
                        .padding(4)
                    TextField("Your Email Address", text: $text)
                        .padding(8)
                }
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .padding(8)
                HStack {
                    Image(systemName: "exclamationmark.lock.fill") // your icon
                        .foregroundColor(.gray)
                        .padding(4)
                    TextField(" Enter Your Password", text: $text)
                        .padding(8)
                }
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .padding(8)
                HStack {
                    Image(systemName: "person.fill") // your icon
                        .foregroundColor(.gray)
                        .padding(6)
                    Spacer()
                    Text("select the role                                 ")
                        .foregroundColor(Color.gray.opacity(0.7))
                        .padding(.trailing , 10)
                    Spacer()
                    Picker("Selected Role",selection: $selection){ForEach(options, id:\.self){option in Text(option).tag(option)
                    }
                        
                    }.pickerStyle(MenuPickerStyle())
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        .padding(4)
                    Spacer()
                }
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .padding(8)
                HStack {
                    Button(action: {
                        self.isChecked.toggle()
                    }) {
                        Image(systemName: isChecked ? "checkmark.square" : "square")
                            .foregroundColor(.blue)
                    }
                    
                    Text("I agree to the Terms and Conditions")
                        .font(.body)
                }
                .padding()
                Button("Signup") {
                }
                .foregroundColor(Color.white)
                .frame(maxWidth: .infinity ,alignment: .center )
                .background(Color.accentColor)
                .cornerRadius(7)
                .padding(8)
                Spacer(minLength: nil)
                
                HStack{
                    Text("If have account login:")
                    NavigationLink("Login", destination: Login())
                }
                Spacer()
                
            }.navigationBarTitleDisplayMode(.automatic)
                .background(AppColors.primaryColor)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Text("SignUp")
                            .font(.largeTitle)
                            .bold()
                            .padding(10)
                        
                        
                    }
                }
        }
        
    }
}

#Preview {
    Signup()
}
