//
//  ContentView.swift
//  BipTheGuy
//
//  Created by GARCIA, YAHIR on 4/9/26.
//

import SwiftUI
import AVFAudio
import PhotosUI

struct ContentView: View {
    @State private var audioPlayer: AVAudioPlayer!
    @State private var isFullSize = true
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var bipImage = Image("clown")
    
    var body: some View {
        VStack {
            Spacer()
            
            bipImage
                .resizable()
                .scaledToFit()
                .scaleEffect(isFullSize ? 1.0 : 0.9)
                .onTapGesture {
                    playSound(soundName: "punchSound")
                    isFullSize = false // will immeditely shrink using using .scaleEffect to 90% of size
                    withAnimation (.spring(response: 0.3, dampingFraction: 0.3)){
                        isFullSize = true // will go from 90% to 100% size but using the .spring animation
                    }
                    
                }
            
            Spacer()
            
            PhotosPicker(selection: $selectedPhoto, matching: .images, preferredItemEncoding: .automatic) {
                Label("Photo Library", systemImage: "photo.fill.on.rectangle.fill")
            }
                .onChange(of: selectedPhoto) {
                    Task {
                        guard let selectedImage = try? await
                                selectedPhoto?.loadTransferable(type: Image.self) else {
                            print("😡 ERROR: Could not get get Image from loadTransferrable")
                            return
                        }
                        bipImage = selectedImage
                    }
                }
                    
            }
                .padding()
            }
            

      
    func nonRepeatingRandom(lastNumber: Int, upperBound: Int) ->
    Int {
        var newNumber: Int
        
        repeat {
            newNumber = Int.random(in: 0...upperBound)
        } while newNumber == lastNumber
        return newNumber
    }
    func playSound(soundName: String) {
        if audioPlayer != nil && audioPlayer.isPlaying {
                audioPlayer.stop()
        }
        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡 Could not read file named \(soundName)")
            return
        }
        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer.play()
        } catch {
            print("😡 Error: \(error.localizedDescription) creatingaudioPlayer")
            
        }
    }
}

#Preview {
    ContentView()
}
