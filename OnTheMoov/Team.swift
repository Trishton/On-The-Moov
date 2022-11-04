//
//  Project: OnTheMoov
//  Names: David Tang, Alisha Rawal, Trishton Chang, Josh Cho
//  EID: dwt572, ar85943, tbc657, jkc2796
//  Course: CS371L
//
//  Team.swift
//  OnTheMoov
//
//  Created by David Tang on 10/18/22.
//

struct Team{
    var teamName: String
    var name: String
    var pronouns: String
    var year: String
    var bio: String
    var uid: String
    var helperList:[HelperStudent]
    
    init(teamName: String, name: String, pronouns: String, year: String, bio: String, uid: String) {
        self.teamName = teamName
        self.name = name
        self.pronouns = pronouns
        self.year = year
        self.bio = bio
        self.uid = uid
        self.helperList = []
    }
}
