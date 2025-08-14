//
//  ViewController.swift
//  AlertProject
//
//  Created by Onur İldeniz on 14.08.2025.
//

import UIKit

class ViewController: UIViewController {
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        present(alert, animated: true, completion: nil)
    }
    
    @IBOutlet weak var myUsername: UITextField!
    @IBOutlet weak var myPassword: UITextField!
    @IBOutlet weak var myPassword2: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func signupClicked(_ sender: Any) {
        
        
        
        let username = myUsername.text!
        let password = myPassword.text!
        let password2 = myPassword2.text!
        
        if password == password2 {
            if username.isEmpty {
                showAlert(title: "Hata", message: "İsim boş bırakılamaz!")
                return
            }
            if password.isEmpty {
                showAlert(title: "Hata" , message: "Şifre boş bırakılamaz!")
                return
            }
            
            
            showAlert(title: "Başarılı", message: "Kullanıcı başarıyla kaydoldu!")
            
            
        }
        if  password != password2 {
            showAlert(title: "Hata", message: "Şifreler uyuşmuyor!")
            return
        }
        
        
        
        
    }
}
