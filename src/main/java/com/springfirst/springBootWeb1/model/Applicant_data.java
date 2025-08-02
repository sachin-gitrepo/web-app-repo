package com.springfirst.springBootWeb1.model;


import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Applicant_data {


    private int jobPostId;
    private String firstName;
    private String lastName;
    @Id
    private String email;
    private String phone;
    private String position;
    private String startDate;
    private String employmentStatus;
   private String resume;




    // Constructor
    public Applicant_data(String firstName, String lastName, String email, String phone,
                              String position, String startDate, String employmentStatus,
                              String resume) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
        this.position = position;
        this.startDate = startDate;
        this.employmentStatus = employmentStatus;
        this.resume = resume;

    }

    // Default constructor
    public Applicant_data() {
    }


    // Getters and Setters
    public String getResume() {
        return resume;
    }

    public void setResume(String resume) {
        this.resume = resume;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public int getJobPostId() {
        return jobPostId;
    }

    public void setJobPostId(int jobPostId) {
        this.jobPostId = jobPostId;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEmploymentStatus() {
        return employmentStatus;
    }

    public void setEmploymentStatus(String employmentStatus) {
        this.employmentStatus = employmentStatus;
    }

//    public String getResumeType() {
//        return resumeType;
//    }
//
//    public void setResumeType(String resumeType) {
//        this.resumeType = resumeType;
//    }
//
//    public String getResumeFilePath() {
//        return resumeFilePath;
//    }
//
//    public void setResumeFilePath(String resumeFilePath) {
//        this.resumeFilePath = resumeFilePath;
//    }

    // ToString method to display form details
    @Override
    public String toString() {
        return "JobApplicationForm{" +
                "firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", position='" + position + '\'' +
                ", startDate='" + startDate + '\'' +
                ", employmentStatus='" + employmentStatus + '\'' +
                ", resume='" + resume + '\'' +
                '}' ;
    }
}
