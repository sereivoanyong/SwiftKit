//
//  Edges.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 5/29/21.
//

import Foundation

public protocol EdgesProtocol<AxisItem>: XAxisEdgesProtocol, YAxisEdgesProtocol where AxisItem == XAxisItem, AxisItem == YAxisItem {

  associatedtype AxisItem

  init(top: AxisItem, left: AxisItem, bottom: AxisItem, right: AxisItem)
}

extension EdgesProtocol {

  @inlinable
  public init(_ item: AxisItem) {
    self.init(top: item, left: item, bottom: item, right: item)
  }

  @inlinable
  public init(_ items: some EdgesProtocol<AxisItem>) {
    self.init(top: items.top, left: items.left, bottom: items.bottom, right: items.right)
  }

  @inlinable
  public func map<T, E: Error>(_ transform: (AxisItem) throws(E) -> T) throws(E) -> Edges<T> {
    return .init(top: try transform(top), left: try transform(left), bottom: try transform(bottom), right: try transform(right))
  }

  @inlinable
  public mutating func set<T>(_ edges: some EdgesProtocol<T>, at keyPath: WritableKeyPath<AxisItem, T>) {
    top[keyPath: keyPath] = edges.top
    left[keyPath: keyPath] = edges.left
    bottom[keyPath: keyPath] = edges.bottom
    right[keyPath: keyPath] = edges.right
  }

  @inlinable
  public mutating func update<T>(with edges: some EdgesProtocol<T>, by set: (inout AxisItem, T) -> Void) {
    set(&top, edges.top)
    set(&left, edges.left)
    set(&bottom, edges.bottom)
    set(&right, edges.right)
  }
}

extension EdgesProtocol where AxisItem: AdditiveArithmetic {

  @inlinable
  public init(top: AxisItem, bottom: AxisItem) {
    self.init(top: top, left: .zero, bottom: bottom, right: .zero)
  }

  @inlinable
  public init(left: AxisItem, right: AxisItem) {
    self.init(top: .zero, left: left, bottom: .zero, right: right)
  }

  @inlinable
  public static var zero: Self {
    return .init(.zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top + rhs.top, left: lhs.left + rhs.left, bottom: lhs.bottom + rhs.bottom, right: lhs.right + rhs.right)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top - rhs.top, left: lhs.left - rhs.left, bottom: lhs.bottom - rhs.bottom, right: lhs.right - rhs.right)
  }
}

extension EdgesProtocol where AxisItem: Numeric {

  @inlinable
  public static func * (lhs: Self, rhs: AxisItem) -> Self {
    return .init(top: lhs.top * rhs, left: lhs.left * rhs, bottom: lhs.bottom * rhs, right: lhs.right * rhs)
  }
}

extension EdgesProtocol where AxisItem: Equatable {

  @inlinable
  public static func == (lhs: Self, rhs: Self) -> Bool {
    return lhs.top == rhs.top && lhs.left == rhs.left && lhs.bottom == rhs.bottom && lhs.right == rhs.right
  }
}

extension EdgesProtocol where AxisItem: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    hasher.combine(top)
    hasher.combine(left)
    hasher.combine(bottom)
    hasher.combine(right)
  }
}

@frozen
public struct Edges<AxisItem>: EdgesProtocol {

  public var top: AxisItem
  public var left: AxisItem
  public var bottom: AxisItem
  public var right: AxisItem

  @inlinable
  public init(top: AxisItem, left: AxisItem, bottom: AxisItem, right: AxisItem) {
    self.top = top
    self.left = left
    self.bottom = bottom
    self.right = right
  }
}

extension Edges: RandomAccessCollection, MutableCollection {

  public typealias Element = AxisItem
  public typealias Index = Int
  public typealias Indices = Range<Int>

  @inlinable
  public var startIndex: Int {
    return 0
  }

  @inlinable
  public var endIndex: Int {
    return 4
  }

  @inlinable
  public subscript(index: Int) -> Element {
    @inline(__always)
    _read {
      switch index {
      case 0: yield top
      case 1: yield left
      case 2: yield bottom
      case 3: yield right
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &top
      case 1: yield &left
      case 2: yield &bottom
      case 3: yield &right
      default: preconditionFailure("Index out of bounds.")
      }
    }
  }

  @inlinable
  public var indices: Range<Int> {
    return 0..<4
  }

  @inlinable
  public var isEmpty: Bool {
    return false
  }

  @inlinable
  public var count: Int {
    return 4
  }
}

extension Edges: Sendable where AxisItem: Sendable { }

extension Edges: Equatable where AxisItem: Equatable { }

extension Edges: Hashable where AxisItem: Hashable { }

extension Edges: Decodable where AxisItem: Decodable { }

extension Edges: Encodable where AxisItem: Encodable { }

extension Edges: AdditiveArithmetic where AxisItem: AdditiveArithmetic { }

@frozen
public struct AxisEdges<XAxisItem, YAxisItem>: XAxisEdgesProtocol, YAxisEdgesProtocol {

  public var top: YAxisItem
  public var left: XAxisItem
  public var bottom: YAxisItem
  public var right: XAxisItem

  @inlinable
  public init(top: YAxisItem, left: XAxisItem, bottom: YAxisItem, right: XAxisItem) {
    self.top = top
    self.left = left
    self.bottom = bottom
    self.right = right
  }

  @inlinable
  public init(xAxis: some XAxisEdgesProtocol<XAxisItem>, yAxis: some YAxisEdgesProtocol<YAxisItem>) {
    self.init(top: yAxis.top, left: xAxis.left, bottom: yAxis.bottom, right: xAxis.right)
  }
}

extension AxisEdges: Sendable where XAxisItem: Sendable, YAxisItem: Sendable { }

extension AxisEdges: Equatable where XAxisItem: Equatable, YAxisItem: Equatable { }

extension AxisEdges: Hashable where XAxisItem: Hashable, YAxisItem: Hashable { }

extension AxisEdges: Decodable where XAxisItem: Decodable, YAxisItem: Decodable { }

extension AxisEdges: Encodable where XAxisItem: Encodable, YAxisItem: Encodable { }
