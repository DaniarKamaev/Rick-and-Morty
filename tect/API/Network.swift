//
//  Network.swift
//  tect
//
//  Created by а on 23.12.2025.
//

import Foundation
public final class Network
{
    private let url = "https://rickandmortyapi.com/api/character"
    
    public func getData(_ complition: @escaping(Result<Data, Error>) -> Void ) {
        guard let URL = URL(string: url) else
        {
            complition(.failure(NSError(domain: "Invalid URL", code: 400, userInfo: nil)))
            return
        }
        
        
        let request = URLRequest(url: URL)
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            if let error = error {
                complition(.failure(error))
                return
            }
            if let data = data {
                complition(.success(data))
            }
        }
        task.resume()
    }}
