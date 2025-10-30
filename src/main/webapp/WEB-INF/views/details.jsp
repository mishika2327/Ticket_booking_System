<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>Enter Details</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #e0f7e9;
            overflow-x: hidden;
            position: relative;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .form-box {
            position: relative;
            z-index: 3;
            background-color: #c8e6c9;
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.18);
            text-align: left;
            width: 92%;
            max-width: 420px;
            margin: 16px;
        }

        .form-box h2 {
            text-align: center;
            margin-bottom: 18px;
            font-size: 1.9em;
            color: #1b5e20;
        }

        .form-box label {
            display: block;
            margin-top: 14px;
            font-size: 1em;
            color: #2e7d32;
        }

        .form-box input[type="text"],
        .form-box input[type="email"],
        .form-box input[type="date"],
        .form-box select {
            width: 100%;
            padding: 8px;
            font-size: 0.95em;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #a5d6a7;
            background-color: #f1f8e9;
            box-sizing: border-box;
        }

        .form-box input[type="submit"] {
            margin-top: 18px;
            background-color: #43a047;
            color: white;
            padding: 11px;
            font-size: 1em;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.25s ease;
            width: 100%;
        }

        .form-box input[type="submit"]:hover {
            background-color: #2e7d32;
        }

        /* Animated cubes */
        .cube {
            position: absolute;
            bottom: -80px;
            width: 100px;
            height: 100px;
            background: #66bb6a;
            animation: rise 12s linear infinite;
            opacity: 0.45;
            z-index: 1;
            border-radius: 20px;
            pointer-events: none; /* prevent blocking form interaction */
        }

        @keyframes rise {
            0% { transform: translateY(0) rotate(0deg); }
            100% { transform: translateY(-120vh) rotate(360deg); }
        }

        @media (max-width: 480px) {
            .form-box { padding: 18px; }
            .form-box h2 { font-size: 1.5em; }
        }
    </style>
</head>
<body>

    <div class="form-box" role="form" aria-labelledby="formTitle">
        <h2 id="formTitle">Enter Your Details for <c:out value="${mode}" /></h2>

        <form action="/destination" method="post" novalidate>
            <input type="hidden" name="mode" value="${mode}" />

            <label for="name">Name</label>
            <input id="name" type="text" name="name" required />

            <label for="email">Email</label>
            <input id="email" type="email" name="email" required />

            <label for="phone">Phone (10-digit Indian)</label>
            <input id="phone"
                   type="text"
                   name="phone"
                   required
                   maxlength="10"
                   inputmode="numeric"
                   pattern="^[6-9]\\d{9}$"
                   title="Enter a valid 10-digit Indian phone number starting with 6,7,8 or 9"
                   oninput="this.value = this.value.replace(/\D/g,'').slice(0,10);" />

            <label for="address">Address</label>
            <input id="address" type="text" name="address" required />

            <label for="dob">Date of Birth</label>
            <input id="dob" type="date" name="dob" required />

            <label for="presentLocation">Present Location</label>
            <select id="presentLocation" name="presentLocation" required>
                <option value="" disabled selected>Select your location</option>

                <c:choose>
                    <c:when test="${fn:toLowerCase(mode) == 'train'}">
                        <option value="Delhi">Delhi</option>
                        <option value="Mumbai">Mumbai</option>
                        <option value="Chennai">Chennai</option>
                        <option value="Kolkata">Kolkata</option>
                        <option value="Jaipur">Jaipur</option>
                        <option value="Hyderabad">Hyderabad</option>
                    </c:when>
                    <c:when test="${fn:toLowerCase(mode) == 'bus'}">
                        <option value="Rajpura">Rajpura</option>
                        <option value="Patiala">Patiala</option>
                        <option value="Ludhiana">Ludhiana</option>
                    </c:when>
                    <c:when test="${fn:toLowerCase(mode) == 'flight'}">
                        <option value="Delhi Airport">Delhi Airport</option>
                        <option value="Mumbai Airport">Mumbai Airport</option>
                        <option value="Bangalore Airport">Bangalore Airport</option>
						<option value="Bangalore Airport">Chandigarh Airport</option>
						<option value="Bangalore Airport">Hyderabad Airport</option>
                    </c:when>
                    <c:otherwise>
                        <option value="Other">Other</option>
                    </c:otherwise>
                </c:choose>
            </select>

            <label for="travelDate">Travel Date</label>
            <input id="travelDate"
                   type="date"
                   name="travelDate"
                   required
                   min="<%= java.time.LocalDate.now() %>" />

            <input type="submit" value="Next" />
        </form>
    </div>

    <script>
        // Ensure placeholder option is not selectable after user opens the list in some browsers
        (function() {
            const sel = document.getElementById('presentLocation');
            if (sel) {
                sel.addEventListener('change', function() {
                    // if the placeholder is still selected, clear it
                    if (this.value === '') {
                        this.selectedIndex = 0;
                    }
                });
            }
        })();

        // Animated cubes (pointer-events: none on cubes prevents blocking)
        for (let i = 0; i < 20; i++) {
            const cube = document.createElement('div');
            cube.className = 'cube';
            cube.style.left = Math.random() * (window.innerWidth - 100) + 'px';
            cube.style.animationDuration = (6 + Math.random() * 6) + 's';
            cube.style.backgroundColor = `rgba(76, 175, 80, ${0.25 + Math.random()*0.5})`;
            document.body.appendChild(cube);
        }
    </script>

</body>
</html>
