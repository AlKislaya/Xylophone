//
//  ViewController.swift
//  Xylophone
//
//  Created by Alexandra on 7.10.25.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    
    var player: AVAudioPlayer!

    @IBAction func buttonPressed(_ sender: UIButton) {
        sender.layer.opacity = 0.8
        playSound(audioName: sender.titleLabel?.text ?? "")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            sender.layer.opacity = 1
        }
    }
    
    func playSound(audioName : String){
        let url = Bundle.main.url(forResource: audioName, withExtension: "wav")
        player = try! AVAudioPlayer(contentsOf: url!)
        player.play()
    }
}

