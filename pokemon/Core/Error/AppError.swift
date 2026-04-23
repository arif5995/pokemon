//
//  AppError.swift
//  pokemon
//
//  Created by Muhammad Arif on 23/04/26.
//

import Foundation

enum AppError: Error, Identifiable, Equatable {
    case noInternet
    case apiError(message: String)
    case timeout
    case unknown
    
    var id: String { UUID().uuidString }
    
    // Pesan yang akan ditampilkan ke user
    var localizedDescription: String {
        switch self {
        case .noInternet:
            return "Koneksi internet terputus. Silakan periksa jaringan Anda."
        case .apiError(let message):
            return message
        case .timeout:
            return "Permintaan memakan waktu terlalu lama. Coba lagi nanti."
        case .unknown:
            return "Terjadi kesalahan yang tidak diketahui."
        }
    }
}

struct ErrorWrapper: Identifiable {
    let id = UUID()
    let message: String
}
