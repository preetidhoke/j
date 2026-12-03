<html>
<body>

<h2>Numbers from 1 to 10</h2>

<%
    for(int i = 1; i <= 10; i++)
    {
        out.println(i + "<br>");
    }
%>

</body>
</html>
<html>
<body>

<h2>Sum and Average</h2>

<form method="post">

    Enter First Number:
    <input type="text" name="n1"><br><br>

    Enter Second Number:
    <input type="text" name="n2"><br><br>

    Enter Third Number:
    <input type="text" name="n3"><br><br>

    <input type="submit" value="Calculate">

</form>

<%
    if(request.getParameter("n1") != null)
    {
        int a = Integer.parseInt(request.getParameter("n1"));
        int b = Integer.parseInt(request.getParameter("n2"));
        int c = Integer.parseInt(request.getParameter("n3"));

        int sum = a + b + c;
        double avg = sum / 3.0;
%>

<h3>Sum = <%= sum %></h3>
<h3>Average = <%= avg %></h3>

<%
    }
%>

</body>
</html>

<html>
<body>

<h2>Multiplication Table</h2>

<form method="post">

    Enter a Number:
    <input type="text" name="num">

    <input type="submit" value="Display">

</form>

<%
    if(request.getParameter("num") != null)
    {
        int n = Integer.parseInt(request.getParameter("num"));

        for(int i = 1; i <= 10; i++)
        {
            out.println(n + " x " + i + " = " + (n * i) + "<br>");
        }
    }
%>

</body>
</html>

<html>
<body>

<h2>Find Largest Number</h2>

<form method="post">

    Enter First Number:
    <input type="text" name="n1"><br><br>

    Enter Second Number:
    <input type="text" name="n2"><br><br>

    Enter Third Number:
    <input type="text" name="n3"><br><br>

    <input type="submit" value="Find Largest">

</form>

<%
    if(request.getParameter("n1") != null)
    {
        int a = Integer.parseInt(request.getParameter("n1"));
        int b = Integer.parseInt(request.getParameter("n2"));
        int c = Integer.parseInt(request.getParameter("n3"));

        int max;

        if(a >= b && a >= c)
        {
            max = a;
        }
        else if(b >= a && b >= c)
        {
            max = b;
        }
        else
        {
            max = c;
        }
%>

<h3>Largest Number = <%= max %></h3>

<%
    }
%>

</body>
</html>

<html>
<body>

<h2>Factorial Calculator</h2>

<form method="post">

    Enter a Number:
    <input type="text" name="num">

    <input type="submit" value="Calculate">

</form>

<%
    if(request.getParameter("num") != null)
    {
        int n = Integer.parseInt(request.getParameter("num"));

        long fact = 1;

        for(int i = 1; i <= n; i++)
        {
            fact = fact * i;
        }
%>

<h3>Factorial = <%= fact %></h3>

<%
    }
%>

</body>
</html>

<html>
<body>

<h2>Browser Information</h2>

<%
    String browser = request.getHeader("User-Agent");

    String method = request.getMethod();

    String ip = request.getRemoteAddr();
%>

<p>Browser Information: <%= browser %></p>

<p>Request Method: <%= method %></p>

<p>Client IP Address: <%= ip %></p>

</body>
</html>
  <html>
<body>

<h2>Display Numbers Using Sleep</h2>

<form method="post">

    Enter Starting Number:
    <input type="text" name="x"><br><br>

    Enter Ending Number:
    <input type="text" name="y"><br><br>

    <input type="submit" value="Display">

</form>

<%
    if(request.getParameter("x") != null)
    {
        int x = Integer.parseInt(request.getParameter("x"));
        int y = Integer.parseInt(request.getParameter("y"));

        for(int i = x; i <= y; i++)
        {
            out.println(i + "<br>");
            out.flush();

            Thread.sleep(1000);
        }
    }
%>

</body>
</html>
