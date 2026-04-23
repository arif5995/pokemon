//
//  Constants.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
import UIKit
struct Constants {
    static let pageSize = 8
    static let HEADER_HEIGHT: CGFloat = 44
    static let TOP_SAFE_AREA_HEIGHT: CGFloat = UIApplication.shared.windows.first?.safeAreaInsets.top ?? 20
    static let TOTAL_HEIGHT_HEADER = HEADER_HEIGHT + TOP_SAFE_AREA_HEIGHT
}
