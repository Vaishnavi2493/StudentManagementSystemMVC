package com.aadiandjava.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Table(name="students")
@Data
public class Student 
{
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
private Integer id;
	
private String name;

@Column(unique=true)
private String email;

private String qualification;

private String gender;

private String cource;

private String[] timings;

private String address;

private String mobileno;

private String courceDuration;



}
