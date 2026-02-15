//
//  RandomPhotoService.swift
//  project2
//
//  Created by Dinmukhammed Manap on 15.01.2026.
//

import Foundation
import UIKit

protocol RandomPhotoServiceProtocol {
    func fetchPhoto(completion: @escaping ((UIImage?) -> Void))
}

final class RandomPhotoService: RandomPhotoServiceProtocol {
    private let urlString = "https://api.unsplash.com/photos/random?client_id=EYZzBXQ0dNY1fd2jLSXvsA2HRxSx1tojEDXmb44xJjQ"
    
    func fetchPhoto(completion: @escaping ((UIImage?) -> Void)) {
        guard let url = URL(string: urlString) else {
            return
        }
        let jsontask = URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else {
                return
            }
            do {
                let result = try JSONDecoder().decode(APIResponse.self, from: data)
                guard let imageURL = URL(string: result.urls.regular) else {
                    return
                }
                
                let imageTask = URLSession.shared.dataTask(with: imageURL) { imageData, _, error in
                    guard let imageData = imageData, error == nil, let image = UIImage(data: imageData) else {
                        return
                    }
                    
                    completion(image)
                }
                imageTask.resume()
            }
            catch {
                print(error)
            }
        }
        jsontask.resume()
    }
}

