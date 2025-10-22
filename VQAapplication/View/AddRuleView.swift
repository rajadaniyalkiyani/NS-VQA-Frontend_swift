////
////  AddRuleView.swift
////  VQAapplication
////
////  Created by Macbook Pro on 18/09/2025.
////
//
////import SwiftUI
////
////struct AddRuleView: View {
////    var body: some View {
////        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
////    }
////}
////
////#Preview {
////    AddRuleView()
////}
import SwiftUI
//
//// This is the new screen for adding a rule
//struct AddRuleView: View {
//    @State private var question: String = ""
//    @Environment(\.dismiss) var dismiss
//    
//    var body: some View {
//        NavigationView {
//            VStack(alignment: .leading, spacing: 20) {
//                
//                Text("Enter Question")
//                    .font(.headline)
//                
//                TextField("Type a question...", text: $question)
//                    .textFieldStyle(RoundedBorderTextFieldStyle())
//                    .padding()
//                    .background(Color.white)
//                    .cornerRadius(10)
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 10)
//                            .stroke(Color.gray, lineWidth: 1)
//                    )
//                
//                NavigationLink(destination:AddPOSTagView() ) {
//                    Text("ADD POS TAG")
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .cornerRadius(10)
//                }
//                
//                Spacer()
//            }
//            .padding()
//            .navigationTitle("Add Rule")
//            .background(AppColors.customBackground)
//            .toolbar {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button(action: {
//                        dismiss() // go back
//                    }) {
////                        Image(systemName: "arrow.left")
////                            .foregroundColor(.black)
//                    }
//                }
//            }
//        }
//    }
//}
//
//// Preview
//struct AddRuleView_Previews: PreviewProvider {
//    static var previews: some View {
//        AddRuleView()
//    }
//}
// version-2

import SwiftUI

//
//class AddRuleViewModel1: ObservableObject {
//    @Published var question: String = ""
//   
//    init() {
//    }
//}

struct AddRuleView: View {
    @State private var question: String = ""
    @StateObject private var viewModel = AddRuleViewModel()
    @Environment(\.dismiss) var dismiss
    
    

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Enter Question")
                    .font(.headline)
                
                TextField("Type a question...", text: $viewModel.question)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                
                Button(action: {
                    viewModel.addRule()
                }) {
                    if viewModel.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    } else {
                        Text("Add Rule")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                }
                .disabled(viewModel.isLoading)
                
                if let successMessage = viewModel.successMessage {
                    Text(successMessage)
                        .foregroundColor(.green)
                }
                
                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Add Rule")
            .background(Color(UIColor.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: viewModel.successMessage) { oldValue, newValue in
                if newValue != nil {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        dismiss()
                    }
                }
            }
        }
    }
}
struct AddRuleView_Previews: PreviewProvider {
    static var previews: some View {
        AddRuleView()
    }
}
// version-3
//import SwiftUI
//
//class AddRuleViewModel1: ObservableObject {
//    @Published var question: String = ""
//    @Published var answer: String = "" // Add answer property
//    
//    init() {
//    }
//    
//   
//}
//
//struct AddRuleView: View {
//    @ObservedObject var viewModel = AddRuleViewModel1()
//    @Environment(\.dismiss) var dismiss
//    
//    var body: some View {
//        NavigationView {
//            VStack(alignment: .leading, spacing: 20) {
//                TextField("Enter your question", text: $viewModel.question)
//                    .padding()
//                    .background(Color.gray.opacity(0.1))
//                    .cornerRadius(8)
//                
//                // Add a button to save the rule and dismiss the view
//                Button("Save Rule") {
//                    // Handle saving the rule (e.g., using a function in your ViewModel)
//                    print("Question: \(viewModel.question)")
//                    dismiss() // Dismiss the view
//                }
//                .padding()
//                .background(Color.blue)
//                .foregroundColor(.white)
//                .cornerRadius(8)
//            }
//            .padding()
//            .navigationTitle("Add Rule")
//        }
//    }
//}
//
//struct AddRuleView_Previews: PreviewProvider {
//    static var previews: some View {
//        AddRuleView()
//    }
//}
