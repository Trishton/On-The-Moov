//
//  Project: OnTheMoov
//  Names: David Tang, Alisha Rawal, Trishton Chang, Josh Cho
//  EID: dwt572, ar85943, tbc657, jkc2796
//  Course: CS371L
//
//  RegistrationViewController.swift
//  OnTheMoov
//
//  Created by David Tang on 10/13/22.
//

import UIKit

class RegistrationViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let userDefaults = UserDefaults.standard
                if userDefaults.string(forKey: COLOR_BLIND) == ON {
                    overrideUserInterfaceStyle = .dark
                    self.view.backgroundColor = .darkGray
                } else {
                    overrideUserInterfaceStyle = .light
                    self.view.backgroundColor = UIColor(red: CGFloat(255.0/255.0), green: CGFloat(243.0/255.0), blue: CGFloat(226.0/255.0), alpha: 1)
                }

    }

    // Activates Segue while passing Bool indicating this is a Disabled Student
    @IBAction func disabledStudentButtonPressed(_ sender: Any) {
        self.performSegue(withIdentifier: "CreateProfileSegue", sender: true)
    }
    
    // Activates Segue while passing Bool indicating this is a Student Helper
    @IBAction func helperStudentButtonPressed(_ sender: Any) {
        self.performSegue(withIdentifier: "CreateProfileSegue", sender: false)
    }
    
    // Parses Bool and passes ProfileCreationVC to alter labels
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if(segue.identifier == "CreateProfileSegue") {
            let nextVC = segue.destination as! ProfileCreationViewController
            let isDisabled = sender as! Bool
            nextVC.isDisabledStudent = isDisabled
        }
    }
}
