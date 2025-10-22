//
//  AddVocabularyView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 19/09/2025.
//

//import SwiftUI
//
//struct AddVocabularyView: View {
//    var body: some View {
//        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
//    }
//}
//
//#Preview {
//    AddVocabularyView()
//}
//simple version-1
//import SwiftUI
//
//struct AddVocabularyView: View {
//    @State private var posTag: String = ""
//    @State private var word: String = ""
//    @State private var isLoading: Bool = false
//    
//    var body: some View {
//        NavigationStack {
//            ZStack {
//                VStack(alignment: .leading, spacing: 20) {
//                    
//                    // POS Tag Input
//                    TextField("Enter POS Tag (e.g. NN, VBZ, JJ)", text: $posTag)
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(8)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 8)
//                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
//                        )
//                    
//                    // Vocabulary Word Input
//                    TextField("Enter Vocabulary Word", text: $word)
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(8)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 8)
//                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
//                        )
//                    
//                    // Save Button
//                    Button(action: {
//                        isLoading = true
//                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//                            isLoading = false
//                        }
//                    }) {
//                        HStack {
//                            Image(systemName: "tray.and.arrow.down.fill")
//                            Text("Save Word")
//                                .fontWeight(.bold)
//                        }
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .foregroundColor(.white)
//                        .cornerRadius(12)
//                    }
//                    .disabled(isLoading)
//                    
//                    // Loading Indicator
//                    if isLoading {
//                        HStack {
//                            Spacer()
//                            ProgressView()
//                                .progressViewStyle(CircularProgressViewStyle())
//                            Spacer()
//                        }
//                        .padding()
//                    }
//                    
//                    Spacer()
//                }
//                .padding()
//            }
//            .navigationTitle("Add Vocabulary")
//            .navigationBarTitleDisplayMode(.inline)
//            .background(AppColors.customBackground)
//        }
//    }
//}
////struct AddVocabularyView_Previews: PreviewProvider {
////    static var previews: some View {
////        NavigationStack {
////            AddVocabularyView()
////        }
////    }
////}
//#Preview {
//    AddVocabularyView()
//}
//version-2
import SwiftUI

struct AddVocabularyView: View {
    @StateObject private var viewModel = AddVocabularyViewModel()
    
    var body: some View {
//        NavigationStack {
            ZStack {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // POS Tag Input
                    TextField("Enter POS Tag (e.g. NN, VBZ, JJ)", text: $viewModel.postag)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    
                    // Vocabulary Word Input
                    TextField("Enter Vocabulary Word", text: $viewModel.word)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    
                    // Save Button
                    Button(action: {
                        viewModel.addVocabulary()
                    }) {
                        HStack {
                            Image(systemName: "tray.and.arrow.down.fill")
                            Text("Save Word")
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(viewModel.isLoading)
                    
                    // Loading Indicator
                    if viewModel.isLoading {
                        HStack {
                            Spacer()
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle())
                            Spacer()
                        }
                        .padding()
                    }
                    
                    // Success / Error messages
                    if let success = viewModel.successMessage {
                        Text(success)
                            .foregroundColor(.green)
                            .font(.subheadline)
                            .padding(.top, 5)
                    }
                    
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.subheadline)
                            .padding(.top, 5)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Add Vocabulary")
            .navigationBarTitleDisplayMode(.inline)
            .background(AppColors.customBackground)
            .ignoresSafeArea(.keyboard, edges: .bottom)
        }
    }
//}

#Preview {
    NavigationView {
        AddVocabularyView()
    }
}

