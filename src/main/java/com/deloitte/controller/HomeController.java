package com.deloitte.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.deloitte.dto.SearchDto;

@Controller
public class HomeController {
	
	@ModelAttribute("search")
    public SearchDto searchDto() {
        return new SearchDto();
    }

    @GetMapping({"/", "/index"})
    public String indexPageHandler() {
        return "index";
    }
}