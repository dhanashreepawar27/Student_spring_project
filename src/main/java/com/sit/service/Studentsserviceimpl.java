package com.sit.service;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.sit.model.Students;
import com.sit.repository.Studentsrepository;

@Service
public class Studentsserviceimpl implements StudentsserviceI{

	@Autowired
	Studentsrepository stur;
	
	@Override
	public void savedata(Students stu ) {
	 System.out.println(stu);
		stur.save(stu);
		
	}

	@Override
	public List<Students> checklogin(String username, String password) {
		List<Students> list = new ArrayList<Students>();
		try {
			if(username.equals("admin") && password.equals("admin"))
			{
				System.out.println("Admin: " + username +"  " +password);
				 list = (List<Students>) stur.findAll();
				 System.out.println(list);
			}
			else
			{
				Optional<Students> useropt = stur.findALLByUsernameAndPassword(username, password);
				
				Students user= useropt.get();
				list.add(user);
			}
		} catch (Exception e) {
			throw new RuntimeException("Invalid Login...");
		}
		return list;
	}

	
	@Override
	public List<Students> deletestudent(Students stu) {
		stur.delete(stu);
		List<Students> list = (List<Students>) stur.findAll();
		
		return list;
	}
	
	@Override
	public Students editstudent(int rollno) {
		Optional<Students> stuopt = stur.findById(rollno);
		Students stu = stuopt.get();
		
		return stu;
	}

	@Override
	public List<Students> updatestudent(Students stu) {
         stur.save(stu);
         List<Students> list = (List<Students>) stur.findAll();
         
		return list;
	}

	@Override
	public List<Students> searchstudent(String name) {
		
		
		return stur.findByNameContainingIgnoreCase(name);
	}

	@Override
	public void insertdata(Students stu) {
		stur.save(stu);		
	}
	
	

}
