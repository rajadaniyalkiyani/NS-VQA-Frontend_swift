//////
//////  InteractionLogView.swift
//////  VQAapplication
//////
//////  Created by Macbook Pro on 18/09/2025.
//////
////
////import SwiftUI
////
////struct InteractionLogView: View {
////    var body: some View {
////        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
////    }
////}
////
////#Preview {
////    InteractionLogView()
////}
//import SwiftUI
//
//struct InteractionLogView: View {
//    struct Interaction: Identifiable {
//        let id = UUID()
//        let question: String
//        let answer: String
//    }
//
//    // Sample data
//    let interactions: [Interaction] = [
//        Interaction(question: "What is in front of me?", answer: "A person is standing in front of you."),
//        Interaction(question: "What is on the table?", answer: "There is a laptop on the table."),
//        Interaction(question: "What is on my right?", answer: "There is a chair on your right side.")
//    ]
//    
//    var body: some View {
//        NavigationView {
//            VStack(spacing: 20) {
//                
//                // Header Icon
//                Image(systemName: "list.bullet.rectangle.portrait")
//                    .resizable()
//                    .frame(width: 80, height: 80)
//                    .foregroundColor(.blue)
//                    .padding(.top, 20)
//                
//                // Title
//                Text("Interaction Log")
//                    .font(.title2)
//                    .fontWeight(.bold)
//                    .foregroundColor(.blue)
//                
//                // Scrollable Log Section
//                ScrollView {
//                    VStack(spacing: 15) {
//                        ForEach(interactions) { item in
//                            HStack(alignment: .top, spacing: 10) {
//                                Image(systemName: "person.fill.viewfinder")
//                                    .resizable()
//                                    .frame(width: 40, height: 40)
//                                    .foregroundColor(.gray)
//                                
//                                VStack(alignment: .leading, spacing: 6) {
//                                    Text("Q: \(item.question)")
//                                        .font(.headline)
//                                        .foregroundColor(.black)
//                                    Text("A: \(item.answer)")
//                                        .foregroundColor(.gray)
//                                }
//                                Spacer()
//                            }
//                            .padding()
//                            .background(Color.white)
//                            .cornerRadius(12)
//                            .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
//                        }
//                    }
//                    .padding()
//                }
//                .background(Color.black)
//                .cornerRadius(20)
//                .padding(.horizontal)
//                
//                Spacer()
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//            .background(Color(.systemGray6).ignoresSafeArea())
//            .navigationTitle("InteractionLog")
//            .navigationBarTitleDisplayMode(.inline)
//        }
//    }
//}
//
//#Preview {
//    InteractionLogView()
//}

//
//  InteractionLogView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 18/09/2025.
//

import SwiftUI

struct InteractionLogView: View {
    @StateObject private var viewModel = BlindHistoryViewModel()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                
                // Header Icon
                Image(systemName: "list.bullet.rectangle.portrait")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.blue)
                    .padding(.top, 20)
                
                // Title
                Text("Interaction Log")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                
                // Scrollable Log Section
                if viewModel.isLoading {
                    ProgressView("Loading history...")
                        .padding()
                } else if let error = viewModel.errorMessage {
                    Text("Error: \(error)")
                        .foregroundColor(.red)
                        .padding()
                } else if viewModel.history.isEmpty {
                    Text("No interactions found.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 15) {
                            ForEach(viewModel.history) { item in
                                HStack(alignment: .top, spacing: 10) {
                                    Image(systemName: "person.fill.viewfinder")
                                        .resizable()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(.gray)
                                    
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("Q: \(item.question)")
                                            .font(.headline)
                                            .foregroundColor(.black)
                                        Text("A: \(item.answer)")
                                            .foregroundColor(.gray)
                                        
                                        if let imagePath = item.image_path {
                                            Text("📷 \(imagePath)")
                                                .font(.caption)
                                                .foregroundColor(.blue)
                                        }
                                        
                                        Text(item.created_at)
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                    Spacer()
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                                .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
                            }
                        }
                        .padding()
                    }
                    .background(Color.black)
                    .cornerRadius(20)
                    .padding(.horizontal)
                }
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGray6).ignoresSafeArea())
            .navigationTitle("InteractionLog")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                viewModel.fetchHistory()
            }
        }
    }
}

#Preview {
    InteractionLogView()
}
