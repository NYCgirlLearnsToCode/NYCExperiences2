//
//  ProductService.swift
//  NYCExperiences2
//
//  Created by Lisa J on 11/10/26.
//

import Foundation

enum ProductServiceError: Error {
    case invalidURL
    case invalidResponse
    case httpStatusCode(Int)
}

class ProductService {

    func getProducts() async throws -> [Product] {
        guard let url = URL(string: "https://dummyjson.com/products?limit=10") else {
            throw ProductServiceError.invalidURL
        }
        let urlRequest = URLRequest(url: url)
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ProductServiceError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw ProductServiceError.httpStatusCode(httpResponse.statusCode)
        }

        let productsWrapper = try JSONDecoder().decode(ProductsWrapper.self, from: data)
        return productsWrapper.products
    }
}
