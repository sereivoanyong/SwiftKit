//
//  UIAction.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 2/19/22.
//

#if canImport(UIKit)

import UIKit

@available(iOS 13.0, *)
extension UIAction.Identifier {

  public static let primary: Self = Self(rawValue: "primary")
}

@available(iOS 13.0, *)
extension UIAction: @retroactive @MainActor Identifiable {

  @inlinable
  public var id: Identifier {
    return identifier
  }
}

extension UIAction.Identifier: @retroactive ExpressibleByUnicodeScalarLiteral {

  public typealias UnicodeScalarLiteralType = String
}

extension UIAction.Identifier: @retroactive ExpressibleByExtendedGraphemeClusterLiteral {

  public typealias ExtendedGraphemeClusterLiteralType = String
}

extension UIAction.Identifier: @retroactive ExpressibleByStringLiteral {

  public typealias StringLiteralType = String

  @inlinable
  public init(stringLiteral value: StringLiteralType) {
    self.init(rawValue: value)
  }
}

@available(iOS 13.0, *)
extension UIAction {

  public var handler: UIActionHandler {
    typealias Block = @convention(block) (UIAction) -> Void
    let handler = value(forKey: "handler") as AnyObject
    return unsafeBitCast(handler, to: Block.self)
  }

  public struct Configuration: Hashable, Sendable {

    public var title: String
    public var subtitle: String?
    public var image: UIImage?

    @inlinable
    public init(title: String, subtitle: String? = nil, image: UIImage? = nil) {
      self.title = title
      self.subtitle = subtitle
      self.image = image
    }
  }

  @available(iOS 15.0, *)
  @inlinable
  public convenience init(configuration: Configuration, identifier: Identifier? = nil, discoverabilityTitle: String? = nil, attributes: Attributes = [], state: State = .off, handler: @escaping UIActionHandler) {
    self.init(title: configuration.title, subtitle: configuration.subtitle, image: configuration.image, identifier: identifier, discoverabilityTitle: discoverabilityTitle, attributes: attributes, state: state, handler: handler)
  }
}

#endif
