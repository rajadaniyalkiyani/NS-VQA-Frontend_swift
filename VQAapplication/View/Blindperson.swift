//
//  Blindperson.swift
//  VQAapplication
//
//  Created by Macbook Pro on 15/08/2025.
//

import SwiftUI
import UIKit



struct CameraView: UIViewControllerRepresentable {
    @Environment(\.presentationMode) var presentationMode
    @Binding var image: UIImage?

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            picker.sourceType = .camera
        }
        else {
            picker.sourceType = .photoLibrary
            print("Camera not available, using photo library instead.")
        }
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {
        // No update needed
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        var parent: CameraView

        init(_ parent: CameraView) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                parent.image = uiImage
            }
            parent.presentationMode.wrappedValue.dismiss()
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.presentationMode.wrappedValue.dismiss()
        }
    }
}

struct Blindperson: View {
    
    @State private var showCamera = false
    @State private var capturedImage: UIImage?

    var body: some View {
            ScrollView{
                VStack{
                    VStack{
                        Image("eyeicon-removebg-preview")
                            .resizable()
                            .scaledToFit()
                        Text("Welcome Blind User")
                            .bold()

                    }
                    VStack{
                        if let image = capturedImage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                
                            
                        } else {
                            Text("No image captured")
                        }
                        Button("Take Photo") {
                            showCamera = true
                        }
                        .sheet(isPresented: $showCamera) {
                            CameraView(image: $capturedImage)
                        }
                    }
                    .frame(width: 300 , height: 300)
                    .padding(20)
                    .background(Color.white)
                    .cornerRadius(20)
                
                    Image("microphoneicon-removebg-preview")
                        .resizable()
                        .scaledToFit()
                        .scaleEffect(0.5)
                    
                    
                }
                .navigationTitle("Blind")
                .navigationBarItems(
                    trailing: NavigationLink("Assistant", destination: Login()))
                .navigationBarTitleDisplayMode(.inline)
                .frame(maxWidth: .infinity, maxHeight: 700)
                .padding()
                .background(AppColors.primaryColor)
            }
        }
    }


#Preview {
    NavigationStack{
        Blindperson()
    }
}
