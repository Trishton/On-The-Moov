//
//  SettingsHelperViewController.swift
//  OnTheMoov
//
//  Created by Joshua Cho on 11/3/22.
//

import UIKit
import FirebaseAuth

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
