//
//  GameViewController.swift
//  TestGravity
//
//  Created by Phil Stern on 3/18/26.
//
//  Note: Added SceneDelegate and associated key to Info.plist to get rid of warning:
//        'UIScene' lifecycle will soon be required. Failure to adopt will result in an assert in the future.
//        (see SceneKit notes)
//

import UIKit
import QuartzCore
import SceneKit

class GameViewController: UIViewController {

    let scnScene = SCNScene()

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        setupScene()
        
        let sphereNode1 = createSphereNode(color: .red)
        sphereNode1.position = SCNVector3(-1, 1, 0)
        sphereNode1.physicsBody?.velocity = SCNVector3(0.34, 0, 0)
        scnScene.rootNode.addChildNode(sphereNode1)

        let sphereNode2 = createSphereNode(color: .green)
        sphereNode2.position = SCNVector3(1, 0, 0)
        sphereNode2.physicsBody?.velocity = SCNVector3(-0.16, -0.5, 0.5)
        scnScene.rootNode.addChildNode(sphereNode2)
        
        let sphereNode3 = createSphereNode(color: .blue)
        sphereNode3.position = SCNVector3(-1, -1, 0)
        sphereNode3.physicsBody?.velocity = SCNVector3(-0.16, 0.5, -0.5)
        scnScene.rootNode.addChildNode(sphereNode3)
    }
    
    private func setupScene() {
        if let scnView = view as? SCNView {
            scnView.allowsCameraControl = true
            scnView.autoenablesDefaultLighting = true
            scnView.scene = scnScene
        }
        
        let cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        cameraNode.position = SCNVector3(0, 0, 10)
        scnScene.rootNode.addChildNode(cameraNode)
    }
    
    // sphere node with radial gravity field and no drag
    private func createSphereNode(color: UIColor) -> SCNNode {
        let sphere = SCNSphere(radius: 0.1)
        sphere.firstMaterial?.diffuse.contents = color
        
        let sphereNode = SCNNode(geometry: sphere)
        sphereNode.position = SCNVector3(0, 0, 0)
        sphereNode.physicsBody = SCNPhysicsBody(type: .dynamic, shape: nil)
        sphereNode.physicsBody?.isAffectedByGravity = false
        sphereNode.physicsBody?.velocity = SCNVector3(0, -0.5, 0)  // initial velocity
        sphereNode.physicsBody?.damping = 0  // no drag

        sphereNode.physicsField = .radialGravity()
        
        return sphereNode
    }
}
