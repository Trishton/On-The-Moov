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
    let firestore = Firestore.firestore()
    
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
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        dropoffTime.delegate = self
        dropoffLoc.delegate = self
        meetupLoc.delegate = self
        
        let timePicker = UIDatePicker()
        timePicker.datePickerMode = .time
        timePicker.addTarget(self, action: #selector(timeChange(timePicker:)), for: UIControl.Event.valueChanged)
        timePicker.preferredDatePickerStyle = .wheels
        
        dropoffTime.inputView = timePicker
    }
    
    @objc func timeChange(timePicker: UIDatePicker) {
        dropoffTime.text = formatTime(date: timePicker.date)
    }
    
    func formatTime(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.dateStyle = .none
        return formatter.string(from: date)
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
        
        
        
        // add request
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        let batch = firestore.batch()
        
        let userRef = firestore.collection("disabled").document(uid)
        userRef.getDocument(as: Team.self) { result in
            switch result {
            case .success(let team):
                print("Team: \(team)")
                let currentDateTime = Date()
                let newRequest = HelpRequest(reqType: self.requestType, doTime: dTime, reqTime: self.formatTime(date:currentDateTime), doLoc: dLoc, muLoc: mLoc, requester: team.name, requesterUID: team.uid, pronouns: team.pronouns, team: team.team_name)
                var newRequestRef: DocumentReference? = nil
                do {
                    newRequestRef = try self.firestore.collection("requests").addDocument(from: newRequest)
                    let newRequestId = newRequestRef!.documentID
                    for member in team.team {
                        let memberRef = self.firestore.collection("helper").document(member)
                        batch.updateData(["active_request": newRequestId], forDocument: memberRef)
                    }
                    batch.updateData(["active_request": newRequestId], forDocument: userRef)
                    batch.updateData(["uid": newRequestId], forDocument: newRequestRef!)
                    newRequest.setUID(uid: uid)
                    batch.commit() { err in
                        if let err = err {
                            print("Error writing batch \(err)")
                        } else {
                            print("Batch write succeeded.")
                        }
                    }
                    self.performSegue(withIdentifier: "CreateRequestSegue", sender: newRequest)
                } catch let err {
                    print("Error adding document: \(err)")
                }
                
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "CreateRequestSegue" {
            let nextVC = segue.destination as! RequestDisabledViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
            
        }
    }
}
