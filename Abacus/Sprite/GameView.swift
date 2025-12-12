//
//  GameView.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/10.
//

import SwiftUI
import SpriteKit

struct GameView: View {
        var scene: SKScene {
         
            guard let scene = SKScene(fileNamed: "MyScene")as? MyScene else {
                fatalError("MyScene が見つかりません")
            }
            scene.scaleMode = .aspectFill
            return scene
                
            }
        
        
    var body: some View {
        
            SpriteView(scene: scene)
        
        
            .ignoresSafeArea()
    }
}

#Preview {
   GameView()
}
