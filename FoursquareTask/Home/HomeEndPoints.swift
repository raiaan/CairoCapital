//
//  HomeEndPoints.swift
//  FoursquareTask
//
//  Created by raiaan on 20/08/2025.
//

struct HomeEndPoints:Endpoint{
    let lat:Double
    let long:Double
    var path: String{
        "/v2/venues/search"
    }
    
    var method: HTTPMethod{
        .get
    }
    
    var headers: [String : String]?{
        ["Content-Type": "application/json"]
    }
    
    var parameters: [String : Any]?{
        [
            "ll": "\(lat),\(long)",
            "client_id": "4EQRZPSGKBZGFSERGJY055FRW2OSPJRZYR4C3J0JN2CQQFIV",
            "client_secret":"AJR4B5LLRONWAJWJJOACHAFLCWS2YJAZMGQNFFZQP0IB3THR",
            "v":20180910
        ]
    }
}
