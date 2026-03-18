//
//  Scene.swift
//  BingBangBoing
//
//  Created by Phil Stern on 2/6/26.
//
//  SceneKit axes
//       y (height)
//       |
//       |___ x (width)
//      /
//     z (length)
//

import Foundation
import SceneKit

class Scene {
    
    var scnScene: SCNScene!
    var scnView: SCNView!
    var cameraNode: SCNNode!

    private var view: UIView!  // GameViewController's view

    init(view: UIView) {
        self.view = view
        setupScene()
        setupView()
        setupCamera()
        // use default lighting (light emanates from camera)
        // see DnDDice for adding light to the default
    }

    private func setupScene() {
        scnScene = SCNScene()
        scnScene.background.contents = "Background_Diffuse.png"
    }
    
    private func setupView() {
        scnView = view as? SCNView
        scnView.allowsCameraControl = true  // true: allow standard camera controls with panning, false: move camera programmatically
        scnView.autoenablesDefaultLighting = true
        scnView.isPlaying = true  // prevent SceneKit from entering a "paused" state, if there isn't anything to animate
        scnView.scene = scnScene
//        scnView.debugOptions = .showPhysicsShapes  // for debugging
//        scnView.debugOptions = .showLightInfluences  // show location of lights
    }

    private func setupCamera() {
        cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        let cameraAngle: Float = 0 * .pi / 180  // position camera 0 degrees above horizon
        cameraNode.transform = SCNMatrix4Rotate(cameraNode.transform, -Float(cameraAngle), 1, 0, 0)
        let cameraDistance = Constant.nominalCameraDistance * (2 * Float(view.bounds.width) / 375.0 - 1)  // iPhone SE is 375 wide
        cameraNode.position = SCNVector3(0, cameraDistance * sin(cameraAngle), cameraDistance * cos(cameraAngle))
        scnScene.rootNode.addChildNode(cameraNode)
    }
}
