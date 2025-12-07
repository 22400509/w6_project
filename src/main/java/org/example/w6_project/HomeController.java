package org.example.w6_project;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class HomeController {
    @RequestMapping("/")
    public String home() {
        return "index"; // views/index.jsp로 이동
    }
    @RequestMapping("/board/list")
    public String list(Model model) {

        List<String> list = new ArrayList<String>();
        list.add("실전프로젝트1");
        list.add("데이타구조");
        list.add("컴퓨터비전");
        list.add("이산수학 ");

        model.addAttribute("classlist", list);
        String msg = "2학년 2학기교과목리스트";
        model.addAttribute("title", msg);

        return "board/list";
    }
}