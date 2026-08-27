package com.kiranacademy.onlineexam3;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class ForgotPasswordController {

    @Autowired
    private UsersRepository usersRepository;


    @GetMapping("/forgotpassword")
    public String forgotPasswordPage() {

        return "forgotpassword";
    }


    @PostMapping("/forgotpassword")
    public String verifyUser(
            @RequestParam String username,
            @RequestParam String emailid,
            @RequestParam String dateofbirth,
            Model model) {

        Users user =
            usersRepository
                .findByUsernameAndEmailidAndDateofbirth(
                    username,
                    emailid,
                    dateofbirth
                );

        if (user == null) {

            model.addAttribute(
                "error",
                "Invalid username, email or date of birth."
            );

            return "forgotpassword";
        }

        model.addAttribute("username", username);

        return "resetpassword";
    }
}