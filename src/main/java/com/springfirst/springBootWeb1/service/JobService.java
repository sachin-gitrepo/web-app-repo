package com.springfirst.springBootWeb1.service;

import com.springfirst.springBootWeb1.model.Applicant_data;
import com.springfirst.springBootWeb1.model.jobData;
import com.springfirst.springBootWeb1.repositary.Applicant_repo;
import com.springfirst.springBootWeb1.repositary.Jobrepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.FileOutputStream;
import java.io.IOException;
import java.util.List;
@Service
public class JobService {
    @Autowired
    private Jobrepo repo;
    @Autowired
    private Applicant_repo applicantRepo;

    public void addJob(jobData jobPost){
        repo.save(jobPost);
    }

    public List<jobData> getAllJobs(){
        return repo.findAll();
    }

    public void deleteJob(Long id) {
        repo.deleteById(id);
    }

    public void updateJob(jobData user) {
        repo.save(user);
    }

    public jobData getJobById(Long postId) {
        return repo.findById(postId)
                .orElseThrow(()-> new RuntimeException("job not found"));
    }

    @Transactional(rollbackFor = Exception.class)
    public String addApplicantData(Applicant_data data, MultipartFile resume) throws IOException {
        String result;
        String originalFilename= resume.getOriginalFilename();
        data.setResume(originalFilename);

        applicantRepo.save(data);

        //UPLOAD FILE IN FOLDER

        try {
            byte[] bytes= resume.getBytes();
            String path="C:\\Users\\Anil\\Desktop\\springBootWeb1\\src\\main\\webapp\\RESUME\\"+originalFilename;
            FileOutputStream fos =new FileOutputStream(path);
            fos.write(bytes);
            result="success";

        } catch (IOException e) {
            result="failed";
            e.printStackTrace();
            throw e;
        }
        return result;

    }
}
