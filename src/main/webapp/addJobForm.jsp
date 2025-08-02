<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page
import="org.springframework.security.web.csrf.CsrfToken"
%>
<html lang="en">
<head>
 <meta charset="UTF-8">
    <title>Post a New Job</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: blueviolet;
        }
        form {
            width: 50vw;
            height: auto;
            margin: auto;
            font-size:2vw;
            box-shadow:0px 0px 10px rgba(0,0,0,0.1);
        }
        input{
            border-radius:15px;
            border:4px solid black;
            height:2vw;
            font-size:1.3vw;

        }
        label, input, textarea, select, button {

            display: block;
            width: 100%;
            margin-bottom: 10px;
        }
        textarea,select{
            border-radius:15px;
            border:4px solid black;
            height:5vw;
            font-size:1.3vw;
        }
        select{
            font-size:1.5vw;
            height:8vw;
        }
        button {
            border:6px solid black;
            margin-top:1.5vw;
            height:3vw;
            font-size: 1vw;
            background-color: blue;
            color: white;
            padding: 1px;
            cursor: pointer;
        }
        .btn {
        width:20vw;
        background-color: #007bff;
        color: white;
        border: none;
        padding: 10px 15px;
        cursor: pointer;
        font-size: 1.5vw;
        border-radius: 5px;
    }
    </style>
</head>
<body>

<form action="/home" style="width:20vw; margin-left:4vw; margin-top:3vw;">
    <div class="container">
        <div class="box">
            <button style="background-color:black; color:white" >home</button>
        </div>
    </div>
</form>





<h2 style="font-size: 3vw; text-align: center;">Post a New Job</h2>

 <!-- <%

     CsrfToken csrf = (CsrfToken) request.getAttribute("_csrf");

     %> -->
<form action="submit_form" id="myform"
      method="post">
      <input type="hidden" name="<%= csrf.getParameterName() %>" value="<%= csrf.getToken() %>" />

    <label for="postId">Post ID</label>
    <input type="number" id="postId" name="postId">

    <label for="postProfile">Post Profile</label>
    <input type="text" id="postProfile" name="postProfile">

    <label for="postDescription">Post Description</label>
    <textarea id="postDescription" name="postDescription"></textarea>

    <label for="experience">Required Experience</label>
    <input type="text" id="experience" name="experience">

    <label for="techStack">Tech Stack</label>
    <select id="techStack" name="techStack" multiple>
        <option value="core java">Java</option>
        <option value="Advance java">Advance Java</option>
        <option value="Spring">Spring</option>
        <option value="javascript">JavaScript</option>
        <option value="swift">Swift</option>
        <option value="typescript">TypeScript</option>

        <option value="CyberSecurity">CyberSecurity</option>
        <option value="Python">Python</option>
        <option value="Data Analysis">Data Analysis</option>
        <option value="Cloud Computing">Cloud Computing</option>

        <option value="C++">C++</option>
        <option value="Html">Html</option>
        <option value="css">css</option>
        <option value="sql">sql</option>

        <option value="Excel">Excel</option>
        <option value="Aws">Aws</option>
        <option value="Azure">Azure</option>
        <option value="powerBi">powerBi</option>

        <option value="Ux Design">Ux Design</option>
        <option value="Graphic Design">Graphic Design</option>
        <option value="MongoDB">MongoDB</option>
        <option value="VideoEditing">VideoEditing</option>


    </select>

    <button type="submit">Submit</button>
</form>

        <button onclick="undoForm()" style="width:50vw; margin:auto">Undo</button>
 <script>
     function undoForm(){
        document.getElementById("myform").reset();
     }
 </script>
</body>
</html>