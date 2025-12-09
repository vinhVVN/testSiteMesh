package com.example.demo.controller.admin;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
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
import com.example.demo.model.AuthorModel;
import com.example.demo.model.BookModel;
import com.example.demo.service.AuthorService;

import jakarta.servlet.ServletContext;
import jakarta.validation.Valid;

@Controller
@RequestMapping("/admin/authors")
public class AuthorController {
	
	@Autowired
	AuthorService authorService;
	
	@Autowired
	ServletContext application; // lấy đường dẫn thực tế để lưu file
	
	@GetMapping("")
	public String list(ModelMap model, 
					@RequestParam(name="page", defaultValue = "0") int page,
					@RequestParam(name="size", defaultValue = "5") int size
			) {
		
		Pageable pageable = PageRequest.of(page, size);
		Page<Author> authorPage = authorService.findAll(pageable);
		model.addAttribute("authorPage" , authorPage);
		return "views/admin/authors/list";
		
	}
	
	
	@GetMapping("add")
	public String add(ModelMap model) {
		AuthorModel authorModel = new AuthorModel();
		authorModel.setIsEdit(false);
		model.addAttribute("author", authorModel);
		return "views/admin/authors/addOrEdit";
	}
	
	@GetMapping("/edit/{id}")
    public ModelAndView edit(ModelMap model, @PathVariable("id") Integer id) {
    	Optional<Author> opt = authorService.findById(id);
        
        if (opt.isPresent()) { // Kiểm tra xem có dữ liệu không
        	Author author = opt.get(); // Lấy đối tượng thật ra
            
            AuthorModel authorModel = new AuthorModel();
            BeanUtils.copyProperties(author, authorModel);
            authorModel.setIsEdit(true);

            model.addAttribute("author", authorModel);
            return new ModelAndView("views/admin/authors/addOrEdit", model);
        }
        
        return new ModelAndView("redirect:/admin/authors");
    }
	
	// Xử lý Lưu (Thêm mới hoặc Cập nhật)
    @PostMapping("/saveOrUpdate")
    public ModelAndView saveOrUpdate(ModelMap model, 
                                     @Valid @ModelAttribute("author") AuthorModel authorModel, 
                                     BindingResult result) {
        if (result.hasErrors()) {
            return new ModelAndView("views/admin/authors/addOrEdit");
        }

        Author entity = new Author();
        BeanUtils.copyProperties(authorModel, entity);

        authorService.save(entity);
        boolean isEdit = authorModel.getIsEdit() != null && authorModel.getIsEdit();
        String message = isEdit ? "Updated successfully!" : "Saved successfully!";
        model.addAttribute("message", message);
        
        
        return new ModelAndView("redirect:/admin/authors", model);
    }
    
    @GetMapping("/delete/{id}")
    public ModelAndView delete(ModelMap model, @PathVariable("id") Integer id) {
        try {
            authorService.deleteById(id);
            model.addAttribute("message", "Deleted successfully!");
        } catch (Exception e) {
            model.addAttribute("message", "Error deleting: " + e.getMessage());
        }
        return new ModelAndView("redirect:/admin/authors", model);
    }
	
}
