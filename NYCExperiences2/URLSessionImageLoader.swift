//
//  URLSessionImageLoader.swift
//  NYCExperiences2
//
//  Created by Lisa J on 11/4/26.
//

import UIKit


enum URLSessionError: Error {
    case noImage
    case invalidResponse
}

class URLSessionImageLoader: ImageLoader {

    private let imageCache = NSCache<NSString, UIImage>()


    func getImageFrom(url: URL) async throws -> UIImage {
        if let image = imageCache.object(forKey: NSString(string: url.absoluteString)) {
            return image
        }

        let (data, response) = try await URLSession.shared.data(for: URLRequest(url: url))

        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw URLSessionError.invalidResponse
        }

        guard let image = UIImage(data: data) else {
            throw URLSessionError.noImage
        }

        self.imageCache.setObject(image, forKey: NSString(string: url.absoluteString))
        return image
    }
}
