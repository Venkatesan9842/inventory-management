<%@page import="java.sql.ResultSet"%>
<%@page import="Connection.DbConnection"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>FOOD WASTAGES MANAGEMENT</title>
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <meta content="" name="keywords">
  <meta content="" name="description">

  <!--/ Nav End /-->

  <!--/ Carousel Star /-->
  <div style="margin-top:15%;" class="container">
              <div class="row">
                  <div class="col-3"></div>
                <section class="stats-count py-lg-4 py-md-3 py-sm-3 py-3">
    <div class="container-fluid py-lg-5 py-md-4 py-sm-4 py-3">
        <%
            String requ=request.getParameter("product_id");
            DbConnection db1=new DbConnection();
            String query="update fake.add_product set sts='Approved' where product_id='"+requ+"'";
            int i=db1.update(query);
            if(i>0)
            {
                session.setAttribute("msg", "Approved..........Sucessfully");
                response.sendRedirect("product_approval.jsp");
            }
        %>
      <br>
      <br>
      <br>
      <br>
      <br>
    </div>
  </section>
              </div>
            </div>
  
</body>
</html>
