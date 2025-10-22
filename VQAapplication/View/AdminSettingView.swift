//
//  AdminSettingView.swift
//  VQAapplication
//
//  Created by Macbook Pro on 21/09/2025.
//

import SwiftUI

//
//  Settingview.swift
//  VQAapplication
//
//  Created by Macbook Pro on 17/08/2025.
//

//import SwiftUI
//
//struct Settingview: View {
//    var body: some View {
//        VStack{
//            Text("this is Setting")
//        }
//        .navigationTitle("Setting")
//    }
//
//}
//
//#Preview {
//    NavigationView{
//        Settingview()
//    }
//}
import SwiftUI



struct AdminSettingView: View {
    var body: some View {
            VStack(spacing: 20) {
                Spacer()
                
                // Settings icon and title
                Image(systemName: "gearshape.fill")
                    .resizable()
                    .frame(width: 60, height: 60)
                    .foregroundColor(.blue)
                
                Text("Settings")
                    .font(.title)
                    .fontWeight(.bold)
                
                Spacer()
                
                // NavigationLinks styled as buttons
                VStack(spacing: 15) {
                    NavigationLink(destination: ValidateCFGView()) {
                        Text("Validate CFG")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    NavigationLink(destination: AllBlindView()) {
                        Text("See All Blinds")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    NavigationLink(destination: AllAssistantView()) {
                        Text("See All Assistants")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 30)
                
                Spacer()
                
                // Debugger warning simulation
               
            }
            .navigationBarTitleDisplayMode(.inline)
            .navigationTitle("Settings")
            .background(AppColors.customBackground)
        }
    }


// Example destination views



struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView{
            AdminSettingView()
        }
    }
}

