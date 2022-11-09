//
//  Project: OnTheMoov
//  Names: David Tang, Alisha Rawal, Trishton Chang, Josh Cho
//  EID: dwt572, ar85943, tbc657, jkc2796
//  Course: CS371L
//
//  SettingsViewController.swift
//  OnTheMoov
//
//  Created by David Tang on 10/18/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore


class SettingsDisabledViewController: UIViewController {
    
    @IBOutlet weak var pushNotificationsSegmentControl: UISegmentedControl!
    @IBOutlet weak var colorBlindSegmentControl: UISegmentedControl!
    @IBOutlet weak var fontSizeSegmentControl: UISegmentedControl!
    @IBOutlet weak var anyoneCanFindTeamSegmentControl: UISegmentedControl!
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
        updateProfilePhoto()
        updatePushNotifications()
        updateColorBlind()
        updateFontSize()
        updateAnyoneCanFindTeam()
        updateLocationSharing()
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
        let docRef = database.collection("disabled").document(getCurrentUserUID())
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
            // do work here for notifs
        } else if pushNotifications == OFF {
            pushNotificationsSegmentControl.selectedSegmentIndex = 1
        }
    }
    
    // update the color blind segment control
    private func updateColorBlind() {
        let colorBlind = userDefaults.string(forKey: COLOR_BLIND)
        if colorBlind == ON {
            colorBlindSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if colorBlind == OFF {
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
    
    // update the anyone can find team segment control
    private func updateAnyoneCanFindTeam() {
        let anyoneCanFindTeam = userDefaults.string(forKey: ANYONE_CAN_FIND_TEAM)
        if anyoneCanFindTeam == ON {
            anyoneCanFindTeamSegmentControl.selectedSegmentIndex = 0
            // do work here for notifs
        } else if anyoneCanFindTeam == OFF {
            anyoneCanFindTeamSegmentControl.selectedSegmentIndex = 1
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
    }
    
    @IBAction func colorBlindSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func fontSizeSegmentChanged(_ sender: Any) {
    }
    
    @IBAction func anyoneCanFindTeamSegmentChanged(_ sender: Any) {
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
