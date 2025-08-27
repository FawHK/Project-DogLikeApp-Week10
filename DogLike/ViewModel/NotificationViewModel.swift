//
//  NotificationViewModel.swift
//  DogLike
//
//  Created by Fawwaz Hajj Khalid on 08.10.24.
//

import Foundation
import UserNotifications


class NotificationViewModel: ObservableObject {
    
    // MARK: - Properties
    
    private let center = UNUserNotificationCenter.current()
    
    
    
    // MARK: - Functions
    
    func requestAuthorization() {
        center.requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if let error {
                print("Error requesting authorization", error )
            }
            
            guard granted else {
                print("Notification authorization denied")
                return
            }
            
            print("Notification authorization granted")
            self.scheduleNotification()

        }
    }
    
    private func scheduleNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Hey Dog lover"
        content.body = "It's time to like some puppies "
        
        var date = DateComponents()
        date.hour = 19
        date.minute = 11
        let trigger = UNCalendarNotificationTrigger(dateMatching: date, repeats: true)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        center.add(request) { error in
            if let error {
                print(error)
            }
        }
    }
    
    func milestoneNotification(like: Int, dislike: Int) {
        let content = UNMutableNotificationContent()
        content.title = "Hey Dog lover"
        content.body = "you liked \(like) puppies / you disliked \(dislike) puppies"
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        center.add(request) { error in
            if let error {
                print(error)
            }
        }
        
    }
}

