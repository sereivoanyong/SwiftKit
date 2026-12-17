//
//  DirectionalEdges.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 5/29/21.
//

public protocol DirectionalEdgesProtocol<AxisItem>: DirectionalXAxisEdgesProtocol, YAxisEdgesProtocol where AxisItem == XAxisItem, AxisItem == YAxisItem {

  associatedtype AxisItem

  init(top: AxisItem, leading: AxisItem, bottom: AxisItem, trailing: AxisItem)
}

extension DirectionalEdgesProtocol {

  @inlinable
  public init(_ item: AxisItem) {
    self.init(top: item, leading: item, bottom: item, trailing: item)
  }

  @inlinable
  public init(_ items: some DirectionalEdgesProtocol<AxisItem>) {
    self.init(top: items.top, leading: items.leading, bottom: items.bottom, trailing: items.trailing)
  }

  @inlinable
  public func map<T, E: Error>(_ transform: (AxisItem) throws(E) -> T) throws(E) -> DirectionalEdges<T> {
    return .init(top: try transform(top), leading: try transform(leading), bottom: try transform(bottom), trailing: try transform(trailing))
  }

  @inlinable
  public mutating func set<T>(_ edges: some DirectionalEdgesProtocol<T>, at keyPath: WritableKeyPath<AxisItem, T>) {
    top[keyPath: keyPath] = edges.top
    leading[keyPath: keyPath] = edges.leading
    bottom[keyPath: keyPath] = edges.bottom
    trailing[keyPath: keyPath] = edges.trailing
  }

  @inlinable
  public mutating func update<T>(with edges: some DirectionalEdgesProtocol<T>, by set: (inout AxisItem, T) -> Void) {
    set(&top, edges.top)
    set(&leading, edges.leading)
    set(&bottom, edges.bottom)
    set(&trailing, edges.trailing)
  }
}

extension DirectionalEdgesProtocol where AxisItem: AdditiveArithmetic {

  @inlinable
  public init(top: AxisItem, bottom: AxisItem) {
    self.init(top: top, leading: .zero, bottom: bottom, trailing: .zero)
  }

  @inlinable
  public init(leading: AxisItem, trailing: AxisItem) {
    self.init(top: .zero, leading: leading, bottom: .zero, trailing: trailing)
  }

  @inlinable
  public static var zero: Self {
    return .init(.zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top + rhs.top, leading: lhs.leading + rhs.leading, bottom: lhs.bottom + rhs.bottom, trailing: lhs.trailing + rhs.trailing)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(top: lhs.top - rhs.top, leading: lhs.leading - rhs.leading, bottom: lhs.bottom - rhs.bottom, trailing: lhs.trailing - rhs.trailing)
  }
}

extension DirectionalEdgesProtocol where AxisItem: Numeric {

  @inlinable
  public static func * (lhs: Self, rhs: AxisItem) -> Self {
    return .init(top: lhs.top * rhs, leading: lhs.leading * rhs, bottom: lhs.bottom * rhs, trailing: lhs.trailing * rhs)
  }
}

extension DirectionalEdgesProtocol where AxisItem: Equatable {

  @inlinable
  public static func == (lhs: Self, rhs: Self) -> Bool {
    return lhs.top == rhs.top && lhs.leading == rhs.leading && lhs.bottom == rhs.bottom && lhs.trailing == rhs.trailing
  }
}

extension DirectionalEdgesProtocol where AxisItem: Hashable {

  @inlinable
  public func hash(into hasher: inout Hasher) {
    hasher.combine(top)
    hasher.combine(leading)
    hasher.combine(bottom)
    hasher.combine(trailing)
  }
}

@frozen
public struct DirectionalEdges<AxisItem>: DirectionalEdgesProtocol {

  public var top: AxisItem
  public var leading: AxisItem
  public var bottom: AxisItem
  public var trailing: AxisItem

  @inlinable
  public init(top: AxisItem, leading: AxisItem, bottom: AxisItem, trailing: AxisItem) {
    self.top = top
    self.leading = leading
    self.bottom = bottom
    self.trailing = trailing
  }
}

extension DirectionalEdges: RandomAccessCollection, MutableCollection {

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
      case 1: yield leading
      case 2: yield bottom
      case 3: yield trailing
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &top
      case 1: yield &leading
      case 2: yield &bottom
      case 3: yield &trailing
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

extension DirectionalEdges: Sendable where AxisItem: Sendable { }

extension DirectionalEdges: Equatable where AxisItem: Equatable { }

extension DirectionalEdges: Hashable where AxisItem: Hashable { }

extension DirectionalEdges: Decodable where AxisItem: Decodable { }

extension DirectionalEdges: Encodable where AxisItem: Encodable { }

extension DirectionalEdges: AdditiveArithmetic where AxisItem: AdditiveArithmetic { }

public struct DirectionalAxisEdges<XAxisItem, YAxisItem>: DirectionalXAxisEdgesProtocol, YAxisEdgesProtocol {

  public var top: YAxisItem
  public var leading: XAxisItem
  public var bottom: YAxisItem
  public var trailing: XAxisItem

  @inlinable
  public init(top: YAxisItem, leading: XAxisItem, bottom: YAxisItem, trailing: XAxisItem) {
    self.top = top
    self.leading = leading
    self.bottom = bottom
    self.trailing = trailing
  }

  @inlinable
  public init(xAxis: some DirectionalXAxisEdgesProtocol<XAxisItem>, yAxis: some YAxisEdgesProtocol<YAxisItem>) {
    self.init(top: yAxis.top, leading: xAxis.leading, bottom: yAxis.bottom, trailing: xAxis.trailing)
  }
}

extension DirectionalAxisEdges: Sendable where XAxisItem: Sendable, YAxisItem: Sendable { }

extension DirectionalAxisEdges: Equatable where XAxisItem: Equatable, YAxisItem: Equatable { }

extension DirectionalAxisEdges: Hashable where XAxisItem: Hashable, YAxisItem: Hashable { }

extension DirectionalAxisEdges: Decodable where XAxisItem: Decodable, YAxisItem: Decodable { }

extension DirectionalAxisEdges: Encodable where XAxisItem: Encodable, YAxisItem: Encodable { }
