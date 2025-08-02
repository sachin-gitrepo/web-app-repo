<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%@ page

import="org.springframework.security.web.csrf.CsrfToken"

  %>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Application Form</title>

    <script>
     window.onload= function(){
         var msg= "<%= request.getAttribute("message") != null ? request.getAttribute("message") : " " %> " ;

         if(msg=="success"){
         alert("Form Submitted Successfully!");
         } else if(msg=="failed"){
            alert("ERROR Try Again!!!!");
         }
     };
    </script>

    <style>
    body {
       overflow-y:auto;
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100%;
    }
    input[name="jobId"]{
     margin-top:10px;
     display:block;
    }

    .container {
        margin-top:300px;
        background: white;
        padding: 20px;
        width: 400px;
        border-radius: 5px;
        box-shadow: 0px 0px 10px gray;
    }

    h2 {
        text-align: center;
    }

    .form-group {
        margin-bottom: 15px;
    }

    label {
        display: block;
        font-weight: bold;
        margin-bottom: 5px;
    }

    input, select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    button {
        width: 100%;
        padding: 10px;
        background: green;
        color: white;
        border: none;
        cursor: pointer;
        font-size: 16px;
    }

    button:hover {
        background: darkgreen;
    }
    </style>
</head>
<body>

    <div class="container">





        <h2>New Job Application Form</h2>
        <form action="/applied" method="post" enctype="multipart/form-data" >


             <div class="form-group">
            <label for="jobPostId">Post ID</label>
              <input id="jobPostId" name="jobPostId" type="number" value="${jobId}"  readonly>
              </div>
            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="firstName" placeholder="First Name" required>
                <input type="text" name="lastName" placeholder="Last Name" required>
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="example@example.com" required>
            </div>
            <div class="form-group">
                <label>Phone Number</label>
                <input type="tel" name="phone" placeholder="(000) 000-0000" required>
            </div>
            <div class="form-group">
                <label>What position are you applying for?</label>
                <select name="position" required>
                    <option value="" disabled selected>Please Select</option>
                    <option value="Software Engineer">Software Engineer</option>
                    <option value="Designer">Designer</option>
                    <option value="Marketing">Marketing</option>
                </select>
            </div>
            <div class="form-group">
                <label>Available Start Date</label>
                <input type="date" name="startDate" required>
            </div>
            <div class="form-group">
                <label>What is your current employment status?</label><br>
                <input type="radio" name="employmentStatus" value="Employed"> Employed
                <input type="radio" name="employmentStatus" value="Unemployed"> Unemployed
                <input type="radio" name="employmentStatus" value="Self-Employed"> Self-Employed
                <input type="radio" name="employmentStatus" value="Student"> Student
            </div>
         <!--   <div class="form-group">
                <label>How do you prefer to submit your resume?</label><br>
                <input type="radio" name="resume_type" value="upload" required> Upload File
                <input type="radio" name="resume_type" value="url"> Provide URL
            </div> -->
            <div class="form-group">
                <label>Upload Resume</label>
                <input type="file" name="resume" accept=".pdf,.doc,.docx">
            </div>
            <button type="submit">Submit</button>
        </form>
    </div>
</body>
</html>