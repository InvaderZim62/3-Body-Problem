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
//  This runs in the Simulator, but not on a real device.  The spheres briefly appear, then disappear.
//  I think they fly off the screen.  The spheres stay if I don't add a radialGravity physics field, or
//  if I set the strength close to zero (0.0000001), but that turns off the field.  Other physics
//  fields (ex. vortex) work on a real device.
//  I tried it on:
//  - iPhone 16e iOS 26.3.1
//  - iPhone 8   iOS 16.7.11
//

import UIKit
import QuartzCore
import SceneKit

class GameViewController: UIViewController {

    let scnScene = SCNScene()

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        setupScene()
        
//        // this applies a gravity field at scene center to attract all nodes (works on real device);
//        // comment out radialGravity in createSphereNode, if using
//        let gravityNode = SCNNode()
//        gravityNode.position = SCNVector3(0, 0, 0)
//        gravityNode.physicsField = .radialGravity()
//        scnScene.rootNode.addChildNode(gravityNode)
        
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
        
        // provide a plane/floor for context
        let plane = SCNPlane(width: 4, height: 4)
        plane.materials.first?.diffuse.contents = UIColor.black.withAlphaComponent(0.2)
        let planeNode = SCNNode(geometry: plane)
        planeNode.transform = SCNMatrix4Rotate(planeNode.transform, -.pi / 2, 1, 0, 0)  // rotate before setting position
        planeNode.position = SCNVector3(0, -3, 0)
        planeNode.physicsBody = SCNPhysicsBody(type: .static, shape: nil)
        planeNode.physicsBody?.mass = 0
        scnScene.rootNode.addChildNode(planeNode)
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
        sphereNode.physicsBody = SCNPhysicsBody(type: .dynamic, shape: nil)
        sphereNode.physicsBody?.isAffectedByGravity = false
        sphereNode.physicsBody?.damping = 0  // no drag

        sphereNode.physicsField = .radialGravity()
        
//        // this version lets you specify field strength
//        let radialGravity = SCNPhysicsField.radialGravity()
//        radialGravity.strength = 0.0000001  // even with a tiny field, the spheres fly off the screen
//        sphereNode.physicsField = radialGravity
        
        return sphereNode
    }
}
