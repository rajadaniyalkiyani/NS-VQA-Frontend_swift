//import SwiftUI
//
//// This is the main screen for the app, now named AdminHome
//struct AdminHome: View {
//    
//    // Sample data model for a CFG Rule
////    struct CfgRule: Identifiable {
////        let id = UUID()
////        let rule: String
////    }
//    @StateObject private var viewModel = CFGViewModel()
//    
//    // Hardcoded data to simulate fetching from a database
//    // This uses @State to allow the list to be updated if needed
////    @State private var cfgRules: [CfgRule] = [
////        CfgRule(rule: "S → WP VBZ IN NN IN PRP ."),
////        CfgRule(rule: "S → WRB EX VBZ DT NN ."),
////        CfgRule(rule: "S → WRB JJ NNS VBP RB ."),
////        CfgRule(rule: "S → WP VBZ DT NN IN NN ."),
////        CfgRule(rule: "S → WRB EX VBZ NN IN PRP .")
////    ]
//    
//    var body: some View {
//        // Use a NavigationStack to manage navigation
//        NavigationStack {
//            ZStack {
//                // Set the background color to a light blue/green
//                Color(red: 201/255, green: 228/255, blue: 228/255)
//                    .ignoresSafeArea()
//                
//                VStack(spacing: 30) {
//                    // Top icons
//                    HStack(spacing: 50) {
//                        Image(systemName: "person.fill.questionmark")
//                            .font(.system(size: 60))
//                            .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
//                        
//                        Image(systemName: "bolt.eye.fill")
//                            .font(.system(size: 60))
//                            .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
//                    }
//                    
//                    // Main title text
//                    Text("CFG Manager")
//                        .font(.system(size: 36, weight: .bold))
//                        .foregroundColor(.black)
//                    
//                    // Black scrollable section with rounded corners and shadow
//                    VStack(alignment: .leading, spacing: 15) {
//                        Text("CFG Rules")
//                            .font(.headline)
//                            .foregroundColor(.white)
//                            .padding(.top, 15)
//                            .padding(.horizontal)
//                        
//                        ScrollView {
//                            VStack(spacing: 15) {
//                                // Dynamically generate rule views from the cfgRules array
//                                ForEach(viewModel.rules) { rule in
//                                    Text(rule.rhs)
//                                        .font(.system(size: 16, weight: .regular))
//                                        .foregroundColor(.black)
//                                        .frame(maxWidth: .infinity)
//                                        .padding()
//                                        .background(.white)
//                                        .cornerRadius(10)
//                                }
//                            }
//                            .padding()
//                        }
//                        .frame(maxHeight: 300)
//                    }
//                    .background(.black.opacity(0.8))
//                    .cornerRadius(20)
//                    .padding(.horizontal)
//                    .shadow(radius: 10)
//                    
//                    // "Add New Rule" button as a NavigationLink
//                    NavigationLink(destination: AddRuleView()) {
//                        HStack {
//                            Image(systemName: "plus.circle.fill")
//                            Text("Add New Rule")
//                        }
//                        .foregroundColor(.white)
//                        .padding()
//                        .frame(maxWidth: .infinity)
//                        .background(Color.pink.opacity(0.8))
//                        .cornerRadius(10)
//                    }
//                    .padding(.horizontal)
//                    
//                    // "Add New Vocabulary" button as a NavigationLink
//                    NavigationLink(destination: AddVocabularyView()) {
//                        HStack {
//                            Image(systemName: "square.and.pencil")
//                            Text("Add New Vocabulary")
//                        }
//                        .foregroundColor(.white)
//                        .padding()
//                        .frame(maxWidth: .infinity)
//                        .background(Color.blue.opacity(0.8))
//                        .cornerRadius(10)
//                    }
//                    .padding(.horizontal)
//                }
//            }
//            .navigationTitle("AdminHome")
//            .navigationBarTitleDisplayMode(.inline)
//            .onAppear(){viewModel.fetchCFGRules()}
//        }
//    }
//}
//
//
//
//// Preview provider for Xcode Canvas
//#Preview {
//    AdminHome()
//}
//version-2

import SwiftUI

// MARK: - Subviews

struct AdminTopIcons: View {
    var body: some View {
        HStack(spacing: 50) {
//            Image(systemName: "person.fill.questionmark")
//                .font(.system(size: 30))
//                .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
//            
            Image("eyeicon-removebg-preview")
                .resizable()
                .scaledToFit()
//                .font(.system(size: 30))
                .padding(.bottom, 20)
                .padding(.leading, 20)
//                .padding(EdgeInsets(top: 0, leading: 20, bottom: 20, trailing: 0))
                .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
            
        }
    }
}

struct CFGRuleListView: View {
    @ObservedObject var viewModel: CFGViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("CFG Rules")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.top, 15)
                .padding(.horizontal)
            
            ScrollView {
                VStack(spacing: 15) {
                    ForEach(viewModel.rules) { rule in
                        Text("S-> "+rule.rhs)
                            .font(.system(size: 16))
                            .foregroundColor(.black)
                            .frame(maxWidth: 300)
                            .padding()
                            .background(.white)
                            .cornerRadius(10)
                    }
                }
                .padding()
            }
            .frame(maxHeight: 300)
        }
        .background(.black.opacity(0.8))
        .cornerRadius(20)
        .padding(.horizontal)
        .shadow(radius: 10)
    }
}

struct AdminButtonLink: View {
    let icon: String
    let title: String
    let color: Color
    let destination: AnyView
    
    var body: some View {
        NavigationLink(destination: destination) {
            HStack {
                Image(systemName: icon)
                Text(title)
            }
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(color)
            .cornerRadius(10)
        }
        .padding(.horizontal)
    }
}

// MARK: - Main AdminHome

struct AdminHome: View {
    @StateObject private var viewModel = CFGViewModel()
    
    var body: some View {
//        NavigationStack {
            ZStack {
                Color(red: 201/255, green: 228/255, blue: 228/255)
                    .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    AdminTopIcons()
                        
                    Text("CFG Manager")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.black)
                    
                    CFGRuleListView(viewModel: viewModel)
                    
                    AdminButtonLink(icon: "plus.circle.fill",
                                    title: "Add New Rule",
                                    color: Color.pink.opacity(0.8),
                                    destination: AnyView(AddRuleView()))
                    
                    AdminButtonLink(icon: "square.and.pencil",
                                    title: "Add New Vocabulary",
                                    color: Color.blue.opacity(0.8),
                                    destination: AnyView(AddVocabularyView()))
                }
            }
            .navigationTitle("AdminHome")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing:
                                    NavigationLink(
                                        destination:AdminSettingView(),
                                        label:{
                                            Image("settingicon-removebg-preview")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(width: 16 ,height: 16)
                                                .padding(.leading,30)
                                        }
                                    )
               )
            .onAppear { viewModel.fetchCFGRules() }
            .ignoresSafeArea(.keyboard, edges: .bottom)
//        }
    }
}

// MARK: - Preview
#Preview {
    NavigationView{
        AdminHome()
    }
}
