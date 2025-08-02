<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page
import="org.springframework.security.web.csrf.CsrfToken"
%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Title</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.container {
    background-color: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
    width: 400px;
}

h2 {
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
}

label {
    margin-top: 10px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

select {
    height: 100px;
}

button {
    margin-top: 15px;
    padding: 10px;
    background-color: #4CAF50;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
}


button:hover {
    background-color: #45a049;
}
    </style>
</head>
<body>
<div class="container">
     <%

     CsrfToken csrf = (CsrfToken) request.getAttribute("_csrf");

     %>
    <h2>Update Form</h2>


<form action="/updated_data" id="myform"  method="post">
<input type="hidden" name="<%= csrf.getParameterName() %>" value="<%= csrf.getToken() %>" />

     <label for="postId">Post ID</label>
   <input id="postId" name="postId" type="number" value="${job.postId}"  readonly>

    <label for="postProfile">Post Profile</label>
    <input type="text" id="postProfile" name="postProfile" value="${job.postProfile}" >

    <label for="postDescription">Post Description</label>
    <input type="text" id="postDescription" name="postDescription" value="${job.postDescription}" ></textarea>

    <label for="experience">Required Experience</label>
    <input type="text" id="experience" name="experience" value="${job.experience}">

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

    <button type="submit">Update</button>
</form>

</div>
</body>
</html>