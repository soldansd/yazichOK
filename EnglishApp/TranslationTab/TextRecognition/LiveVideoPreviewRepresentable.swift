//
//  LiveVideoPreviewRepresentable.swift
//  EnglishApp
//
//  Created by Daniil on 13/04/2026.
//

import Foundation
import TextRecognitionModule
import SwiftUI

struct LiveVideoPreview: UIViewControllerRepresentable {
    
    func makeUIViewController(context: Context) -> some UIViewController {
        let visionManager = VisionManager()
        let cameraManager = CameraManager()
        let translationManager = TranslationManager()
        let viewModel = LiveTextRecognitionViewModel(visionManager: visionManager, translationManager: translationManager)
        let viewController = LiveVideoPreviewViewController(viewModel: viewModel, cameraManager: cameraManager)
        return viewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        
    }
}
