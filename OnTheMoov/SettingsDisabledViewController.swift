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

class SettingsDisabledViewController: UIViewController {
    
    @IBOutlet weak var pushNotificationsSegmentControl: UISegmentedControl!
    @IBOutlet weak var colorBlindSegmentControl: UISegmentedControl!
    @IBOutlet weak var fontSizeSegmentControl: UISegmentedControl!
    @IBOutlet weak var anyoneCanFindTeamSegmentControl: UISegmentedControl!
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
