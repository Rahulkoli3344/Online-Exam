
package com.kiranacademy.onlineexam3;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ResetPasswordController {

    @Autowired
    private UsersRepository usersRepository;

    @PostMapping("/resetpassword")
    public String resetPassword(
            @RequestParam String username,
            @RequestParam String password,
            @RequestParam String confirmPassword,
            RedirectAttributes redirectAttributes) {

        // Check password confirmation
        if (!password.equals(confirmPassword)) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Password and Confirm Password do not match."
            );

            redirectAttributes.addFlashAttribute(
                    "username",
                    username
            );

            return "redirect:/resetpassword";
        }

        // Find user
        Users user = usersRepository
                .findById(username)
                .orElse(null);

        if (user == null) {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "User not found."
            );

            return "redirect:/resetpassword";
        }

        // Update password
        user.setPassword(password);

        usersRepository.save(user);

        // Success message
        redirectAttributes.addFlashAttribute(
                "message",
                "Password reset successfully. Please login."
        );

        // Go back to login page
        return "redirect:/";
    }
}

