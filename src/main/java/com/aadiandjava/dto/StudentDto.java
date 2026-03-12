package com.aadiandjava.dto;

import jakarta.persistence.Column;
import lombok.Data;

@Data
public class StudentDto 
{
	private int id;
	
	private String name;

	private String email;

	private String qualification;

	private String gender;

	private String cource;

	private String timings;

	private String address;

	private String mobileno;

	private String courceDuration;



}
