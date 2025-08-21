//
//  VenusRow.swift
//  FoursquareTask
//
//  Created by raiaan on 19/08/2025.
//

import SwiftUI

struct VenusRow: View {
    var venue:Venue
    var body: some View {
        VStack(alignment: .leading){
            Text(venue.name ?? "")
                .multilineTextAlignment(.leading)
                .font(.title)
                .foregroundColor(.accent)
            HStack {
                Image(systemName: "map.circle")
                    .renderingMode(.template)
                    .resizable()
                    .frame(width: 24,height: 24)

                Text(venue.location?.formattedAddress?.reduce("", { partialResult, value in
                    partialResult + " " + value
                }) ?? "")
                .multilineTextAlignment(.leading)
                .font(.callout)
            }
            VStack(alignment: .trailing){
                if let category = venue.categories?.first{
                    CategoryItem(category: category)
                }
            }
            
            
        }
        .frame(maxWidth: .infinity,alignment: .leading)
        .padding()
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.accent, lineWidth: 1)
        )
    }
    init(venue: Venue) {
        self.venue = venue
    }
}

#Preview {
    VenusRow(venue: Venue(
        id: "4f066ff2ca4854225c2e09a7",
        name: "Rajpath Club",
        location: Location(
            address: "Rajpath Club Ltd.",
            lat: 23.034609252450483,
            lng: 72.5083419822109,
            labeledLatLngs: nil,
            distance: 59,
            postalCode: "380055", cc: "ccIN", city: nil, state: nil, country: nil,
            formattedAddress: [
                "Near Iscon Mega Mall, Sarkhej "],
            crossStreet: nil, neighborhood: nil), categories:
            [Category(
                id: "4d4b7104d754a06370d81259",
                name: "Arts and Entertainment",
                pluralName: "Arts and Entertainment",
                shortName: "Arts & Entertainment",
                icon: Icon(iconPrefix: "https://ss3.4sqi.net/img/categories_v2/travel/hotel_", suffix: .png),
                categoryCode: 10000,
                mapIcon: "fsq-arts-entertainment",
                mapTextColor: "#9f9dff",
                primary: true)],
        createdAt: 1279092667,
        venuePage: nil))
}
