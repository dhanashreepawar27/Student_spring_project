package com.sit.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.sit.model.Students;

@Repository
public interface Studentsrepository extends CrudRepository<Students, Integer> {

	Optional<Students> findALLByUsernameAndPassword(String username,String password);
	
	public List<Students> findByNameContainingIgnoreCase(String name);
	
}
