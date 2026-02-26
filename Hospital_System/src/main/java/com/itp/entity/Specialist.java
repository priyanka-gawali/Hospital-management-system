package com.itp.entity;

public class Specialist {

	private int id;
	private String name;
	public Specialist() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getSpecialistName() {
		return name;
	}
	public void setSpecialistName(String specialistName) {
		this.name = specialistName;
	}
	public Specialist(int id, String specialistName) {
		super();
		this.id = id;
		this.name = specialistName;
	}
}
