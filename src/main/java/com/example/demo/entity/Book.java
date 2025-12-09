package com.example.demo.entity;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.Set;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Entity
@Builder
@Table(name = "books")
public class Book implements Serializable{

	private static final long serialVersionUID = 1L;
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer bookid; 

    @Column(name = "title", columnDefinition = "nvarchar(200)")
    private String title;

    @Column(name = "cover_image", columnDefinition = "nvarchar(200)")
    private String coverImage;

    @Column(name = "isbn")
    private Integer isbn;

    @Column(name = "publisher", columnDefinition = "nvarchar(100)")
    private String publisher;
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    
    @Column(name = "price")
    private BigDecimal price ;
    
    private Date publish_date;
    
    private Integer quatity;
    
    @OneToMany(mappedBy = "book", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Rating> ratings;
    
    @ManyToMany
    @JoinTable(
    		name = "book_author",
    		joinColumns = @JoinColumn(name = "bookid"),
    		inverseJoinColumns = @JoinColumn(name = "author_id")
    		)
    private List<Author> authors;
    
}
