
package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AdminController {

  @GetMapping("/admin/dashboard")
  public String dashboard() {
    return "admin/admindashboard"; // /WEB-INF/views/admin/admindashboard.jsp
  }
  
  @GetMapping("/admin/logout")
  public String logout(HttpSession session) {
    if (session != null) {
      session.invalidate();
    }
    return "redirect:/";
  }
}
