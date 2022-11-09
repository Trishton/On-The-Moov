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

struct Team: Codable{
    var team_name: String
    var name: String
    var pronouns: String
    var year: String
    var bio: String
    var email: String
    var uid: String
    var team: [HelperStudent]
    var fcm_token: String
    var profilePhotoURL: String
        
    init(teamName: String, name: String, pronouns: String, year: String, bio: String, email:String, uid: String, fcmToken: String, profilePhotoURL: String) {
        self.team_name = teamName
        self.name = name
        self.pronouns = pronouns
        self.year = year
        self.bio = bio
        self.email = email
        self.uid = uid
        self.fcm_token = fcmToken
        self.team = []
        self.profilePhotoURL = profilePhotoURL
    }
    
    init(teamName: String, name: String, pronouns: String, year: String, bio: String, email:String, uid: String, fcmToken: String, teamMemberList: [HelperStudent], profilePhotoURL: String) {
        self.team_name = teamName
        self.name = name
        self.pronouns = pronouns
        self.year = year
        self.bio = bio
        self.email = email
        self.uid = uid
        self.fcm_token = fcmToken
        self.team = teamMemberList
        self.profilePhotoURL = profilePhotoURL
    }
}
