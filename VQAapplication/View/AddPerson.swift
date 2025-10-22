////
////  AddPerson.swift
////  VQAapplication
////
////  Created by Macbook Pro on 14/08/2025.
////
//
//import SwiftUI
//
//struct AddPerson: View {
//    @State private var text:  String = ""
//    @State private var text1: String = ""
//    
//    var body: some View {
//            VStack{
//                HStack{
//                    Image(systemName: "person")
//                        .padding(4)
//                    TextField("enter name of person",text : $text)
//                        .padding(8)
//                }
//                .padding()
//                .background(Color.white)
//                .cornerRadius(20)
//                .shadow(radius: 1)
//                HStack{
//                    Image(systemName: "person.2")
//                        .padding(4)
//                    TextField("enter relation of person",text : $text1)
//                        .padding(8)
//                }
//                .padding()
//                .background(Color.white)
//                .cornerRadius(20)
//                .shadow(radius: 1)
//                HStack{
//                    Rectangle()
//                        .frame(width: 100 , height: 100)
//                        .cornerRadius(10)
//                    HStack{
//                        Image(systemName: "camera.fill")
//                            .padding(4)
//                        TextField("upload images",text : $text1)
//                            .padding(8)
//                    }
//                    .background(Color.white)
//                    .cornerRadius(10)
//                }
//                Button("Save Contact", action: {print("contact saved")})
//                    .padding()
//                    .frame(maxWidth:.infinity)
//                    .background(Color.white)
//                    .cornerRadius(20)
//                Spacer()
//            }
//            .padding(10)
//            .navigationTitle("Add Person")
//            .navigationBarTitleDisplayMode(.inline)
//            .foregroundColor(Color.black)
//            .background(Color.cyan)
//            .cornerRadius(10)
//            
//            
//        }
//        
//       
//    }
//
//
//#Preview {
//    NavigationView(){
//        AddPerson()
//    }
//}
