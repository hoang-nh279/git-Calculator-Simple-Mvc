package com.codegym.caculatorsimple.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class CalculatorController {
    @GetMapping("/")
    public String showForm() {
        return "index";
    }
    @PostMapping("/calculate")
    public String calculate(@RequestParam("num1") double num1,
                            @RequestParam("num2") double num2,
                            @RequestParam("operator") String operator,
                            Model model) {
        double result = 0;
        String operation = "";

        switch (operator) {
            case "add":
                result = num1 + num2;
                operation = "Addition";
                break;
            case "sub":
                result = num1 - num2;
                operation = "Subtraction";
                break;
            case "mul":
                result = num1 * num2;
                operation = "Multiplication";
                break;
            case "div":
                if (num2 != 0) {
                    result = num1 / num2;
                } else {
                    model.addAttribute("message", "Cannot divide by zero!");
                    return "result";
                }
                operation = "Division";
                break;
        }

        model.addAttribute("num1", num1);
        model.addAttribute("num2", num2);
        model.addAttribute("operation", operation);
        model.addAttribute("result", result);

        return "result";
    }

}

