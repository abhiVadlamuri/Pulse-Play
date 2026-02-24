//
//  RetryPolicy.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation


struct RetryPolicy {
    let numberOfRetries: Int
    let retryDelay: UInt64
    
    static let retryPolicy: RetryPolicy = .init(numberOfRetries: 3, retryDelay: UInt64(1.0))
}

