<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Process Form</title>

        <style>
          body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 0;
          }

          nav {
            background-color: #2c3e50;
            padding: 1rem 2rem;
          }

          nav ul {
            list-style: none;
            display: flex;
             justify-content: space-between;
             align-items: center;

            margin: 0;
            padding: 0;
          }

          nav ul li a {
            color: #ecf0f1;
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s ease;
          }

          nav ul li a:hover {
            color: #1abc9c;
          }

          #data {
          word-wrap:break-word;
                     white-space:normal;
                     overflow-wrap:break-word;
                     hyphens:manual;
            max-width: 600px;
            margin: 3rem auto;
            padding: 2rem;
            background-color: #ffffff;
            border-radius: 16px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            border-left: 8px solid #3498db;
          }

          #data h2 {
            margin-top: 0;
            color: #2c3e50;
            font-size: 1.8rem;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 0.5rem;
          }

          #data p {
            margin: 1rem 0;
            font-size: 1rem;
            color: #34495e;
          }

           #data:hover{
                  background-color:#c5f9f5;
                  transform:translateY(-10px);
                  box-shadow:0 10px 40px rgba(255, 255, 255, 0.2);
                  }

          #data strong {
            color: #2980b9;
          }
        </style>

</head>
<body>
      <nav>

            <ul>
                <li><a href="/home">Home</a></li>
                <li><a href="/showData">All Jobs</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </nav>

        <div id="data">
    <h2>Submitted User Details: </h2>
    <p><strong>Post_ID::</strong>${user.postId}</p>
    <p><strong>Post_profile::</strong>${user.postProfile}</p>
    <p><strong>Post_description::</strong>${user.postDescription}</p>
    <p><strong>Experience::</strong>${user.experience}</p>
    <p><strong>Skills_required::</strong>${user.techStack}</p>

        </div>

</body>
</html>