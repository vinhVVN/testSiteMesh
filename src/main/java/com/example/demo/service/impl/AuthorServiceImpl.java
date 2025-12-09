package com.example.demo.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Author;
import com.example.demo.entity.Rating;
import com.example.demo.repository.AuthorRepository;
import com.example.demo.service.AuthorService;

@Service
public class AuthorServiceImpl implements AuthorService{
	
	@Autowired
	AuthorRepository authorRepository;


	@Override
	public <S extends Author> S save(S entity) {
		return authorRepository.save(entity);
	}

	@Override
	public Page<Author> findAll(Pageable pageable) {
		return authorRepository.findAll(pageable);
	}


	@Override
	public Optional<Author> findById(Integer id) {
		return authorRepository.findById(id);
	}

	@Override
	public void deleteById(Integer id) {
		authorRepository.deleteById(id);
	}

	@Override
	public List<Author> findAll() {
		return authorRepository.findAll();
	}

	
	
	
}
