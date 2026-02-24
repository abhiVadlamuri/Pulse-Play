//
//  EndPointProtocol.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation

protocol EndPointProtocol {
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var headers: [String: String] { get }
    var body: Data? { get }
    var queryItems: [URLQueryItem]? { get }
    
}

extension EndPointProtocol {
    var url: URL {
        var components = URLComponents(string: AppConfig.baseURL)!
            components.path = path
            components.queryItems = queryItems
            return components.url!
        }
}

struct AppConfig {
    static let baseURL =  "https://itunes.apple.com"
}

enum HTTPMethod: String {
    case get, post, put, delete
}
