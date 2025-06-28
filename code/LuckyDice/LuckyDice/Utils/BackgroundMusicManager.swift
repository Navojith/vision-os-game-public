//
//  BackgroundMusicManager.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 26/06/2025.
//

import Foundation
import AVFoundation

final class BackgroundMusicManager {
  static let shared = BackgroundMusicManager()
  static var isPlaying: Bool { BackgroundMusicManager.shared.player?.isPlaying ?? false }
  private var player: AVAudioPlayer?

  private init() {
    guard let url = Bundle.main.url(forResource: "BGMusic", withExtension: "mp3") else { return }
    player = try? AVAudioPlayer(contentsOf: url)
    player?.numberOfLoops = -1 
    player?.volume = 0.3
  }

  func play() { player?.play() }
  func stop() { player?.stop() }
}
