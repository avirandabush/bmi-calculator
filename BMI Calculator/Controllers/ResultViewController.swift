//
//  ResultViewController.swift
//  BMI Calculator
//
//  Created by Aviran Dabush on 21/08/2022.
//

import UIKit

class ResultViewController: UIViewController {

    @IBOutlet weak var bmiLabel: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    var bmiValue: String?
    var advice: String?
    var color: UIColor?
    var onRecalculate: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        bmiLabel.text = bmiValue
        adviceLabel.text = advice
        view.backgroundColor = color
    }
    
    @IBAction func recalculateButton(_ sender: UIButton) {
        dismiss(animated: true) { [weak self] in
            self?.onRecalculate?()
        }
    }
}
