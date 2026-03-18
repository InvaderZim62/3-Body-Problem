//
//  GameViewController.swift
//  TestGravity
//
//  Created by Phil Stern on 3/18/26.
//

import UIKit
import QuartzCore
import SceneKit

struct Constant {
    static let nominalCameraDistance: Float = 12
}

class GameViewController: UIViewController {

    lazy var scene = Scene(view: view)

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        let sphereNode1 = createSphereNode()
        sphereNode1.position = SCNVector3(-1, 1, 0)
        sphereNode1.physicsBody?.velocity = SCNVector3(0.5, 0, 0)
        scene.scnScene.rootNode.addChildNode(sphereNode1)

        let sphereNode2 = createSphereNode()
        sphereNode2.position = SCNVector3(1, 0, 0)
        sphereNode2.physicsBody?.velocity = SCNVector3(0, -0.5, 0)
        scene.scnScene.rootNode.addChildNode(sphereNode2)
        
        let sphereNode3 = createSphereNode()
        sphereNode3.position = SCNVector3(-1, -1, 0)
        sphereNode3.physicsBody?.velocity = SCNVector3(0, 0.5, 0)
        scene.scnScene.rootNode.addChildNode(sphereNode3)
    }
    
    // sphere node with radial gravity field and no drag
    private func createSphereNode() -> SCNNode {
        let sphere = SCNSphere(radius: 0.1)
        sphere.firstMaterial?.diffuse.contents = UIColor.red
        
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
