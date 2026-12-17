//
//  Dimensions.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 22/12/26.
//

@frozen
public struct Dimensions<T> {

  public var width: T
  public var height: T

  @inlinable
  public init(width: T, height: T) {
    self.width = width
    self.height = height
  }
}

extension Dimensions: RandomAccessCollection, MutableCollection {

  public typealias Element = T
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
      case 0: yield width
      case 1: yield height
      default: preconditionFailure("Index out of bounds.")
      }
    }
    @inline(__always)
    _modify {
      switch index {
      case 0: yield &width
      case 1: yield &height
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

extension Dimensions: Sendable where T: Sendable { }

extension Dimensions: Equatable where T: Equatable { }

extension Dimensions: Hashable where T: Hashable { }

extension Dimensions: Decodable where T: Decodable { }

extension Dimensions: Encodable where T: Encodable { }

extension Dimensions: AdditiveArithmetic where T: AdditiveArithmetic {

  @inlinable
  public static var zero: Self {
    return .init(width: .zero, height: .zero)
  }

  @inlinable
  public static func + (lhs: Self, rhs: Self) -> Self {
    return .init(width: lhs.width + rhs.width, height: lhs.height + rhs.height)
  }

  @inlinable
  public static func - (lhs: Self, rhs: Self) -> Self {
    return .init(width: lhs.width - rhs.width, height: lhs.height - rhs.height)
  }
}
