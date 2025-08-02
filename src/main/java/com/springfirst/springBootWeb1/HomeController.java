package com.springfirst.springBootWeb1;
import ch.qos.logback.core.net.SyslogOutputStream;
import com.springfirst.springBootWeb1.model.Applicant_data;
import com.springfirst.springBootWeb1.model.jobData;
import com.springfirst.springBootWeb1.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.lang.String;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Objects;

@Controller
public class HomeController {
    @Autowired
    private JobService service;

    @RequestMapping("/")
    public String home(){
        return "index.html";

    }


    @RequestMapping("/home")
    public String gohome(){
        
        return "index.html";
    }

    @RequestMapping("/form")
    public String but(){

        return "addJobForm.jsp";
    }


    @PostMapping("submit_form")
    public String submit(@ModelAttribute jobData user, Model model){
        service.addJob(user);
        model.addAttribute("user",user);
        return "success.jsp";
    }

    @GetMapping("/showData")
    public String show(Model m){
      List<jobData> jobs=service.getAllJobs();
      m.addAttribute("jobPosts",jobs);

        return "showDataForUser.jsp";
    }

    @PostMapping("/delete/{id}")
    public String deletePost(@PathVariable Long id){
        service.deleteJob(id);
        return "redirect:/admin";
    }

    @GetMapping("/edit")
    public String update(@RequestParam("id") Long id, Model model){
        jobData data= service.getJobById(id);
        System.out.println(data);
        model.addAttribute("job",data);
        return "form_for_update.jsp";
  }

    @PostMapping("/updated_data")
    public String updated_data(@ModelAttribute jobData user){
        service.updateJob(user);
        return "redirect:/admin";
    }


    @GetMapping("/apply")
    public String apply(@RequestParam("id") Long jobId,Model model){
            model.addAttribute("jobId",jobId);
            return "applicationForm.jsp";

    }

    @InitBinder
    public void initBinding(WebDataBinder webDataBinder){
        webDataBinder.setDisallowedFields("resume");
    }



    @PostMapping("/applied")
    public String jobApply(@ModelAttribute("Applicant_data") Applicant_data data, @RequestParam("resume") MultipartFile resume,Model model){
        System.out.println(data);
        String originalFilename= resume.getOriginalFilename();
        data.setResume(originalFilename);
        try {
            String result= service.addApplicantData(data,resume);
            if(Objects.equals(result, "success")){
                model.addAttribute("message","success");
            }else{
                model.addAttribute("message","failed");
            }
        } catch (IOException e) {
            throw new RuntimeException(e);
        }

        return "applicationForm.jsp";
        }


   @GetMapping("/admin")
    public String admin(Model m){
       List<jobData> jobs=service.getAllJobs();
       m.addAttribute("jobPosts",jobs);
        return "showDataForAdmin.jsp";
   }



}
