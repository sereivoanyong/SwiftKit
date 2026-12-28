//
//  AdditiveArithmetic.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 12/16/22.
//

extension Optional where Wrapped: AdditiveArithmetic {

  @inlinable
  public var isNilOrZero: Bool {
    switch self {
    case .none:
      return true
    case .some(let number):
      return number == .zero
    }
  }

  @inlinable
  public var nonZero: Wrapped? {
    switch self {
    case .none:
      return nil
    case .some(let number):
      return number == .zero ? nil : number
    }
  }
}

extension AdditiveArithmetic {

  @inlinable
  public var nonZero: Self? {
    return self == .zero ? nil : self
  }
}
