//
//  ValidateCFGView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 21/09/2025.
//


//import SwiftUI
//
//struct ValidateCFGView: View {
//    @State private var questionText: String = ""
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 20) {
//                // Title
//                Text("Validate CFG")
//                    .font(.title2)
//                    .fontWeight(.bold)
//                    .padding(.top)
//                
//                // Text input
//                TextField("Enter your question...", text: $questionText)
//                    .padding()
//                    .background(Color(.systemGray6))
//                    .cornerRadius(8)
//                    .padding(.horizontal)
//                
//                // Validate button
//                Button(action: {
//                    // Action for validation
//                }) {
//                    Text("Validate")
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .cornerRadius(8)
//                }
//                .padding(.horizontal)
//                
//                Spacer()
//            }
//            .navigationBarTitle("ValidateCFG", displayMode: .inline)
//            .background(AppColors.customBackground)
//            // Optional: Add back button if needed
//        }
//    }
//}
//
//struct ValidateCFGView_Previews: PreviewProvider {
//    static var previews: some View {
//        ValidateCFGView()
//    }
//}


// MARK: this is real data view connected with backend
import SwiftUI

struct ValidateCFGView: View {
    @StateObject private var viewModel = CFGValidateViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Title
                Text("Validate CFG")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top)
                
                // Text input
                TextField("Enter your question...", text: $viewModel.question)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.horizontal)
                
                // Validate button
                Button(action: {
                    viewModel.validateQuestion()
                }) {
                    Text("Validate")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // Show validation message or error
                if viewModel.isLoading {
                    ProgressView("Validating...")
                        .padding()
                } else if let message = viewModel.validationMessage {
                    Text("✅ \(message)")
                        .foregroundColor(.green)
                        .padding(.horizontal)
                } else if let error = viewModel.errorMessage {
                    Text("❌ \(error)")
                        .foregroundColor(.red)
                        .padding(.horizontal)
                }
                
                Spacer()
            }
            .navigationBarTitle("ValidateCFG", displayMode: .inline)
            .background(AppColors.customBackground)
        }
    }
}

struct ValidateCFGView_Previews: PreviewProvider {
    static var previews: some View {
        ValidateCFGView()
    }
}
