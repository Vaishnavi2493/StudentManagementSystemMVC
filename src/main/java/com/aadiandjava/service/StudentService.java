package com.aadiandjava.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.aadiandjava.dto.StudentDto;
import com.aadiandjava.entity.Student;
import com.aadiandjava.repository.StudentRepository;

@Service
public class StudentService 
{
	@Autowired
	StudentRepository repository;
	
	public String saveStudent(Student student)
	{
		
		if(student.getCource().equals("Full Stack Java")||student.getCource().equals("Full Stack Python"))
		{
			student.setCourceDuration("6 Month");
		}
		else if(student.getCource().equals("Core Java")||student.getCource().equals("Core Pyhton"))
		{
		   student.setCourceDuration("2 Month");	
		}
		else
		{
			student.setCourceDuration("1 Month");
		}
		
		repository.save(student);
		
		return "Student Saved Sucess";
		
	}
	
	public List<StudentDto> getAll()
	{
		List<Student> students=repository.findAll();
		
		List<StudentDto> dtoStudents=new ArrayList<StudentDto>();
		
		for(Student student:students)
		{
		StudentDto dto=new StudentDto();
		
		BeanUtils.copyProperties(student,dto);
		
		dto.setTimings(Arrays.toString(student.getTimings()));
		
		dtoStudents.add(dto);
		
		}
		
		return dtoStudents;
	}
	
	public Student getStudentById(int id)
	{
		Student student=null;
		Optional<Student>op=repository.findById(id);
		if(op.isPresent())
		{
		student=op.get();
		}
		
		return student;
	}
	
	public void deleteById(int id)
	{
		repository.deleteById(id);
	}
	
}
