package com.sit.service;

import java.util.List;

import com.sit.model.Students;

public interface StudentsserviceI {

	public void savedata(Students stu);

	public List<Students> checklogin(String username, String password);

	public List<Students> deletestudent(Students stu);
	public Students editstudent(int rollno);
	
	public List<Students> updatestudent(Students stu);
	
	
	public List<Students> searchstudent(String name);
	
	public void insertdata(Students stu);

	


}
