package com.example.demo.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Example;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.example.demo.entity.Book;
import com.example.demo.entity.Rating;
import com.example.demo.entity.User;
import com.example.demo.repository.BookRepository;
import com.example.demo.repository.RatingRespository;
import com.example.demo.service.BookService;

@Service
public class BookServiceImpl implements BookService{

    private final RatingRespository ratingRespository;
	
	@Autowired
	BookRepository bookRepository;

    BookServiceImpl(RatingRespository ratingRespository) {
        this.ratingRespository = ratingRespository;
    }

	public List<Book> findByTitleContaining(String title) {
		return bookRepository.findByTitleContaining(title);
	}

	public <S extends Book> S save(S entity) {
		return bookRepository.save(entity);
	}

	public List<Book> findAll() {
		return bookRepository.findAll();
	}

	public <S extends Book> Page<S> findAll(Example<S> example, Pageable pageable) {
		return bookRepository.findAll(example, pageable);
	}

	public Optional<Book> findById(Integer id) {
		return bookRepository.findById(id);
	}

	public void deleteById(Integer id) {
		bookRepository.deleteById(id);
	}

	@Override
	public void addReview(User user, Book book, int star, String text) {
		Rating rating = new Rating();
		rating.setUser(user);
		rating.setBook(book);
		rating.setRating(star);
		rating.setReviewText(text);
		ratingRespository.save(rating);
		
	}
	
	
	
}
