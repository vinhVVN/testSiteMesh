package com.example.demo.service;

import java.util.Optional;

import com.example.demo.entity.User;

public interface UserService {

	boolean existsById(Integer id);

	Optional<User> findById(Integer id);

	<S extends User> S save(S entity);

	Optional<User> findByEmail(String email);

	boolean existsByEmail(String email);

	Optional<User> findByEmailAndPassword(String email, String password);
	
	User login(String email, String password);
	
	boolean Register(User user);
	
	
	void updatePassword(Integer id, String newpass);
}
