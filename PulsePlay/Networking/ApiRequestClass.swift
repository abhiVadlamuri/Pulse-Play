//
//  ApiRequestClass.swift
//  PulsePlay
//
//  Created by Vadlamuri Abhisusant on 24/02/26.
//

import Foundation

 protocol ApiRequestProtocol {
    func sendRequest< T: Decodable>(with endpoint: EndPointProtocol) async throws -> T
}

public class ApiRequestClass: ApiRequestProtocol {
    func sendRequest<T>(with endpoint: any EndPointProtocol) async throws -> T where T : Decodable {
        
        try await sendRequestWithRetries(with: endpoint, retryPolicy: .retryPolicy)
        
        
    }
    
    
    func sendRequestWithRetries<T>(with endpoint: any EndPointProtocol, retryPolicy: RetryPolicy, attempt: Int = 1) async throws -> T where T: Decodable {
        
        do {
            return try await executeRequest(with: endpoint)
        }
        catch let error as NetworkErrors {
            guard error.isRetryable, attempt < retryPolicy.numberOfRetries else {
                throw error
            }
            
            try await Task.sleep(nanoseconds: retryPolicy.retryDelay)
            
            return try await sendRequestWithRetries(with: endpoint, retryPolicy: .retryPolicy, attempt: attempt + 1)
            
            
        }
       
        
    }
    
    func executeRequest<T>(with endpoint: any EndPointProtocol) async throws -> T where T: Decodable {
        
        
        var urlRequest = URLRequest(url: endpoint.url)
        urlRequest.httpMethod = endpoint.httpMethod.rawValue
        urlRequest.httpBody = endpoint.body
        urlRequest.allHTTPHeaderFields = endpoint.headers
        
        let (data, response) = try  await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkErrors.unknownError
        }
        
        guard 200..<300 ~= httpResponse.statusCode else {
            if 500..<600 ~= httpResponse.statusCode {
                throw NetworkErrors.serverError
            }
            throw NetworkErrors.unknownError
        }
        
        return try JSONDecoder().decode(T.self, from: data)
        
    }
    
    
}
