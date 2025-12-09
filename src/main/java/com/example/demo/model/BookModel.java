package com.example.demo.model;

import jakarta.persistence.Column;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.multipart.MultipartFile;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class BookModel {

    private Integer bookId;

    @NotEmpty(message = "Tiêu đề sách không được để trống")
    private String title;
    
    // Tên file ảnh trong DB
    private String coverImage;
    
    // File ảnh hứng từ form
    private MultipartFile coverImageFile;
    
    private Integer isbn;

    private String publisher;
    
    private String description;
    
    @Min(value = 0, message = "Giá phải lớn hơn 0")
    private BigDecimal price ;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date publish_date;
    
    @Min(value = 0)
    private Integer quatity;
    
    private List<Integer> authorIds;
    
    private Boolean isEdit = false;
}