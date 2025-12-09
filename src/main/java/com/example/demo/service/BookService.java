package com.example.demo.service;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Example;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import com.example.demo.entity.Book;
import com.example.demo.entity.User;

public interface BookService {

	void deleteById(Integer id);

	Optional<Book> findById(Integer id);

	<S extends Book> Page<S> findAll(Example<S> example, Pageable pageable);

	List<Book> findAll();

	<S extends Book> S save(S entity);

	List<Book> findByTitleContaining(String title);
	
	void addReview(User user, Book book, int star, String text);
	

}
