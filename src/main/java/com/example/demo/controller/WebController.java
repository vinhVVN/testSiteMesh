package com.example.demo.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.entity.Book;
import com.example.demo.entity.User;
import com.example.demo.service.BookService;

import jakarta.servlet.http.HttpSession;

@Controller
public class WebController {
	
	@Autowired
	BookService bookService;
	
	@GetMapping({"/","/home"})
	public String home(ModelMap model) {
		List<Book> list = bookService.findAll();
		model.addAttribute("books", list);
		return "views/web/home";
	}
	
	@GetMapping("/books")
	public String listBooks(ModelMap model, @RequestParam(name = "keyword", required = false) String keyword) {
		List<Book> list;
		if (StringUtils.hasText(keyword)) {
			list = bookService.findByTitleContaining(keyword);
		}else {
			list = bookService.findAll();
		}
		model.addAttribute("books", list);
		model.addAttribute("keyword", keyword);
		return "views/web/home";
	}
	
	@GetMapping("/books/{id}")
	public String bookDetail(@PathVariable("id") Integer id, ModelMap model) {
		Optional<Book> opt = bookService.findById(id);
		if (opt.isPresent()) {
			model.addAttribute("book", opt.get());
			return "views/web/book-detail";
		}
		return "redirect:/home";
	}
	
	@PostMapping("/books/{id}/review")
	public String postReview(@PathVariable("id") Integer id,
							 @RequestParam("rating") int rating,
							 @RequestParam("reviewText") String text,
							 HttpSession session
			) {
		User user = (User) session.getAttribute("account");
		Optional<Book> book = bookService.findById(id);
		
		if (user != null && book.isPresent()) {
			bookService.addReview(user, book.get(), rating, text);
		}
		return "redirect:/books/" + id;
	}
	
}
