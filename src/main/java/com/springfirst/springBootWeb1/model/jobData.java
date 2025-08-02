package com.springfirst.springBootWeb1.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;


@Entity
public  class jobData {
    @Id
    private Long postId;

    private String postProfile;
    private String postDescription;
    private String experience;
    private String techStack;

    public jobData(){ }

    public jobData(Long postId, String postProfile, String postDescription, String experience, String techStack) {
        this.postId= postId;
        this.experience = experience;
        this.postDescription = postDescription;
        this.postProfile = postProfile;
        this.techStack = techStack;
    }



    public String getExperience() {
        return experience;
    }

    public void setExperience(String experience) {
        this.experience = experience;
    }

    public String getPostDescription() {
        return postDescription;
    }

    public void setPostDescription(String postDescription) {
        this.postDescription = postDescription;
    }

    public String getPostProfile() {
        return postProfile;
    }

    public void setPostProfile(String postProfile) {
        this.postProfile = postProfile;
    }

    public String gettechStack() {
        return techStack;
    }

    public void settechStack(String techStack) {
        this.techStack = techStack;
    }

    public Long getPostId() {
        return postId;
    }

    public void setPostId(Long postId) {
        this.postId = postId;
    }

    @Override
    public String toString() {
        return "userData{" +
                "experience='" + experience + '\'' +
                ", postProfile='" + postProfile + '\'' +
                ", postDescription='" + postDescription + '\'' +
                ", techStack='" + techStack + '\'' +
                '}';
    }
}
