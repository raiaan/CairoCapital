//
//  ItemEntity.swift
//  FoursquareTask
//
//  Created by raiaan on 19/08/2025.
//
import Foundation

// MARK: - Welcome
struct VenueResponse: Codable {
    let meta: Meta?
    let response: Response?
}

// MARK: - Meta
struct Meta: Codable {
    let code: Int?
    let requestID: String?

    enum CodingKeys: String, CodingKey {
        case code
        case requestID = "requestId"
    }
}

// MARK: - Response
struct Response: Codable {
    let venues: [Venue]?
    let confident: Bool?
}

// MARK: - Venue
struct Venue: Codable,Identifiable {
    let id, name: String?
    let location: Location?
    let categories: [Category]?
    let createdAt: Int?
    let venuePage: VenuePage?
}

// MARK: - Category
struct Category: Codable,Identifiable {
    let id, name, pluralName, shortName: String?
    let icon: Icon?
    let categoryCode: Int?
    let mapIcon, mapTextColor: String?
    let primary: Bool?
}

// MARK: - Icon
struct Icon: Codable {
    let iconPrefix: String?
    let suffix: Suffix?

    enum CodingKeys: String, CodingKey {
        case iconPrefix = "prefix"
        case suffix
    }
}

enum Suffix: String, Codable {
    case png = ".png"
}

// MARK: - Location
struct Location: Codable {
    let address: String?
    let lat, lng: Double?
    let labeledLatLngs: [LabeledLatLng]?
    let distance: Int?
    let postalCode: String?
    let cc: String?
    let city: String?
    let state: String?
    let country: String?
    let formattedAddress: [String]?
    let crossStreet, neighborhood: String?
}

// MARK: - LabeledLatLng
struct LabeledLatLng: Codable {
    let label: String?
    let lat, lng: Double?
}

// MARK: - VenuePage
struct VenuePage: Codable {
    let id: String?
}
