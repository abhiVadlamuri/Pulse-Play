//
//  NetworkEndPoint.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation

enum NetworkEndPoints: EndPointProtocol {
    
    case search(term: String, limit: Int, offset: Int)
    
    var path: String {
        switch self {
        case .search:
            return "/search"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .search:
            return .get
        }
    }
    
    var headers: [String : String] {
        ["Content-Type": "application/json"]
    }
    
    var body: Data? {
        switch self {
        case .search:
            return nil
        }
    }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .search(let term, let limit, let offset):
            return [
                URLQueryItem(name: "term", value: term),
                URLQueryItem(name: "entity", value: "song"),
                URLQueryItem(name: "limit", value: "\(limit)"),
                URLQueryItem(name: "offset", value: "\(offset)")
            ]
        }
    }
}

