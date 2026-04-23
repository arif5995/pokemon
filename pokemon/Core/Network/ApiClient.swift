//
//  ApiClient.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation
import Alamofire

final class APIClient {
    
    static let shared = APIClient()
    
    private init() {}
    
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) {
        AF.request(endpoint.url)
            .validate()
            .responseDecodable(of: T.self) { [weak self] response in
                guard let self = self else { return }
                
                switch response.result {
                case .success(let data):
                    completion(.success(data))
                    
                case .failure(let error):
                    // Gunakan helper function untuk memproses error
                    let networkError = self.parseNetworkError(error, response: response.response)
                    completion(.failure(networkError))
                }
            }
    }

    // MARK: - Error Helper
    private func parseNetworkError(_ error: AFError, response: HTTPURLResponse?) -> NetworkError {
        // 1. Cek Koneksi Internet
        if let urlError = error.underlyingError as? URLError,
           urlError.code == .notConnectedToInternet {
            return .noInternet
        }
        
        // 2. Cek Status Code Server
        if let statusCode = response?.statusCode {
            if statusCode >= 500 {
                return .serverError("Server sedang bermasalah (\(statusCode))")
            } else if statusCode == 404 {
                return .serverError("Data tidak ditemukan (404)")
            }
        }
        
        // 3. Error lainnya (Decoding, dll)
        return .unknown
    }
}
