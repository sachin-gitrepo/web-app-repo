package com.springfirst.springBootWeb1.repositary;

import com.springfirst.springBootWeb1.model.jobData;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface Jobrepo extends JpaRepository<jobData,Long> {

}


















//public class Jobrepo {
//    List<userData> jobs = new ArrayList<>(Arrays.asList(
//         new userData("javaDeveloper","must have good experience in java","2 years","core java,Advance java,Spring"),
//          new userData("frontend Developer","experience in responsive design","3 years","html,css,javascript,react,Angular"),
//         new userData("Data Analytics","Strong background in machine learning","4 years","python,machine learning"),
//
//            new userData("Mobile App Developer","experience in mobile ios and Android Development","3 years","ios development, Android development,Mobile App"),
//          new userData("Network Engineer","design computer networks for data handeling","5 years","networking,cisco,routing,switching"),
//         new userData("Data Scientist","Strong background in machine learning , python and data analysis","5 years","python,Machine learning,data analysis")
//    ));
//
//    public List<userData> getAllJobs(){
//        return jobs;
//    }
//
//    public void addJobs(userData job){
//        jobs.add(job);
//        System.out.println("hello repo");
//        System.out.print(jobs+"\n");
//    }
//}
