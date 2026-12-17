//
//  SizeConstraints.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 22/12/26.
//

#if canImport(UIKit)

import UIKit

public typealias SizeConstraints = Dimensions<NSLayoutConstraint>

extension Dimensions where T == NSLayoutDimension {

  /// ```
  /// view.sizeAnchors.constraint(equalToConstants: size)
  /// ```
  @inlinable
  @MainActor public func constraint(equalToConstants constants: CGSize) -> SizeConstraints {
    return .init(
      width: width.constraint(equalToConstant: constants.width),
      height: height.constraint(equalToConstant: constants.height)
    )
  }
}

#endif
