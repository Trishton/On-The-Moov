//
//  TeamsHelperViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

var teamList: [String] = []
var myTeamsList: [String] = []
class TeamsHelperViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var availableTeams: UITableView!
    @IBOutlet weak var myTeams: UITableView!
    let textCellIdentifier = "TextCell1"
    let textCellIdentifier2 = "TextCell2"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        availableTeams.delegate = self
        availableTeams.dataSource = self
        myTeams.delegate = self
        myTeams.dataSource = self
        getAllTeams()
        // Do any additional setup after loading the view.
    }
    
    func getAllTeams(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(uid)
        // Get my team
        userRef.getDocument { (document, error) in
            if let document = document, document.exists {
                let data = document.data()
                let team = data!["team_name"] as? String ?? ""
                myTeamsList.append(team)
            } else {
                print("Document does not exist")
            }
        }
        
        // Get all available teams
        firestore.collection("disabled").getDocuments() { (querySnapshot, err) in
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                for document in querySnapshot!.documents {
                    let data = document.data()
                    let name = data["team_name"] as? String ?? ""
                    teamList.append(name)
                 }
                 DispatchQueue.main.async {
                     self.availableTeams.reloadData()
                     self.myTeams.reloadData()
                 }
            }
        }
    }
    
    // Count
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return teamList.count
    }
    
    // Cell selection
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == myTeams {
            let cell = myTeams.dequeueReusableCell(withIdentifier: textCellIdentifier, for: indexPath as IndexPath)
            let row = indexPath.row
            if row < myTeamsList.count {
                cell.textLabel?.text = myTeamsList[row]
            }
            return cell
        }
        let cell = availableTeams.dequeueReusableCell(withIdentifier: textCellIdentifier2, for: indexPath as IndexPath)
        let row = indexPath.row
        cell.textLabel?.text = teamList[row]
        return cell
    }
    
    // Post selection animation
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        availableTeams.deselectRow(at: indexPath, animated: true)
        myTeams.deselectRow(at: indexPath, animated: true)
    }

}
