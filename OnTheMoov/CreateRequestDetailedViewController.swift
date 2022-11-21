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
        
        let userRef = firestore.collection("disabled").document(uid)
        userRef.getDocument(as: Team.self) { result in
            switch result {
            case .success(let team):
                print("Team: \(team)")
                let currentDateTime = Date()
                let newRequest = HelpRequest(reqType: self.requestType, doTime: dTime, reqTime: self.formatTime(date:currentDateTime), doLoc: dLoc, muLoc: mLoc, requester: team.name, team: team.team_name)
                var newRequestRef: DocumentReference? = nil
                do {
                    newRequestRef = try self.firestore.collection("requests").addDocument(from: newRequest)
                    let newRequestId = newRequestRef!.documentID
                    for member in team.team {
                        let memberRef = self.firestore.collection("helper").document(member)
                        memberRef.updateData(["active_request": newRequestId])
                    }
                    userRef.updateData(["active_request": newRequestId])
                    newRequestRef?.updateData(["uid": newRequestId])
                    newRequest.setUID(uid: uid)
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
            nextVC.tName = request.teamName
            nextVC.meetup = request.meetupLoc
            nextVC.dest = request.dropoffLoc
            nextVC.time = request.dropoffTime
            nextVC.reqTime = request.requestedTime
            nextVC.status = request.status
            
        }
    }
}
