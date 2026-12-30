//
//  NetworkService.swift
//  CodingAssignmentDemo
//
//  Created by Hardik Patel on 30/12/26.
//

import Foundation

class NetworkService: HTTPClientProtocol {
    private let baseURL = URL(string: "https://jsonplaceholder.typicode.com")!
    private let USE_MOCK_DATA = true
    private let decoder = JSONDecoder()
    
    func fetchArray<T: Decodable>(_ endpoint: String, as type: T.Type) async throws -> [T] {
        try await Task.sleep(nanoseconds: 500_000_000)
        
        if USE_MOCK_DATA {
            return try loadArrayFromJSON(filename: endpoint, as: type)
        }
        
        return try await fetchArrayFromAPI(endpoint, as: type)
    }
    
    func loadArrayFromJSON<T: Decodable>(filename: String, as type: T.Type) throws -> [T] {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("\(filename).json file not found")
            throw UserError.networkError
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoded = try decoder.decode([T].self, from: data)
            print("Successfully loaded \(decoded.count) items of \(T.self) from \(filename).json")
            return decoded
        } catch {
            print("Failed to load [\(T.self)] from \(filename).json: \(error)")
            throw UserError.decodingError
        }
    }
    
    private func fetchArrayFromAPI<T: Decodable>(_ endpoint: String, as type: T.Type) async throws -> [T] {
        print("Fetching [\(T.self)] from API: \(endpoint)")
        let url = baseURL.appendingPathComponent(endpoint)
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            print("API returned error response")
            throw UserError.networkError
        }
        
        do {
            let decoded = try decoder.decode([T].self, from: data)
            print("Successfully fetched \(decoded.count) items of \(T.self) from API")
            return decoded
        } catch {
            print("Failed to decode [\(T.self)]")
            throw UserError.decodingError
        }
    }
}
