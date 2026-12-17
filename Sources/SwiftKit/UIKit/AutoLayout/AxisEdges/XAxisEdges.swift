//
//  XAxisEdges.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 6/4/21.
//

public protocol XAxisEdgesProtocol<XAxisItem> {

  associatedtype XAxisItem

  var left: XAxisItem { get set }
  var right: XAxisItem { get set }
}

extension XAxisEdgesProtocol {

  @inlinable
  public func withHorizontal(_ edges: some XAxisEdgesProtocol<XAxisItem>) -> Self {
    return withHorizontal(left: edges.left, right: edges.right)
  }

  @inlinable
  public func withHorizontal(left: XAxisItem, right: XAxisItem) -> Self {
    var copy = self
    copy.left = left
    copy.right = right
    return copy
  }
}

extension XAxisEdgesProtocol where XAxisItem: AdditiveArithmetic {

  @inlinable
  public var horizontal: XAxisItem {
    return left + right
  }

  @inlinable
  public var withoutHorizontal: Self {
    return withHorizontal(left: .zero, right: .zero)
  }
}

extension XAxisEdgesProtocol where XAxisItem: Equatable {

  @inlinable
  public static func == (lhs: Self, rhs: Self) -> Bool {
    return lhs.left == rhs.left && lhs.right == rhs.right
  }
}

extension XAxisEdgesProtocol where XAxisItem: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    hasher.combine(left)
    hasher.combine(right)
  }
}

@frozen
public struct XAxisEdges<XAxisItem>: XAxisEdgesProtocol {

  public var left: XAxisItem
  public var right: XAxisItem

  @inlinable
  public init(left: XAxisItem, right: XAxisItem) {
    self.left = left
    self.right = right
  }

  @inlinable
  public init(_ item: XAxisItem) {
    self.init(left: item, right: item)
  }

  @inlinable
  public init(_ items: some XAxisEdgesProtocol<XAxisItem>) {
    self.init(left: items.left, right: items.right)
  }
}

extension XAxisEdges: RandomAccessCollection, MutableCollection {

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
      case 0: yield left
      case 1: yield right
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &left
      case 1: yield &right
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

extension XAxisEdges: Sendable where XAxisItem: Sendable { }

extension XAxisEdges: Equatable where XAxisItem: Equatable { }

extension XAxisEdges: Hashable where XAxisItem: Hashable { }

extension XAxisEdges: Decodable where XAxisItem: Decodable { }

extension XAxisEdges: Encodable where XAxisItem: Encodable { }

extension XAxisEdges: AdditiveArithmetic where XAxisItem: AdditiveArithmetic {

  @inlinable
  public static var zero: Self {
    return .init(.zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(left: lhs.left + rhs.left, right: lhs.right + rhs.right)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(left: lhs.left - rhs.left, right: lhs.right - rhs.right)
  }
}

extension XAxisEdges where XAxisItem: Numeric {

  @inlinable
  public static func * (lhs: Self, rhs: XAxisItem) -> Self {
    return .init(left: lhs.left * rhs, right: lhs.right * rhs)
  }
}
