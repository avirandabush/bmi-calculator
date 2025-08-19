//
//  CalculateBrain.swift
//  BMI Calculator
//
//  Created by Aviran Dabush on 21/08/2022.
//

import UIKit

struct CalculateBrain {
    
    var bmi: BMI?
    
    mutating func calculateBMI(height: Float, weight: Float) {
        let bmiValue = (weight / (height * height))
        
        if bmiValue < 18.5 {
            bmi = BMI(value: bmiValue, advice: "Eat more!", color: .blue)
        } else if bmiValue < 24.9 {
            bmi = BMI(value: bmiValue, advice: "You good!", color: .green)
        } else {
            bmi = BMI(value: bmiValue, advice: "Eat less!", color: .red)
        }
    }
    
    func getBMI() -> String {
        let bmiToString = String(format: "%.1f", bmi?.value ?? 0.0)
        return bmiToString
    }
    
    func getColor() -> UIColor {
        return bmi?.color ?? .purple
    }
    
    func getAdvice() -> String {
        return bmi?.advice ?? "try again"
    }
}
