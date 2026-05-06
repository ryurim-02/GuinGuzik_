<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>수신함</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<style type="text/css">
   .card{
      border-radius: 10px;
   }
   .nav-tabs .nav-link.active{
      background-color: #0d6efd;
      color: white;
      border: none;
   }
   .nav-tabs .nav-link{
      color: #555;
   }
</style>
</head>
<body>
   <div class="container mt-5"></div>
      <div class="row justify-content-center">
         <div class="col-md-6">
            <ul class="nav nav-tabs">
               <li class="nav-item">
                  <button class="nav-link active">알림함</button>
               </li>
               <li class="nav-item">
                  <button class="nav-link">대화</button>
               </li>
            </ul>
            <div class="p3 bg-light border rounded-bottom">
               <div class="card mb-3 shadow-sm">
                  <div class="card-body d-flex justify-content-between align-items-center">

                     <div class="d-flex align-items-center">
                        <div class="me-3">
                        알림1!
                        </div>
                        <div>
                           <div class="fw-bold text-muted small">채팅</div>
                           <div>아무개님이 지원 신청 하였습니다.</div>
                        </div>
                     </div>

                  <button class="btn btn-primary btn-sm">확인</button>
               </div>
            </div>
            
            <div class="card mb-3 shadow-sm">
               <div class="card-body d-flex justify-content-between align-items-center">
               
                  <div class="d-flex align-items-center">
                     <div class="me-3">
                     시스템1!
                     </div>
                     <div>
                        <div class="fw-bold text-muted small">시스템</div>
                        <div>"공고" 공고가 반려되었습니다.</div>
                     </div>
                  </div>
                  
                  <button class="btn btn-primary btn-sm">확인</button>
                  
               </div>
            </div>

         </div>
      </div>
   </div>
   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"></script>
</body>
</html>