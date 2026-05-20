package student_manage_crud.dto;

import javax.persistence.Entity;
import javax.persistence.Id;

@Entity
public class Book {

	@Id
	private int id;
	private String usn;
	private String branch;	
	private int phoneno;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getUsn() {
		return usn;
	}
	public void setUsn(String usn) {
		this.usn = usn;
	}
	public String getBranch() {
		return branch;
	}
	public void setBranch(String branch) {
		this.branch = branch;
	}
	public int getPhoneno() {
		return phoneno;
	}
	@Override
	public String toString() {
		return "Book [id=" + id + ", usn=" + usn + ", branch=" + branch + ", phoneno=" + phoneno + "]";
	}
	public void setPhoneno(int phoneno) {
		this.phoneno = phoneno;
	}
	
	
	
	
}

