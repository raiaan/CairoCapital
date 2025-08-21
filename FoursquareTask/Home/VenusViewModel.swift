//
//  VenusViewModel.swift
//  FoursquareTask
//
//  Created by raiaan on 20/08/2025.
//

import Foundation
import SwiftUICore
@MainActor
final class VenusViewModel: ObservableObject,Sendable{
    @Published var isLoading: Bool = false
    @Published var venuesList: [Venue] = []
    @Published var error: NetworkError?
    private let networkManager: NetworkManaging
    
    init(networkManager: NetworkManaging = NetworkManager.shared ) {
        self.networkManager = networkManager
    }
    
    func fetchVenuesList(lat:Double,long:Double) async {
        isLoading = true
        error = nil
        do {
            let response: VenueResponse = try await networkManager.fetch(from: HomeEndPoints(lat:lat, long: long))
            DispatchQueue.main.async {[weak self] in
                self?.venuesList = response.response?.venues ?? []
            }
            print(venuesList.count)
        } catch let error as NetworkError {
            DispatchQueue.main.async {[weak self] in
                self?.error = error
            }
        } catch {
            self.error = .unknownError(0)
        }
        isLoading = false
    }
    
}
