package com.itp.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.itp.entity.Appointment;

public class AppointmentDao {
	private Connection con;

	public AppointmentDao(Connection con) {
		super();
		this.con = con;
	}
	public boolean addAppointment(Appointment ap)
	{
		boolean f=false;
		try {
			
			String sql="insert into appointment(user_id ,doctor_id,full_name, gender ,age,appoint_date , email ,phno,diseases ,address ,status) values(?,?,?,?,?,?,?,?,?,?,?)";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setInt(1,ap.getUserId());
			ps.setInt(2,ap.getDoctorId());
			ps.setString(3,ap.getFullName());
			ps.setString(4,ap.getGender());
			ps.setString(5,ap.getAge());
			ps.setString(6,ap.getAppoinDate());
			ps.setString(7,ap.getEmail());
			ps.setString(8,ap.getPhno());
			ps.setString(9,ap.getDiseases());
			ps.setString(10,ap.getAddress());
			ps.setString(11,ap.getStatus());

			int i = ps.executeUpdate();
			if(i==1)
			{
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return f;
	} 
	
	public List<Appointment> getAllAppointmentByLoginUser(int userId)
	{
		List<Appointment> list=new ArrayList<Appointment>();
		Appointment ap=null;
		
		try {
			
			String sql="select * from appointment where user_id=?";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setInt(1, userId);
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				ap=new Appointment();
				ap.setId(rs.getInt(1));
				ap.setUserId(rs.getInt(2));
				ap.setDoctorId(rs.getInt(3));
				ap.setFullName(rs.getString(4));
				ap.setGender(rs.getString(5));
				ap.setAge(rs.getString(6));
				ap.setAppoinDate(rs.getString(7));
				ap.setEmail(rs.getString(8));
				ap.setPhno(rs.getString(9));
				ap.setDiseases(rs.getString(10));
				ap.setAddress(rs.getString(11));
				ap.setStatus(rs.getString(12));
				list.add(ap);
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	
	public List<Appointment> getAllAppointmentByDoctorLogin(int doctorId)
	{
		List<Appointment> list=new ArrayList<Appointment>();
		Appointment ap=null;
		
		try {
			
			String sql="select * from appointment where doctor_id=?";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setInt(1, doctorId);
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				ap=new Appointment();
				ap.setId(rs.getInt(1));
				ap.setUserId(rs.getInt(2));
				ap.setDoctorId(rs.getInt(3));
				ap.setFullName(rs.getString(4));
				ap.setGender(rs.getString(5));
				ap.setAge(rs.getString(6));
				ap.setAppoinDate(rs.getString(7));
				ap.setEmail(rs.getString(8));
				ap.setPhno(rs.getString(9));
				ap.setDiseases(rs.getString(10));
				ap.setAddress(rs.getString(11));
				ap.setStatus(rs.getString(12));
				list.add(ap);
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	
	public Appointment getAllAppointmentById(int id)
	{
	
		Appointment ap=null;
		
		try {
			
			String sql="select * from appointment where id=?";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setInt(1, id);
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				ap=new Appointment();
				ap.setId(rs.getInt(1));
				ap.setUserId(rs.getInt(2));
				ap.setDoctorId(rs.getInt(3));
				ap.setFullName(rs.getString(4));
				ap.setGender(rs.getString(5));
				ap.setAge(rs.getString(6));
				ap.setAppoinDate(rs.getString(7));
				ap.setEmail(rs.getString(8));
				ap.setPhno(rs.getString(9));
				ap.setDiseases(rs.getString(10));
				ap.setAddress(rs.getString(11));
				ap.setStatus(rs.getString(12));
				
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return ap;
	}
	
	public boolean updateCommitStatus(int id,int doctorId,String comm)
	{
		boolean f=false;
		
		try {
			String sql="update appointment set status=? where id=? and doctor_id=?";
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setString(1, comm);
			ps.setInt(2, id);
			ps.setInt(3, doctorId);
			
			int i=ps.executeUpdate();
			if(i==1)
			{
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}
	
	
	public List<Appointment> getAllAppointment()
	{
		List<Appointment> list=new ArrayList<Appointment>();
		Appointment ap=null;
		
		try {
			
			String sql="select * from appointment order by id desc";
			PreparedStatement ps=con.prepareStatement(sql);
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				ap=new Appointment();
				ap.setId(rs.getInt(1));
				ap.setUserId(rs.getInt(2));
				ap.setDoctorId(rs.getInt(3));
				ap.setFullName(rs.getString(4));
				ap.setGender(rs.getString(5));
				ap.setAge(rs.getString(6));
				ap.setAppoinDate(rs.getString(7));
				ap.setEmail(rs.getString(8));
				ap.setPhno(rs.getString(9));
				ap.setDiseases(rs.getString(10));
				ap.setAddress(rs.getString(11));
				ap.setStatus(rs.getString(12));
				list.add(ap);
			}
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	

}
