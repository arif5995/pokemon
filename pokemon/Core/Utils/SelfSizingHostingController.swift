//
//  SelfSizingHostingController.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
import SwiftUI

protocol SelfSizingHostingProtocol: AnyObject {
    func getControllerHeight(_ height: CGFloat)
}

class SelfSizingHostingController<Content>: UIHostingController<Content> where Content: View {
    weak var delegate: SelfSizingHostingProtocol?
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        self.view.invalidateIntrinsicContentSize()
        delegate?.getControllerHeight(self.view.intrinsicContentSize.height)
    }
}
