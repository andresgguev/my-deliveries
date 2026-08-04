//
//  APIClient.swift
//  GenericProductTracker
//
//  Created by Andres on 21/07/26.
//
import Foundation

class APIClient {
	func fetchAndDecode<T: Decodable>(url: URL, type: T.Type) async throws -> T {
		let (data, urlResponse) = try await URLSession.shared.data(from: url)
		
		guard let response = urlResponse as? HTTPURLResponse, response.statusCode == 200 else {
			throw NetworkError.badURLResponse(underlyingError: NSError(
				domain: "DataFetcher",
				code: (urlResponse as? HTTPURLResponse)?.statusCode ?? -1,
				userInfo: [NSLocalizedDescriptionKey: "Invalid HTTP response"])
			)
		}
		
		let decoder = JSONDecoder()
		decoder.keyDecodingStrategy = .convertFromSnakeCase
		return try decoder.decode(type, from: data)
	}
}
