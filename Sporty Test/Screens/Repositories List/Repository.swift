//
//  Repository.swift
//  Sporty Test
//
//  Created by Andrei Busuioc on 18.01.2026.
//

struct Repository: Hashable {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let starCount: Int

    func updatingStarCount(_ newCount: Int) -> Repository {
        Repository(
            id: id,
            name: name,
            fullName: fullName,
            description: description,
            starCount: newCount
        )
    }
}
