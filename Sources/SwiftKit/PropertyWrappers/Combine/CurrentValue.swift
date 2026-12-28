//
//  CurrentValue.swift
//  SwiftKit
//
//  Created by Sereivoan Yong on 1/18/26.
//

#if canImport(Combine)

import Combine

@available(iOS 13.0, *)
@propertyWrapper
public struct CurrentValue<Value> {

  @inlinable
  public var wrappedValue: Value {
    get { return projectedValue.value }
    nonmutating set { projectedValue.send(newValue) }
  }

  public let projectedValue: CurrentValueSubject<Value, Never>

  public var cancellable: AnyCancellable?

  @inlinable
  public init(wrappedValue: Value) {
    self.projectedValue = CurrentValueSubject(wrappedValue)
  }

  @inlinable
  public init(_ subject: CurrentValueSubject<Value, Never>) {
    self.projectedValue = subject
  }
}

#endif
