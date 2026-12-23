//
//  CustomerDTO.swift
//  RetailBankingApp
//
//  Created by Museer Ansari on 23/12/26.
//

import Foundation

/// Represents the customer data received from the API.
struct CustomerDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let address: AddressDTO
    let phone: String
    let website: String
}

struct AddressDTO: Decodable {
    let street: String
    let suite: String
    let city: String
    let zipcode: String
}

enum CustomerMapper {
    static func toDomain(_ dto: CustomerDTO) -> Customer {
        return Customer(
            id: dto.id,
            name: dto.name,
            username: dto.username,
            email: dto.email,
            phone: dto.phone,
            website: dto.website,
            
            address: Customer.Address(
                street: dto.address.street,
                suite: dto.address.suite,
                city: dto.address.city,
                zipcode: dto.address.zipcode
            )
        )
    }
}
