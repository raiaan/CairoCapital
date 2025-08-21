//
//  HomeView.swift
//  FoursquareTask
//
//  Created by raiaan on 19/08/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel:VenusViewModel = VenusViewModel()
    @StateObject private var locationManager = LocationManager()
    var body: some View {
        NavigationView {
            Group{
                if viewModel.isLoading{
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle(tint: .accent))
                }
                else if let error = viewModel.error {
                    Text(error.localizedDescription)
                } else {
                    List(viewModel.venuesList) { item in
                       VenusRow(venue: item)
                            .listRowSeparator(.hidden)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Home")
        }
        .task {
            locationManager.checkLocationAuthorization()
            guard let lastKnownLocation = locationManager.lastKnownLocation else{
                print("no location")
                return
            }
            await viewModel.fetchVenuesList(lat: lastKnownLocation.latitude, long: lastKnownLocation.longitude)
        }
    }
    init() {
        locationManager.checkLocationAuthorization()
    }
}

#Preview {
    HomeView()
}
