//
//  BaseViewController.swift
//  pokemon
//
//  Created by Muhammad Arif on 11/04/26.
//

import Foundation
import SwiftUI
import UIKit
import Combine


class BaseViewController: UIViewController, SelfSizingHostingProtocol {
    var sheetHeight = PassthroughSubject<CGFloat, Never>()
    var cancellables = Set<AnyCancellable>()
    var maxHeightPercentage: CGFloat?
    var fullHeightPercentage: CGFloat?
    var currentTotalHeight: CGFloat = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        bindSheetHeight()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }

    
    func getControllerHeight(_ height: CGFloat) {
        sheetHeight.send(height)
    }
    

    

}

extension BaseViewController {
    
    func bindSheetHeight() {
        sheetHeight
            .receive(on: RunLoop.main)
            .sink { [weak self] height in
                self?.currentTotalHeight = height
                var totalHeight = height
                if let maxHeightPercentage = self?.maxHeightPercentage {
                    totalHeight =
                        UIScreen.main.bounds.height * maxHeightPercentage / 100
                }
                if let fullHeightPercentage = self?.fullHeightPercentage {
                    totalHeight =
                        UIScreen.main.bounds.height * fullHeightPercentage / 100
                }
             
            }
            .store(in: &cancellables)
    }
    
    func embed<Content: View>(_ swiftUIView: Content, in container: UIView,
                              topPadding: CGFloat = Constants.TOTAL_HEIGHT_HEADER) {
        let hostingController = SelfSizingHostingController(rootView: swiftUIView)
        addChild(hostingController)
        container.addSubview(hostingController.view)
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        hostingController.delegate = self
        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(equalTo: container.topAnchor, constant: topPadding),
            hostingController.view.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            hostingController.view.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            hostingController.view.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])

        hostingController.didMove(toParent: self)
    }
}
