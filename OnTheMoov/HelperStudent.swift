//
//  Project: OnTheMoov
//  Names: David Tang, Alisha Rawal, Trishton Chang, Josh Cho
//  EID: dwt572, ar85943, tbc657, jkc2796
//  Course: CS371L
//
//  HelperStudent.swift
//  OnTheMoov
//
//  Created by David Tang on 10/18/22.
//

struct HelperStudent: Codable {
    var name: String
    var myTeam: String?
    var organization: String
    var pronouns: String
    var year: String
    var bio: String
    var email: String
    var uid: String
    var active_requests: [HelpRequest]
    var fcm_token: String
    var profilePhotoURL: String
    
    init(name: String, org: String, pronouns: String, year: String, bio: String, email:String, uid: String, fcmToken: String, profilePhotoURL: String) {
        self.name = name
        self.organization = org
        self.pronouns = pronouns
        self.year = year
        self.bio = bio
        self.email = email
        self.uid = uid
        self.active_requests = []
        self.fcm_token = fcmToken
        self.profilePhotoURL = profilePhotoURL
        self.myTeam = nil
    }
    
    init(name: String, org: String, pronouns: String, year: String, bio: String, email:String, uid: String, fcmToken: String, requestList:[HelpRequest], profilePhotoURL: String, myTeam: String) {
        self.name = name
        self.organization = org
        self.pronouns = pronouns
        self.year = year
        self.bio = bio
        self.email = email
        self.uid = uid
        self.fcm_token = fcmToken
        self.active_requests = requestList
        self.profilePhotoURL = profilePhotoURL
        self.myTeam = myTeam
    }

}
