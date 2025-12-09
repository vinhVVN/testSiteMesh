package com.example.demo.service;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import com.example.demo.entity.Author;
import com.example.demo.entity.Rating;

public interface AuthorService {

	void deleteById(Integer id);

	Optional<Author> findById(Integer id);

	Page<Author> findAll(Pageable pageable);

	<S extends Author> S save(S entity);
	
	List<Author> findAll();
}
