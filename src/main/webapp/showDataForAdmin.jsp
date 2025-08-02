<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page
import="com.springfirst.springBootWeb1.model.jobData,
       java.util.*,
       org.springframework.ui.Model,
       org.springframework.security.web.csrf.CsrfToken" %>




<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=<>, initial-scale=1.0">
    <title>Document</title>
    <style>
          * {
           margin: 0;
           padding: 0;
           box-sizing: border-box;
           font-family: Arial, sans-serif;

             }

             body{
                background-color:lightblue;
             }

          nav {

                        background-color: grey;
                        padding: 15px 30px;
                        padding-left:2vw;

                    }
                    nav ul{
                        display: flex;
                        justify-content:center;
                        align-items: center;
                        gap:100px;

                    }
                    nav ul li{
                        font-size: 3vw;
                        color:wheat;
                    }



                    nav ul li a {
                        text-decoration: none;
                        color:black;
                        font-weight: bold;
                        font-size: 2.5vw;
                    }

                #searchInput{
                width:50%;
                padding:8px;
                text-align:left;
                }

               .data p strong{
               color:black;

               }
               .data:hover{
               background-color:#2a2a2a;
               transform:translateY(-7px);
               box-shadow:0 10px 40px rgba(255, 255, 255, 0.2);
               }




        .users {

              display: flex;
              justify-content: center;
               flex-direction: row;
              width:100%;
              flex-wrap: wrap;
              gap: 5vw;
              margin-top:3.5vw;
        }

        .data {
             font-size: 1.5vw;
              font-weight:100;
             width:30vw;
             min-height:7vw;
             text-align: center;
             line-height:20px;



            word-wrap:break-word;
            white-space:normal;
             overflow-wrap:break-word;
             hyphens:manual;
            width: 300px;
            background-color: #f9f9f9;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 20px;
            font-family: Arial, sans-serif;
        }

        .data h2 {
            font-size: 20px;
            color: black;
            margin-bottom: 10px;
        }

        .data p {
            margin: 5px 0;
            color: grey;
            font-size: 14px;
        }

        .data strong {
            color: black;
        }

        .buttons {
            margin-top: 15px;
        }

        .buttons form {
            display: inline-block;
            margin-right: 10px;
        }

        .buttons button {
            padding: 6px 12px;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .delete {
            background-color: #e74c3c;
            color: white;
        }

        .update {
            background-color: grey;
            color: white;
        }

        .apply {
            background-color: grey;
            color: white;
        }

        .buttons button:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <nav>

        <ul>
            <li><a href="/home">Home</a></li>
            <li><a href="#">Contact</a></li>
        </ul>
    </nav>


   <div style="text-align: center; margin-top:15px;">
     <input type="text" id="searchInput" placeholder="search jobs" >
     </div>



 <div class="users">

    <%

   List<jobData> jobs=(List<jobData>)request.getAttribute("jobPosts");


     CsrfToken csrf = (CsrfToken) request.getAttribute("_csrf");


    if(jobs!=null){
    for(jobData job:jobs){

     %>

    <div class="data">
        <h2><strong>Post_ID::</strong><%=  job.getPostId()  %></h2>
        <p><strong>Post_profile::</strong><%=  job.getPostProfile()  %></p>
        <p><strong>Post_description::</strong><%=  job.getPostDescription()  %></p>
         <p><strong>Experience::</strong><%=  job.getExperience()  %></p>
          <p><strong>Skills_required::</strong><%=  job.gettechStack()  %></p>

          <form action="/delete/<%= job.getPostId() %>" method="post">
          <input type="hidden" name="<%= csrf.getParameterName() %>" value="<%= csrf.getToken() %>" />
          <button class="delete" type="submit">delete</button>
          </form>


           <button class="apply"  onclick="applyNow('<%=  job.getPostId()  %>')">apply</button>
            <button class="update" onclick="updateNow('<%=  job.getPostId()  %>')">update</button>
      </div>
        <%
        }}
        %>

 </div>





    <script>
    function applyNow(jobId){
     window.location.href='<%= request.getContextPath() %>/apply?id='+jobId;
    }
     function updateNow(jobId){
         window.location.href='<%= request.getContextPath() %>/edit?id='+jobId;
        }

        document.getElementById('searchInput').addEventListener('keyup',function(){
        let keyword=this.value.toLowerCase();
        let cards =document.querySelectorAll('.data');

        cards.forEach(function (card){
        let text= card.innerText.toLowerCase();
        card.style.display= text.includes(keyword) ? '':'none';
        });
        });
     </script>
</body>
</html>