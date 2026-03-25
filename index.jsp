<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Unit Converter App</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background-color: #f0f7ff; 
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        h2 { margin-bottom: 20px; font-weight: bold; }

        /* The blue container with the thick black border from your image */
        .container { 
            background-color: #ebf5ff; 
            width: 80%;
            max-width: 800px;
            padding: 50px 20px; 
            border: 2px solid black; 
            border-radius: 50px; 
            text-align: center;
            box-sizing: border-box;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 18px;
            margin-bottom: 8px;
            font-weight: 500;
        }

        input, select { 
            padding: 10px; 
            width: 250px; 
            text-align: center;
            border: 1px solid #777;
            background-color: white;
            font-size: 16px;
        }

        /* The Convert Button - Styled to match your screenshot */
        .convert-btn { 
            margin-top: 15px;
            padding: 10px 30px;
            cursor: pointer;
            background-color: #f8f8f8; /* Light gray */
            border: 1px solid #777;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
        }
        
        .convert-btn:hover {
            background-color: #e8e8e8;
        }

        .result-box {
            margin-top: 30px;
            padding: 15px;
            font-size: 24px;
            color: #2c3e50;
        }

        .error { color: red; margin-top: 20px; font-weight: bold; }
    </style>
</head>
<body>

    <h2>Unit Converter App</h2>

    <div class="container">
        <form action="" method="GET">
            <div class="form-group">
                <label>Enter Value</label>
                <input type="number" step="any" name="value" placeholder="e.g. 100" 
                       value="<%= request.getParameter("value") != null ? request.getParameter("value") : "" %>">
            </div>

            <div class="form-group">
                <label>Select Conversion Type</label>
                <select name="type">
                    <option value="time" <%= "time".equals(request.getParameter("type")) ? "selected" : "" %>>Time</option>
                    <option value="distance" <%= "distance".equals(request.getParameter("type")) ? "selected" : "" %>>Distance</option>
                    <option value="speed" <%= "speed".equals(request.getParameter("type")) ? "selected" : "" %>>Speed</option>
                </select>
            </div>

            <div class="form-group">
                <label>From Unit</label>
                <select name="fromUnit">
                    <option value="Seconds" <%= "Seconds".equals(request.getParameter("fromUnit")) ? "selected" : "" %>>Seconds</option>
                    <option value="Minutes" <%= "Minutes".equals(request.getParameter("fromUnit")) ? "selected" : "" %>>Minutes</option>
                    <option value="Hours" <%= "Hours".equals(request.getParameter("fromUnit")) ? "selected" : "" %>>Hours</option>
                    <option value="Kilometers" <%= "Kilometers".equals(request.getParameter("fromUnit")) ? "selected" : "" %>>Kilometers</option>
                    <option value="Miles" <%= "Miles".equals(request.getParameter("fromUnit")) ? "selected" : "" %>>Miles</option>
                </select>
            </div>

            <div class="form-group">
                <label>To Unit</label>
                <select name="toUnit">
                    <option value="Seconds" <%= "Seconds".equals(request.getParameter("toUnit")) ? "selected" : "" %>>Seconds</option>
                    <option value="Minutes" <%= "Minutes".equals(request.getParameter("toUnit")) ? "selected" : "" %>>Minutes</option>
                    <option value="Hours" <%= "Hours".equals(request.getParameter("toUnit")) ? "selected" : "" %>>Hours</option>
                    <option value="Kilometers" <%= "Kilometers".equals(request.getParameter("toUnit")) ? "selected" : "" %>>Kilometers</option>
                    <option value="Miles" <%= "Miles".equals(request.getParameter("toUnit")) ? "selected" : "" %>>Miles</option>
                </select>
            </div>

            <button type="submit" class="convert-btn">Convert</button>
        </form>

        <%
            String valRaw = request.getParameter("value");
            
            // Logic starts only if the button was clicked (valRaw exists)
            if (valRaw != null) {
                if (valRaw.trim().isEmpty()) {
                    out.println("<div class='error'>Please enter a number!</div>");
                } else {
                    try {
                        double value = Double.parseDouble(valRaw);
                        String type = request.getParameter("type");
                        String from = request.getParameter("fromUnit");
                        String to = request.getParameter("toUnit");
                        double result = value;

                        if ("time".equals(type)) {
                            if (from.equals("Seconds") && to.equals("Minutes")) result = value / 60;
                            else if (from.equals("Minutes") && to.equals("Seconds")) result = value * 60;
                            else if (from.equals("Hours") && to.equals("Minutes")) result = value * 60;
                            else if (from.equals("Minutes") && to.equals("Hours")) result = value / 60;
                        } else if ("distance".equals(type)) {
                            if (from.equals("Kilometers") && to.equals("Miles")) result = value * 0.621371;
                            else if (from.equals("Miles") && to.equals("Kilometers")) result = value / 0.621371;
                        }
        %>
                        <div class="result-box">
                            <strong>Result:</strong> <%= value %> <%= from %> = 
                            <span style="color: #27ae60;"><%= String.format("%.2f", result) %> <%= to %></span>
                        </div>
        <%
                    } catch (NumberFormatException e) {
                        out.println("<div class='error'>Invalid number format.</div>");
                    }
                }
            }
        %>
    </div>

</body>
</html>