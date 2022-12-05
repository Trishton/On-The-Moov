//
//  SettingsHelperViewController.swift
//  OnTheMoov
//
//  Created by Joshua Cho on 11/3/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore


// settings constants
let ALLOW_TEAM_JOIN_REQUESTS = "allowTeamJoinRequests"
let ANYONE_CAN_FIND_TEAM = "anyoneCanFindTeam"
let COLOR_BLIND = "colorBlind"
let FONT_SIZE = "fontSize"
let LOCATION_SHARING = "locationSharing"
let PUSH_NOTIFICATIONS = "pushNotifications"
let ON = "On"
let OFF = "Off"
let PX_16 = "16.0"
let PX_20 = "20.0"
let PX_24 = "24.0"


class SettingsHelperViewController: UIViewController, UNUserNotificationCenterDelegate {

    @IBOutlet weak var pushNotificationsSegmentControl: UISegmentedControl!
    @IBOutlet weak var colorBlindSegmentControl: UISegmentedControl!
    @IBOutlet weak var fontSizeSegmentControl: UISegmentedControl!
    @IBOutlet weak var allowTeamJoinRequestsSegmentControl: UISegmentedControl!
    @IBOutlet weak var locationSharingSegmentControl: UISegmentedControl!
    @IBOutlet weak var profilePhoto: UIImageView!
    
    // user defaults reference
    let userDefaults = UserDefaults.standard
    
    // firestore
    let database = Firestore.firestore()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // make profile pics circular
        profilePhoto.layer.masksToBounds = true
        profilePhoto.layer.borderWidth = 2
        profilePhoto.layer.borderColor = UIColor.lightGray.cgColor
        profilePhoto.layer.cornerRadius = (profilePhoto.image?.size.width)! / 2.0
        
        // update storyboard with the right settings
        updatePushNotifications()
        updateColorBlind()
        updateFontSize()
        updateAllowTeamJoinRequests()
        updateLocationSharing()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        let userDefaults = UserDefaults.standard
                if userDefaults.string(forKey: COLOR_BLIND) == ON {
                    overrideUserInterfaceStyle = .dark
                    self.view.backgroundColor = .darkGray
                } else {
                    overrideUserInterfaceStyle = .light
                    self.view.backgroundColor = UIColor(red: CGFloat(255.0/255.0), green: CGFloat(243.0/255.0), blue: CGFloat(226.0/255.0), alpha: 1)
                } 
        updateProfilePhoto()
    }
    
    private func getCurrentUserUID() -> String {
        guard let uid = Auth.auth().currentUser?.uid else {
            print("\n\n\nCOULD NOT RETREIVE USER ID\n\n")
            return "NO_USER_ID"
        }
        return uid
    }
    
    private func updateProfilePhoto() {
        // get the photo url of this user
        let docRef = database.collection("helper").document(getCurrentUserUID())
        let field = "profilePhotoURL"
        
        docRef.getDocument(source: .cache) {
            (document, error) in
            if let document = document {
                // get the photo url from firestore
                let profilePhotoURL = document.get(field) as! String
                print("\n\n\n\nFetched profile photo url for this user: \(profilePhotoURL)\n\n\n\n")
                guard let url = URL(string: profilePhotoURL) else { return }
                
                // download profile photo from firestorage and display to image view
                let task = URLSession.shared.dataTask(with: url) {
                    data, _, err in
                    guard let data = data, err == nil else { return }
                    
                    DispatchQueue.main.async {
                        let image = UIImage(data: data)
                        self.profilePhoto.image = image
                    }
                }
                task.resume()
            } else {
                print("Document does not exist in cache")
            }
        }
    }
    
    // update the push notif segment control
    private func updatePushNotifications() {
        let pushNotifications = userDefaults.string(forKey: PUSH_NOTIFICATIONS)
        if pushNotifications == ON {
            pushNotificationsSegmentControl.selectedSegmentIndex = 0
            
            // enable notifs
            let center  = UNUserNotificationCenter.current()
               center.delegate = self
               center.requestAuthorization(options: [.sound, .alert, .badge]) { (granted, error) in
                    if error == nil{
                       DispatchQueue.main.async(execute: {
                             UIApplication.shared.registerForRemoteNotifications()
                       })
                    }
               }
        } else if pushNotifications == OFF {
            pushNotificationsSegmentControl.selectedSegmentIndex = 1
            
            // disable notifs
            UIApplication.shared.unregisterForRemoteNotifications()
        }
    }
    
    // update the color blind segment control
    private func updateColorBlind() {
        let colorBlind = userDefaults.string(forKey: COLOR_BLIND)
        if colorBlind == OFF {
            colorBlindSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if colorBlind == ON {
            colorBlindSegmentControl.selectedSegmentIndex = 1
        }
    }
    
    // update the font size segment control
    private func updateFontSize() {
        let fontSize = userDefaults.string(forKey: FONT_SIZE)
        if fontSize == PX_16 {
            fontSizeSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if fontSize == PX_20 {
            fontSizeSegmentControl.selectedSegmentIndex = 1
        } else if fontSize == PX_24 {
            fontSizeSegmentControl.selectedSegmentIndex = 2
        }
    }
    
    // update the allow team join requests segment control
    private func updateAllowTeamJoinRequests() {
        let allowTeamJoinRequests = userDefaults.string(forKey: ALLOW_TEAM_JOIN_REQUESTS)
        if allowTeamJoinRequests == ON {
            allowTeamJoinRequestsSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if allowTeamJoinRequests == OFF {
            allowTeamJoinRequestsSegmentControl.selectedSegmentIndex = 1
        }
    }
    
    // update the locating sharing segment control
    private func updateLocationSharing() {
        let locationSharing = userDefaults.string(forKey: LOCATION_SHARING)
        if locationSharing == ON {
            locationSharingSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if locationSharing == OFF {
            locationSharingSegmentControl.selectedSegmentIndex = 1
        }
    }
    
    
    @IBAction func profileSettingsButtonPressed(_ sender: Any) {
    }
    
    @IBAction func pushNotificationsSegmentChanged(_ sender: Any) {
        switch pushNotificationsSegmentControl.selectedSegmentIndex {
        case 0:
            userDefaults.set(ON, forKey: PUSH_NOTIFICATIONS)
        case 1:
            userDefaults.set(OFF, forKey: PUSH_NOTIFICATIONS)
        default:
            userDefaults.set(ON, forKey: PUSH_NOTIFICATIONS)
        }
        // update storyboard with right setting
        updatePushNotifications()
    }
    
    @IBAction func colorBlindSegmentChanged(_ sender: Any) {
        switch colorBlindSegmentControl.selectedSegmentIndex {
        case 0:
            userDefaults.set(OFF, forKey: COLOR_BLIND)
            self.viewWillAppear(true)
        case 1:
            userDefaults.set(ON, forKey: COLOR_BLIND)
            self.viewWillAppear(true)
        default:
            userDefaults.set(OFF, forKey: COLOR_BLIND)
        }
        // update storyboard with right setting
        updateColorBlind()
    }
    
    @IBAction func fontSizeSegmentChanged(_ sender: Any) {
        switch fontSizeSegmentControl.selectedSegmentIndex {
        case 0:
            userDefaults.set(PX_16, forKey: FONT_SIZE)
        case 1:
            userDefaults.set(PX_20, forKey: FONT_SIZE)
        case 2:
            userDefaults.set(PX_24, forKey: FONT_SIZE)
        default:
            userDefaults.set(PX_16, forKey: FONT_SIZE)
        }
        // update storyboard with right setting
        updateFontSize()
    }
    
    @IBAction func allowTeamJoinRequestsSegmentChanged(_ sender: Any) {
        switch allowTeamJoinRequestsSegmentControl.selectedSegmentIndex {
        case 0:
            userDefaults.set(ON, forKey: ALLOW_TEAM_JOIN_REQUESTS)
        case 1:
            userDefaults.set(OFF, forKey: ALLOW_TEAM_JOIN_REQUESTS)
        default:
            userDefaults.set(ON, forKey: ALLOW_TEAM_JOIN_REQUESTS)
        }
        // update storyboard with right setting
        updateAllowTeamJoinRequests()
    }
    
    @IBAction func locationSharingSegmentChanged(_ sender: Any) {
        switch locationSharingSegmentControl.selectedSegmentIndex {
        case 0:
            userDefaults.set(ON, forKey: LOCATION_SHARING)
        case 1:
            userDefaults.set(OFF, forKey: LOCATION_SHARING)
        default:
            userDefaults.set(ON, forKey: LOCATION_SHARING)
        }
        // update storyboard with right setting
        updateLocationSharing()
    }
    
    @IBAction func logoutButtonPressed(_ sender: Any) {
        do {
            try Auth.auth().signOut()
            performSegue(withIdentifier: "HelperLogoutSegue", sender: nil)
        } catch {
            print("Sign out error")
        }
    }
}
