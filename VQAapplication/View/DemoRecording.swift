//
//  DemoRecording.swift
//  VQAapplication
//
//  Created by Macbook Pro on 30/09/2025.
//


//
//  DemoRecording.swift
//  YourAppName
//
//  Created by [Your Name] on [Date].
//

import SwiftUI
import AVFoundation

struct DemoRecording: View {
    @StateObject private var recorder = AudioRecorder()
    @State private var resultText: String = ""
    @State private var isRecording: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button(action: {
                if !isRecording {
                    recorder.startRecording { url in
                        isRecording = true
                        print("Recording started: \(url)")
                        
                        // Stop after 5 seconds
                        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                            recorder.stopRecording { fileURL in
                                isRecording = false
                                print("Recording stopped: \(fileURL)")
                                uploadRecording(fileURL: fileURL) // Send to backend
                            }
                        }
                    }
                }
            }) {
                Text(isRecording ? "Recording..." : "Press to Record 5 sec")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(isRecording ? Color.red : Color.green)
                    .foregroundColor(.white)
                    .clipShape(Capsule())
            }
            .disabled(isRecording)
            
            Text("Result: \(resultText)")
                .font(.title3)
                .padding()
        }
        .padding()
    }
    
    // Upload recording to backend
    func uploadRecording(fileURL: URL) {
        let boundary = UUID().uuidString
        var request = URLRequest(url: URL(string: "http://192.168.100.162:5002/transcribe")!) // 👈 Replace with your CONFIG.LAN
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        var body = Data()
        let filename = "recording.wav"
        let mimetype = "audio/wav"
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"audio\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: \(mimetype)\r\n\r\n".data(using: .utf8)!)
        body.append(try! Data(contentsOf: fileURL))
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        
        URLSession.shared.uploadTask(with: request, from: body) { data, response, error in
            if let data = data {
                if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                   let text = json["text"] as? String {
                    DispatchQueue.main.async {
                        self.resultText = text
                        speak(text: text) // TTS
                    }
                }
            } else if let error = error {
                print("Upload failed:", error.localizedDescription)
            }
        }.resume()
    }
    
    // Simple TTS
    func speak(text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        AVSpeechSynthesizer().speak(utterance)
    }
}

// MARK: - Audio Recorder Class
class AudioRecorder: NSObject, ObservableObject {
    private var audioRecorder: AVAudioRecorder?
    
    func startRecording(completion: @escaping (URL) -> Void) {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default)
            try audioSession.setActive(true)
            
            let url = getDocumentsDirectory().appendingPathComponent("recording.wav")
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatLinearPCM), // WAV
                AVSampleRateKey: 16000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            audioRecorder = try AVAudioRecorder(url: url, settings: settings)
            audioRecorder?.record()
            completion(url)
        } catch {
            print("Failed to start recording:", error)
        }
    }
    
    func stopRecording(completion: @escaping (URL) -> Void) {
        audioRecorder?.stop()
        if let url = audioRecorder?.url {
            completion(url)
        }
    }
    
    private func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
}
#Preview{
    DemoRecording()
}
