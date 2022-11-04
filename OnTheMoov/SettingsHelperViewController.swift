//
//  SettingsHelperViewController.swift
//  OnTheMoov
//
//  Created by Joshua Cho on 11/3/22.
//

import UIKit
import FirebaseAuth

// settings entity constants
let ALLOW_TEAM_JOIN_REQUESTS = "allowTeamJoinRequests"
let ANYONE_CAN_FIND_TEAM = "anyoneCanFindTeam"
let COLOR_BLIND = "colorBlind"
let FONT_SIZE = "fontSize"
let LOCATION_SHARING = "locationSharing"
let PUSH_NOTIFICATIONS = "pushNotifications"

class Settings {
    var allowTeamJoinRequests:Bool? // helper view only
    var anyoneCanFindTeam:Bool? // disabled view only
    var colorBlind:Bool
    var fontSize:Int32
    var locationSharing:Bool
    var pushNotifications:Bool
    
    init (allowTeamJoinRequests:Bool, anyoneCanFindTeam:Bool, colorBlind:Bool, fontSize:Int32, locationSharing:Bool, pushNotifications:Bool) {
        self.allowTeamJoinRequests = allowTeamJoinRequests
        self.anyoneCanFindTeam = anyoneCanFindTeam
        self.colorBlind = colorBlind
        self.fontSize = fontSize
        self.locationSharing = locationSharing
        self.pushNotifications = pushNotifications
    }
    
    func setField(field:String, value:Any) {
        switch field {
        case ALLOW_TEAM_JOIN_REQUESTS:
            allowTeamJoinRequests = value as? Bool
        case ANYONE_CAN_FIND_TEAM:
            anyoneCanFindTeam = value as? Bool
        case COLOR_BLIND:
            colorBlind = value as! Bool
        case FONT_SIZE:
            fontSize = value as! Int32
        case LOCATION_SHARING:
            locationSharing = value as! Bool
        case PUSH_NOTIFICATIONS:
            pushNotifications = value as! Bool
        default:
            break
        }
    }
}


class SettingsHelperViewController: UIViewController {

    @IBOutlet weak var pushNotificationsSegmentControl: UISegmentedControl!
    @IBOutlet weak var colorBlindSegmentControl: UISegmentedControl!
    @IBOutlet weak var fontSizeSegmentControl: UISegmentedControl!
    @IBOutlet weak var allowTeamJoinRequestsSegmentControl: UISegmentedControl!
    @IBOutlet weak var locationSharingSegmentControl: UISegmentedControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func profileSettingsButtonPressed(_ sender: Any) {
    }
    
    @IBAction func pushNotificationsSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func colorBlindSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func fontSizeSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func allowTeamJoinRequestsSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func locationSharingSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func logoutButtonPressed(_ sender: Any) {
        do {
            try Auth.auth().signOut()
            self.dismiss(animated: true)
        } catch {
            print("Sign out error")
        }
    }
}
