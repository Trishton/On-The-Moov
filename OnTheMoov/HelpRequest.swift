//
//  HelpRequest.swift
//  OnTheMoov
//
//  Created by David Tang on 11/3/22.
//

class HelpRequest: Codable {
    var requestType: String
    var dropoffTime: String
    var dropoffLoc: String
    var meetupLoc: String
    var status: String
    
    init(reqType: String, doTime: String, doLoc: String, muLoc: String) {
        self.requestType = reqType
        self.dropoffTime = doTime
        self.dropoffLoc = doLoc
        self.meetupLoc = muLoc
        self.status = "Pending"
    }
}
