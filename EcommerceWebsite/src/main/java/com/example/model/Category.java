package com.example.model;

public class Category {
	private int categoryid;
	private String categoryName;
	private String categorypic;
	public Category() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getCategoryid() {
		return categoryid;
	}
	public void setCategoryid(int categoryid) {
		this.categoryid = categoryid;
	}
	public String getCategoryName() {
		return categoryName;
	}
	public void setCategoryName(String categoryName) {
		this.categoryName = categoryName;
	}
	public String getCategorypic() {
		return categorypic;
	}
	public void setCategorypic(String categorypic) {
		this.categorypic = categorypic;
	}
	@Override
	public String toString() {
		return "Category [categoryid=" + categoryid + ", categoryName=" + categoryName + ", categorypic=" + categorypic
				+ "]";
	}
	
	
	
	
	

}
