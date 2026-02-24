//
//  NetworkErrors.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation

enum NetworkErrors: Error {
    case unknownError
    case serverError
}

extension NetworkErrors {
    var isRetryable: Bool {
        switch self {
        case .serverError:
            return true
        default:
            return false
        }
    }
}

