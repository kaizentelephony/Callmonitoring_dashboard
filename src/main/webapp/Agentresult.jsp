<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html>
<head>
    <title>Result</title>
    <!-- Include SweetAlert CSS & JS -->
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
</head>
<body>

    <!-- Your page content -->

    <!-- Show SweetAlert if there's a success/error message -->
    <c:if test="${not empty successMessage}">
        <script>
            swal("Success!", "${successMessage}", "success")
                .then(() => {
                    // Redirect to another page after success
                    window.location.href = "newagent.jsp"; 
                });
        </script>
    </c:if>



</body>
</html>