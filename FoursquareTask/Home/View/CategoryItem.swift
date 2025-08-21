//
//  CategoryItem.swift
//  FoursquareTask
//
//  Created by raiaan on 21/08/2025.
//

import SwiftUI

struct CategoryItem: View {
    let category:Category
    var body: some View {
        HStack(){
            AsyncImage(url:
                        URL(string: "\(category.icon?.iconPrefix ?? "").\(category.icon?.suffix?.rawValue ?? "")") ){image in
                image.resizable()
            } placeholder:{
                Color.accent
            }
            .frame(width: 24, height: 24)
            .clipShape(.rect(cornerRadius: 6))
            Text(category.name ?? "")
                .font(.caption)
        }
    }
}

#Preview {
    CategoryItem(category:
                    Category(
                        id: "4d4b7104d754a06370d81259",
                        name: "Arts and Entertainment",
                        pluralName: "Arts and Entertainment",
                        shortName: "Arts & Entertainment",
                        icon: Icon(
                            iconPrefix: "https://ss3.4sqi.net/img/categories_v2/arts_entertainment/default_",
                            suffix: .png),
                        categoryCode: 10000,
                        mapIcon: "fsq-arts-entertainment",
                        mapTextColor: "#9f9dff",
                        primary: true))
}
