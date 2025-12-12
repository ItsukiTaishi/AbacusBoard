//
//  MyScene.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/09.
//

import SpriteKit



class MyScene:SKScene {

  
    var spriteNode: SKSpriteNode?
    
        override func didMove(to view: SKView) {
            spriteNode = childNode(withName: "01") as? SKSpriteNode
            
            if let sprite = spriteNode {
                print("ノード取得成功：\(sprite)")
                
                
            }
            
            let floor = SKShapeNode(rectOf: .init(width: 1000, height: 10))
                    floor.name = "floor"
                    floor.position = .init(x: frame.midX, y: -100)
            floor.fillColor = .black
                    floor.physicsBody = .init(rectangleOf: .init(width: 1000, height: 10))
                    floor.physicsBody?.isDynamic = false
                    addChild(floor)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first,
              let sprite = spriteNode else { return }
        
        let location = touch.location(in: self)
        
        let moveAction = SKAction.move(to: location, duration: 0.1)
        
        sprite.run(moveAction)
    }
    
    
}
