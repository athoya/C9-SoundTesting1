//
//  ContentView.swift
//  SFXTesting1
//
//  Created by Athoya on 03/03/26.
//
import SwiftUI
import AVFoundation

struct ContentView: View {
    @State var audioPlayer: AVAudioPlayer!

    var body: some View {
        VStack {
            Button(action: {
                self.playSound(fileName: "string_1", type: "wav")
            }, label: {
                Text("Play String")
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 16).fill(.black))
            })
        }
    }
    
    func playSound(fileName: String, type: String) {
        let soundUrl = Bundle.main.path(forResource: fileName, ofType: type)
        let nsurl = NSURL.fileURL(withPath: soundUrl!)
        audioPlayer = try! AVAudioPlayer(contentsOf: nsurl)
        audioPlayer.play(atTime: audioPlayer.deviceCurrentTime)
    }
}

#Preview {
    ContentView()
}
