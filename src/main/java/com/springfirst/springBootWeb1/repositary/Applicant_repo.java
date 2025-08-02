package com.springfirst.springBootWeb1.repositary;

import com.springfirst.springBootWeb1.model.Applicant_data;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface Applicant_repo extends JpaRepository<Applicant_data,String> {

}
