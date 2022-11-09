//
//  CreateRequestDetailedViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

class CreateRequestDetailedViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var requestTypeSeg: UISegmentedControl!
    @IBOutlet weak var dropoffTime: UITextField!
    @IBOutlet weak var dropoffLoc: UITextField!
    @IBOutlet weak var meetupLoc: UITextField!
    @IBOutlet weak var currentLoc: UIImageView!
    
    var requestType = "Escort"
    var teamName = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        dropoffTime.delegate = self
        dropoffLoc.delegate = self
        meetupLoc.delegate = self
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        self.view.endEditing(true)
    }
    
    @IBAction func onReqSegmentChanged(_ sender:Any) {
        switch requestTypeSeg.selectedSegmentIndex {
        case 0: requestType = "Escort"
        case 1: requestType = "Task"
        case 2: requestType = "Meal"
        default:
            requestType = "Invalid"
        }
    }
    

    @IBAction func confirmButton(_ sender: Any) {
        guard let dTime = dropoffTime.text,
              let dLoc = dropoffLoc.text,
              let mLoc = meetupLoc.text,
              !dTime.isEmpty && !dLoc.isEmpty &&
              !mLoc.isEmpty else {
//            errorMessage.text = "Please fill out all fields above!"
            return
        }

        let newRequest = HelpRequest(reqType: requestType, doTime: dTime, doLoc: dLoc, muLoc: mLoc)
        
        // add request
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(uid)
        
        userRef.getDocument(as: Team.self) { result in
            switch result {
            case .success(let team):
                print("Team: \(team)")
                self.teamName = team.team_name
                for member in team.team {
                    
                    var new_request_list:[HelpRequest] = []
                    let userRef = firestore.collection("helper").document(member.uid)
                    userRef.getDocument(as: HelperStudent.self) { result in
                        switch result {
                        case .success(let helper):
                            for request in helper.active_requests {
                                new_request_list.append(request)
                            }
                            new_request_list.append(newRequest)
                            print(new_request_list)
                            do {
                                let helperData = HelperStudent(name: member.name, org: member.organization, pronouns: member.pronouns, year: member.year, bio: member.bio, email: member.email, uid: member.uid, fcmToken: member.fcm_token, requestList: new_request_list, profilePhotoURL: member.profilePhotoURL, myTeam: member.myTeam ?? "")
                                try firestore.collection("helper").document(member.uid).setData(from:helperData)
                            } catch let error {
                                print("Error writing user data to Firestore: \(error)")
                            }
                        case .failure(let error):
                            print("Error decoding user: \(error)")
                        }
                    }
                }
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
        performSegue(withIdentifier: "CreateRequestSegue", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "CreateRequestSegue" {
            let nextVC = segue.destination as! RequestDisabledViewController
            
            guard let dTime = dropoffTime.text,
                  let dLoc = dropoffLoc.text,
                  let mLoc = meetupLoc.text,
                  !dTime.isEmpty && !dLoc.isEmpty &&
                  !mLoc.isEmpty else {
                return
            }
            nextVC.tName = teamName
            nextVC.meetup = mLoc
            nextVC.dest = dLoc
            nextVC.time = dTime
            nextVC.status = "Pending"
            
        }
    }
}
