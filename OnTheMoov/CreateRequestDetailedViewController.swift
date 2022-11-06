//
//  CreateRequestDetailedViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseFirestore
import FirebaseAuth

class CreateRequestDetailedViewController: UIViewController {

    @IBOutlet weak var requestTypeSeg: UISegmentedControl!
    @IBOutlet weak var dropoffTime: UITextField!
    @IBOutlet weak var dropoffLoc: UITextField!
    @IBOutlet weak var meetupLoc: UITextField!
    @IBOutlet weak var currentLoc: UIImageView!
    
    var requestType = "Escort"
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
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
             for member in team.team {
                 var new_list = []
                 for request in member.active_requests {
                     new_list.append(request)
                 }
                 new_list.append(newRequest)
                 firestore.collection("helper").document(member.uid).updateData(["active_requests" : new_list])
             }
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
    }
}
