package com.sit.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.sit.model.Students;
import com.sit.service.StudentsserviceI;

@Controller
public class Studentscontroller {

	@Autowired
	StudentsserviceI is;

	@RequestMapping("/")
	public String prelogin() {
		return "login";
	}

	@RequestMapping("/preregister")
	public String preregister() {
		return "register";
	}

	@RequestMapping("/login")
	public String login() {
		return "login";

	}

	@RequestMapping("/register")
	public String register(@ModelAttribute Students stu) {
		is.savedata(stu);
		return "login";

	}

	@RequestMapping("/log")
	public String checklogin(@RequestParam("username") String username, @RequestParam("password") String password,
			ModelMap map) {
		List<Students> list = is.checklogin(username, password);
		System.out.println(list);
		map.addAttribute("stulist", list);
		return "success";
	}

	@RequestMapping("/delete/{rollno}")
	public String deletestudent(@PathVariable("rollno") int rollno,ModelMap map)
	{
		Students stu = new Students();
		 stu.setRollno(rollno);
		List<Students> list = is.deletestudent(stu);
		map.addAttribute("stulist",list);
		return "success";
		
	}
	
	@RequestMapping("/edit/{rollno}")
	public String edituser(@PathVariable("rollno") int rollno, ModelMap map) {

		Students stu = is.editstudent(rollno);
		 
		map.addAttribute("stu", stu);
		return "edit";

	}

	@RequestMapping("/update")
	public String updateuser(@ModelAttribute Students stu , ModelMap map){
		
		List<Students> list = is.updatestudent(stu);
		
		map.addAttribute("stulist",list);
		return "success";

	}

	@RequestMapping("/search")
	public String searchstudent(@RequestParam("name") String name, ModelMap map)
	{
		List<Students> list = is.searchstudent(name);
		map.addAttribute("stulist",list);
		return "success";
		
		
	}
	
	@RequestMapping("/insert")
	public String insertdata(@ModelAttribute Students stu)
	{
		is.insertdata(stu);
		return "register";
		
	}
	

	
}