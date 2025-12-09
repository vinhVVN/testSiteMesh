package com.example.demo.controller.admin;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.example.demo.entity.Rating;
import com.example.demo.entity.Author;
import com.example.demo.entity.Book;
import com.example.demo.model.BookModel;
import com.example.demo.service.AuthorService;
import com.example.demo.service.BookService;

import jakarta.servlet.ServletContext;
import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/books")
public class BookController {

    @Autowired
    BookService bookService;

    @Autowired
    AuthorService authorService; 

    @Autowired
    ServletContext application;

    // Danh sách
    @GetMapping("")
    public String list(ModelMap model, @RequestParam(name = "keyword", required = false) String keyword) {
        List<Book> list;
        if (StringUtils.hasText(keyword)) {
            list = bookService.findByTitleContaining(keyword);
        } else {
            list = bookService.findAll();
        }
        model.addAttribute("books", list);
        model.addAttribute("keyword", keyword);
        return "views/admin/books/list";
    }

    // Form Thêm mới
    @GetMapping("/add")
    public String add(ModelMap model) {
        BookModel bookModel = new BookModel();
        bookModel.setIsEdit(false);
        model.addAttribute("book", bookModel);
        return "views/admin/books/addOrEdit";
    }

    // Form Sửa
    @GetMapping("/edit/{id}")
    public ModelAndView edit(ModelMap model, @PathVariable("id") Integer id) {
    	Optional<Book> optBook = bookService.findById(id);
        
        if (optBook.isPresent()) { // Kiểm tra xem có dữ liệu không
            Book book = optBook.get(); // Lấy đối tượng thật ra
            
            BookModel bookModel = new BookModel();
            BeanUtils.copyProperties(book, bookModel);
            bookModel.setIsEdit(true);

            if(book.getAuthors() != null) {
                List<Integer> authorIds = book.getAuthors().stream()
                		.map(Author :: getAuthorId)
                		.collect(Collectors.toList());
                bookModel.setAuthorIds(authorIds);
            }

            model.addAttribute("book", bookModel);
            return new ModelAndView("views/admin/books/addOrEdit", model);
        }
        
        model.addAttribute("message", "Book not found!");
        return new ModelAndView("redirect:/admin/books", model);
    }

    
    @ModelAttribute("authorsList")
    public List<Author> getAuthors() {
        return authorService.findAll();
    }

    @PostMapping("/saveOrUpdate")
    public ModelAndView saveOrUpdate(ModelMap model, 
                                     @Valid @ModelAttribute("video") BookModel bookModel, 
                                     BindingResult result) {
        if (result.hasErrors()) {
            return new ModelAndView("views/admin/books/addOrEdit");
        }

        Book entity = new Book();
        BeanUtils.copyProperties(bookModel, entity);

        List<Author> selectedAuthors = new ArrayList<>();
        if (bookModel.getAuthorIds() != null) {
        	for (Integer authId : bookModel.getAuthorIds()) {
        		Optional<Author> auth = authorService.findById(authId);
        		auth.ifPresent(selectedAuthors::add);
        	}
        }
        entity.setAuthors(selectedAuthors);
        
        if (bookModel.getCoverImageFile() != null && !bookModel.getCoverImageFile().isEmpty()) {
            try {
                String fileName = bookModel.getCoverImageFile().getOriginalFilename();
                String uploadDir = System.getProperty("user.dir") + "/upload/books/";
                Path uploadPath = Paths.get(uploadDir);
                if (!Files.exists(uploadPath)) Files.createDirectories(uploadPath);
                
                try (var inputStream = bookModel.getCoverImageFile().getInputStream()) {
                    Files.copy(inputStream, uploadPath.resolve(fileName), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                }
                entity.setCoverImage(uploadDir);
            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
             if (bookModel.getIsEdit()) {
                 // Dùng .orElse(null) cho gọn, nếu không tìm thấy thì trả về null
                 Book oldBook = bookService.findById(bookModel.getBookId()).orElse(null);
                 
                 if (oldBook != null) {
                     entity.setCoverImage(oldBook.getCoverImage());
                 }
            }
        }

        bookService.save(entity);
        return new ModelAndView("redirect:/admin/books", model);
    }

    @GetMapping("/delete/{id}")
    public ModelAndView delete(ModelMap model, @PathVariable("id") Integer id) {
        try {
            bookService.deleteById(id); 
            model.addAttribute("message", "Deleted successfully!");
        } catch (Exception e) {
            model.addAttribute("message", "Error: " + e.getMessage());
        }
        return new ModelAndView("redirect:/admin/books", model);
    }
}
