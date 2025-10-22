import SwiftUI

struct ContentView: View {
    var body: some View {
        // Use a NavigationStack to manage navigation within the app
        NavigationStack {
            ZStack {
                // Set the background color to a light blue/green
                AppColors.primaryColor
                    .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    VStack(spacing: 20) {
                        // Eye icon
                        Image("eyeicon-removebg-preview")
                            .resizable()
                            .scaledToFit()
//                            .font(.system(size: 70))
                            .foregroundColor(Color(red: 25/255, green: 75/255, blue: 130/255))
//                            .background {
                                // Add a circle to match the image
//                                Circle()
//                                    .fill(Color(red: 220/255, green: 240/255, blue: 240/255))
//                                    .frame(width: 150, height: 150)
//                            }
//                            .clipShape(Circle())
                        
                        // Main title text
                        Text("SEEFORME")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(.black)
                        
                        // Subheading text
                        Text("AI that sees, reasons\nand explains")
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    
                    // The NavigationLink now correctly wraps both the button and the microphone
                    NavigationLink(destination: Login()) {
                        VStack(spacing: 20) {
                            Text("Login")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.white)
                                .frame(maxWidth: 200, maxHeight: 60)
                                .background(.black)
                                .cornerRadius(30)
                            
                            // Microphone icon
                            NavigationLink(destination: DemoRecording()) {
                                Image("microphoneicon-removebg-preview")
                                    .resizable()
                                    .scaledToFit()
                                    .font(.system(size: 80))
                                    .foregroundColor(Color(red: 175/255, green: 200/255, blue: 120/255))
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
            // Set the navigation title in the toolbar
            .navigationTitle("Home")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// This is the destination view for the NavigationLink.


// Preview provider for Xcode Canvas
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
