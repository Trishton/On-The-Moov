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

    @IBAction func disabledStudentButtonPressed(_ sender: Any) {
        self.performSegue(withIdentifier: "CreateProfileSegue", sender: true)
    }
    
    
    @IBAction func helperStudentButtonPressed(_ sender: Any) {
        self.performSegue(withIdentifier: "CreateProfileSegue", sender: true)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if(segue.identifier == "CreateProfileSegue") {
            let nextVC = segue.destination as! ProfileCreationViewController
            let isDisabled = sender as! Bool
            nextVC.isDisabledStudent = isDisabled
        }
    }
}
