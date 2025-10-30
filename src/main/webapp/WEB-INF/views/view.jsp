<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>View Booking</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <style>
        :root{
            --bg:#e0f7e9;
            --card:#c8e6c9;
            --accent:#43a047;
            --accent-dark:#2e7d32;
            --text:#2e7d32;
            --muted:#1b5e20;
        }

        html,body{
            height:100%;
            margin:0;
            padding:0;
            font-family:'Segoe UI',sans-serif;
            background:var(--bg);
        }

        .page-wrap{
            min-height:100vh;
            display:flex;
            align-items:center;
            justify-content:center;
            padding:20px;
            box-sizing:border-box;
            position:relative;
        }

        .view-box{
            position:relative;
            z-index:3;
            background-color:var(--card);
            padding:28px;
            border-radius:12px;
            box-shadow:0 12px 24px rgba(0,0,0,0.18);
            width:92%;
            max-width:640px;
            box-sizing:border-box;
            text-align:left;
        }

        .view-box h2{
            text-align:center;
            margin:0 0 18px 0;
            font-size:1.9em;
            color:var(--muted);
        }

        .details {
            display:grid;
            grid-template-columns: 1fr 1fr;
            gap:10px 20px;
            color:var(--text);
            margin-top:12px;
        }

        .detail {
            display:flex;
            flex-direction:column;
        }

        .label {
            font-weight:600;
            color:#185a23;
            margin-bottom:6px;
            font-size:0.95em;
        }

        .value {
            font-size:0.98em;
            word-break:break-word;
        }

        .full-row { grid-column: 1 / -1; }

        .actions {
            margin-top:18px;
            display:flex;
            gap:12px;
        }

        .actions a{
            flex:1;
            text-align:center;
            text-decoration:none;
            color:#fff;
            background:var(--accent);
            padding:10px;
            border-radius:8px;
            font-weight:600;
        }

        .actions a.secondary { background:#6aa965; }

        .actions a:hover { background:var(--accent-dark); }

        .cube{
            position:absolute;
            bottom:-80px;
            width:100px;
            height:100px;
            background:#66bb6a;
            animation:rise 12s linear infinite;
            opacity:0.45;
            z-index:1;
            border-radius:20px;
            pointer-events:none;
        }

        @keyframes rise{
            0%{transform:translateY(0) rotate(0deg);}
            100%{transform:translateY(-120vh) rotate(360deg);}
        }

        @media(max-width:640px){
            .details{grid-template-columns:1fr;}
            .view-box{padding:20px;}
            .view-box h2{font-size:1.5em;}
        }
    </style>
</head>
<body>
    <div class="page-wrap">
        <div class="view-box" role="region" aria-labelledby="viewTitle">
            <h2 id="viewTitle">Your Booking Details</h2>

            <c:choose>
                <c:when test="${not empty booking}">
                    <div class="details">
                        <div class="detail"><div class="label">Booking ID</div><div class="value"><c:out value="${booking.id}" /></div></div>
                        <div class="detail"><div class="label">Mode</div><div class="value"><c:out value="${booking.mode}" /></div></div>

                        <div class="detail"><div class="label">Name</div><div class="value"><c:out value="${booking.name}" /></div></div>
                        <div class="detail"><div class="label">Email</div><div class="value"><c:out value="${booking.email}" /></div></div>

                        <div class="detail"><div class="label">Phone</div><div class="value"><c:out value="${booking.phone}" /></div></div>
                        <div class="detail"><div class="label">Present Location</div><div class="value"><c:out value="${booking.presentLocation}" /></div></div>

                        <div class="detail"><div class="label">Address</div><div class="value"><c:out value="${booking.address}" /></div></div>
                        <div class="detail"><div class="label">Date of Birth</div><div class="value"><c:out value="${booking.dob}" /></div></div>

                        <div class="detail"><div class="label">Travel Date</div><div class="value"><c:out value="${booking.travelDate}" /></div></div>
                        <div class="detail"><div class="label">Destination</div><div class="value"><c:out value="${booking.destination}" /></div></div>

                        <div class="detail"><div class="label">Fare (INR)</div><div class="value">₹ <c:out value="${booking.fare}" /></div></div>
                        <div class="detail"><div class="label">Notes</div><div class="value"><c:out value="${booking.notes}" /></div></div>

                        <div class="detail full-row"><div class="label">Additional Notes</div><div class="value"><c:out value="${booking.additionalNotes}" /></div></div>
                    </div>

                    <div class="actions">
                        <a href="${pageContext.request.contextPath}/edit?id=${booking.id}">Edit Booking</a>
                        <a class="secondary" href="${pageContext.request.contextPath}/">Home</a>
                    </div>
                </c:when>

                <c:otherwise>
                    <p style="text-align:center;color:#2e7d32;font-size:1em;margin-top:12px;">No booking found to display.</p>
                    <div class="actions">
                        <a class="secondary" href="${pageContext.request.contextPath}/">Home</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script>
        // decorative cubes (pointer-events:none so they don't block UI)
        (function(){
            for (var i = 0; i < 20; i++) {
                var cube = document.createElement('div');
                cube.className = 'cube';
                var maxLeft = Math.max(window.innerWidth - 120, 0);
                cube.style.left = (Math.random() * maxLeft) + 'px';
                cube.style.animationDuration = (6 + Math.random() * 6) + 's';
                cube.style.backgroundColor = 'rgba(76, 175, 80, ' + (0.25 + Math.random() * 0.5) + ')';
                document.body.appendChild(cube);
            }
        })();
    </script>
</body>
</html>
```