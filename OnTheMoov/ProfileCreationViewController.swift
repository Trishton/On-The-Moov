//
//  Project: OnTheMoov
//  Names: David Tang, Alisha Rawal, Trishton Chang, Josh Cho
//  EID: dwt572, ar85943, tbc657, jkc2796
//  Course: CS371L
//
//  ProfileCreationViewController.swift
//  OnTheMoov
//
//  Created by David Tang on 10/13/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseMessaging

class ProfileCreationViewController: UIViewController {

    var isDisabledStudent = false
    var studentYear = "First"
    
    @IBOutlet weak var associationLabel: UILabel!
    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var associationField: UITextField!
    @IBOutlet weak var pronounsField: UITextField!
    @IBOutlet weak var yearCtrl: UISegmentedControl!
    @IBOutlet weak var bioField: UITextField!
    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var errorMessage: UILabel!
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if(isDisabledStudent) {
            associationLabel.text = "Team Name:"
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        Auth.auth().addStateDidChangeListener() {
            auth, user in
            if user != nil {
                self.performSegue(withIdentifier: "RegistrationLoginSegue", sender: nil)
                self.emailField.text = nil
                self.passwordField.text = nil
            }
        }
    }

    // Changes studentYear to reflect selected segment
    @IBAction func onYearSegmentChanged(_ sender: Any) {
        switch yearCtrl.selectedSegmentIndex {
        case 0:
            studentYear = "First"
        case 1:
            studentYear = "Second"
        case 2:
            studentYear = "Third"
        case 3:
            studentYear = "Fourth"
        case 4:
            studentYear = "Other"
        default:
            studentYear = "Invalid"
        }
    }

    // Creates user profile with provided credentials
    @IBAction func createProfilePressed(_ sender: Any) {
        guard let email = emailField.text,
              let password = passwordField.text,
              !email.isEmpty && !password.isEmpty else {
            errorMessage.text = "Please enter your email and password."
            return
        }
        storeUserInformation()
        Auth.auth().createUser(withEmail: emailField.text!, password: passwordField.text!) {
            authResult, error in
            if let error = error as NSError? {
                self.errorMessage.text = "\(error.localizedDescription)"
            } else {
                self.errorMessage.text = ""
                if(self.isDisabledStudent) {
//                    var newTeam = Team(teamName: self.associationField.text!, name: self.nameField.text!, pronouns: self.pronounsField.text!, year: self.studentYear, bio: self.bioField.text!)
                } else {
//                    var newHelper = HelperStudent(name: self.nameField.text!, org: self.associationField.text!, pronouns: self.pronounsField.text!, year: self.studentYear, bio: self.bioField.text!)
                }
            }
            self.storeUserInformation()
        }
    }
    
    func storeUserInformation(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let fcmtoken = Messaging.messaging().fcmToken
        if (isDisabledStudent){
            let userData = [
                "team name": self.associationField.text!,
                "name": self.nameField.text!,
                "pronoun": self.pronounsField.text!,
                "year": self.studentYear,
                "bio": self.bioField.text!,
                "email": self.emailField.text!,
                "uid": uid,
                "team": [],
                "FCMtoken": fcmtoken] as [String : Any]
            
            firestore.collection("disabled").document(uid).setData(userData) { err in
                if let err = err {
                    print(err)
                    self.errorMessage.text = "\(err)"
                    return
                }
                print("success")
            }
        } else {
            let userData = [
                "organization": self.associationField.text!,
                "name": self.nameField.text!,
                "pronoun": self.pronounsField.text!,
                "year": self.studentYear,
                "bio": self.bioField.text!,
                "email": self.emailField.text!,
                "uid": uid,
                "active requests": [],
                "FCMtoken": fcmtoken] as [String : Any]
            
            firestore.collection("helper").document(uid).setData(userData) { err in
                if let err = err {
                    print(err)
                    self.errorMessage.text = "\(err)"
                    return
                }
                print("success")
            }
        }
    }
    
}
