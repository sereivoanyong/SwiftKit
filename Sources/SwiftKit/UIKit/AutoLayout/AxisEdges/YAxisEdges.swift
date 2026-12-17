//
//  YAxisEdges.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 6/4/21.
//

public protocol YAxisEdgesProtocol<YAxisItem> {

  associatedtype YAxisItem
  
  var top: YAxisItem { get set }
  var bottom: YAxisItem { get set }
}

extension YAxisEdgesProtocol {

  @inlinable
  public func withVertical(_ edges: some YAxisEdgesProtocol<YAxisItem>) -> Self {
    return withVertical(top: edges.top, bottom: edges.bottom)
  }

  @inlinable
  public func withVertical(top: YAxisItem, bottom: YAxisItem) -> Self {
    var copy = self
    copy.top = top
    copy.bottom = bottom
    return copy
  }
}

extension YAxisEdgesProtocol where YAxisItem: AdditiveArithmetic {

  @inlinable
  public var vertical: YAxisItem {
    return top + bottom
  }

  @inlinable
  public var withoutVertical: Self {
    return withVertical(top: .zero, bottom: .zero)
  }
}

extension YAxisEdgesProtocol where YAxisItem: Equatable {

  @inlinable
  public static func == (lhs: Self, rhs: Self) -> Bool {
    return lhs.top == rhs.top && lhs.bottom == rhs.bottom
  }
}

extension YAxisEdgesProtocol where YAxisItem: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    hasher.combine(top)
    hasher.combine(bottom)
  }
}

@frozen
public struct YAxisEdges<YAxisItem>: YAxisEdgesProtocol {

  public var top: YAxisItem
  public var bottom: YAxisItem

  @inlinable
  public init(top: YAxisItem, bottom: YAxisItem) {
    self.top = top
    self.bottom = bottom
  }

  @inlinable
  public init(_ item: YAxisItem) {
    self.init(top: item, bottom: item)
  }

  @inlinable
  public init(_ items: some YAxisEdgesProtocol<YAxisItem>) {
    self.init(top: items.top, bottom: items.bottom)
  }
}

extension YAxisEdges: RandomAccessCollection, MutableCollection {

  public typealias Element = YAxisItem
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
      case 0: yield top
      case 1: yield bottom
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &top
      case 1: yield &bottom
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

extension YAxisEdges: Sendable where YAxisItem: Sendable { }

extension YAxisEdges: Equatable where YAxisItem: Equatable { }

extension YAxisEdges: Hashable where YAxisItem: Hashable { }

extension YAxisEdges: Decodable where YAxisItem: Decodable { }

extension YAxisEdges: Encodable where YAxisItem: Encodable { }

extension YAxisEdges: AdditiveArithmetic where YAxisItem: AdditiveArithmetic {

  @inlinable
  public static var zero: Self {
    return .init(.zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top + rhs.top, bottom: lhs.bottom + rhs.bottom)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top - rhs.top, bottom: lhs.bottom - rhs.bottom)
  }
}

extension YAxisEdges where YAxisItem: Numeric {

  @inlinable
  public static func * (lhs: Self, rhs: YAxisItem) -> Self {
    return .init(top: lhs.top * rhs, bottom: lhs.bottom * rhs)
  }
}
