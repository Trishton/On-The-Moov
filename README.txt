Contributions:
David Tang (25%)
• Help request creation implementation and storage into Firestore
• Push notification setup for help request reception (incomplete)
• Joining teams functionality
• Setup for teams and helper users within Firestore

Alisha Rawal (20%)
• UI color and font
• Storyboard updates

Trishton Chang (25%)
• Updated all teams tab tableviews
• Created segues for each member of a team to their profile
• Passed information through segues for team profile and disabled profiles

Josh Cho (30%)
• Stored user profile settings into Firestore, dynamically displays changes in-app
• Added support for profile photo changes using gallery/camera, stored into Cloud Storage
• Settings stored into user defaults
• Keyboard dismissal for every text field entry
• Profile Detailed View Screens

Deviations:
• Settings (non-user profile) are not functional but stored into user defaults. Color-blind and font-size changes were out of scope for this release due to mass UI overhaul.
• Push notifications cloud function almost complete, missing the function on Firebase backend to send notification to other users.
• Request retrieval and detailed request view display delayed to Final to be implemented with Confirm Received Request and Confirm Help Received functionality.
• UI overhaul added to this phase as some team members had time to implement this.
• For this release, we limited users to only joining one team at a time for simplicity.


