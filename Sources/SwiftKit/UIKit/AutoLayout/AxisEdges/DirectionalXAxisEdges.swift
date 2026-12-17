//
//  DirectionalXAxisEdges.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 6/4/21.
//

public protocol DirectionalXAxisEdgesProtocol<XAxisItem> {

  associatedtype XAxisItem

  var leading: XAxisItem { get set }
  var trailing: XAxisItem { get set }
}

extension DirectionalXAxisEdgesProtocol {

  @inlinable
  public func withHorizontal(_ edges: some DirectionalXAxisEdgesProtocol<XAxisItem>) -> Self {
    return withHorizontal(leading: edges.leading, trailing: edges.trailing)
  }

  @inlinable
  public func withHorizontal(leading: XAxisItem, trailing: XAxisItem) -> Self {
    var copy = self
    copy.leading = leading
    copy.trailing = trailing
    return copy
  }
}

extension DirectionalXAxisEdgesProtocol where XAxisItem: AdditiveArithmetic {

  @inlinable
  public var horizontal: XAxisItem {
    return leading + trailing
  }

  @inlinable
  public var withoutHorizontal: Self {
    return withHorizontal(leading: .zero, trailing: .zero)
  }
}

extension DirectionalXAxisEdgesProtocol where XAxisItem: Equatable {

  @inlinable
  public static func == (lhs: Self, rhs: Self) -> Bool {
    return lhs.leading == rhs.leading && lhs.trailing == rhs.trailing
  }
}

extension DirectionalXAxisEdgesProtocol where XAxisItem: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    hasher.combine(leading)
    hasher.combine(trailing)
  }
}

@frozen
public struct DirectionalXAxisEdges<XAxisItem>: DirectionalXAxisEdgesProtocol {

  public var leading: XAxisItem
  public var trailing: XAxisItem

  @inlinable
  public init(leading: XAxisItem, trailing: XAxisItem) {
    self.leading = leading
    self.trailing = trailing
  }

  @inlinable
  public init(_ item: XAxisItem) {
    self.init(leading: item, trailing: item)
  }

  @inlinable
  public init(_ items: some DirectionalXAxisEdgesProtocol<XAxisItem>) {
    self.init(leading: items.leading, trailing: items.trailing)
  }
}

extension DirectionalXAxisEdges: RandomAccessCollection, MutableCollection {

  public typealias Element = XAxisItem
  public typealias Index = Int
  public typealias Indices = Range<Int>

  @inlinable
  public var startIndex: Int {
    return 0
  }

  @inlinable
  public var endIndex: Int {
    return 2
  }

  @inlinable
  public subscript(index: Int) -> Element {
    @inline(__always)
    _read {
      switch index {
      case 0: yield leading
      case 1: yield trailing
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &leading
      case 1: yield &trailing
      default: preconditionFailure("Index out of bounds.")
      }
    }
  }

  @inlinable
  public var indices: Range<Int> {
    return 0..<2
  }

  @inlinable
  public var isEmpty: Bool {
    return false
  }

  @inlinable
  public var count: Int {
    return 2
  }
}

extension DirectionalXAxisEdges: Sendable where XAxisItem: Sendable { }

extension DirectionalXAxisEdges: Equatable where XAxisItem: Equatable { }

extension DirectionalXAxisEdges: Hashable where XAxisItem: Hashable { }

extension DirectionalXAxisEdges: Decodable where XAxisItem: Decodable { }

extension DirectionalXAxisEdges: Encodable where XAxisItem: Encodable { }

extension DirectionalXAxisEdges: AdditiveArithmetic where XAxisItem: AdditiveArithmetic {

  @inlinable
  public static var zero: Self {
    return .init(.zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(leading: lhs.leading + rhs.leading, trailing: lhs.trailing + rhs.trailing)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(leading: lhs.leading - rhs.leading, trailing: lhs.trailing - rhs.trailing)
  }
}

extension DirectionalXAxisEdges where XAxisItem: Numeric {

  @inlinable
  public static func * (lhs: Self, rhs: XAxisItem) -> Self {
    return .init(leading: lhs.leading * rhs, trailing: lhs.trailing * rhs)
  }
}
