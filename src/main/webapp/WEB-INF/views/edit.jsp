<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<html>
<head>
    <title>Edit Booking</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <style>
        :root{
            --bg:#e0f7e9;
            --card:#c8e6c9;
            --accent:#43a047;
            --accent-dark:#2e7d32;
            --input-bg:#f1f8e9;
            --input-border:#a5d6a7;
        }
        html,body{height:100%;margin:0;padding:0;font-family:'Segoe UI',sans-serif;background:var(--bg);-webkit-font-smoothing:antialiased;-moz-osx-font-smoothing:grayscale;}
        .page-wrap{min-height:100vh;display:flex;align-items:center;justify-content:center;padding:20px;box-sizing:border-box;position:relative;}
        .form-box{z-index:3;background:var(--card);padding:28px;border-radius:12px;box-shadow:0 12px 24px rgba(0,0,0,0.18);width:92%;max-width:620px;box-sizing:border-box;}
        h2{margin:0 0 18px 0;color:#1b5e20;text-align:center;font-size:1.9em;}
        label{display:block;margin-top:12px;color:#2e7d32;font-size:0.98em;}
        input[type="text"], input[type="email"], input[type="date"], input[type="number"], select, textarea {
            width:100%;padding:8px;margin-top:6px;border-radius:8px;border:1px solid var(--input-border);background:var(--input-bg);box-sizing:border-box;font-size:0.95em;
        }
        textarea{min-height:80px;resize:vertical;}
        .row{display:flex;gap:12px;flex-wrap:wrap;}
        .col{flex:1;min-width:150px;}
        .form-box input[type="submit"]{margin-top:18px;background:var(--accent);color:#fff;padding:11px;border:none;border-radius:10px;cursor:pointer;width:100%;font-size:1em;}
        .form-box input[type="submit"]:hover{background:var(--accent-dark);}
        .cube{position:absolute;bottom:-80px;width:100px;height:100px;background:#66bb6a;animation:rise 12s linear infinite;opacity:0.45;z-index:1;border-radius:20px;pointer-events:none;}
        @keyframes rise{0%{transform:translateY(0) rotate(0deg);}100%{transform:translateY(-120vh) rotate(360deg);}}
        @media(max-width:480px){.form-box{padding:18px} h2{font-size:1.5em}}
    </style>
</head>
<body>
    <div class="page-wrap">
        <div class="form-box" role="form" aria-labelledby="editTitle">
            <h2 id="editTitle">Edit Your Booking</h2>

            <form action="${pageContext.request.contextPath}/update" method="post" novalidate>
                <!-- Identifiers -->
                <input type="hidden" name="id" value="<c:out value='${booking.id}'/>" />

                <label for="mode">Mode</label>
                <input id="mode" type="text" name="mode" value="<c:out value='${booking.mode}'/>" readonly />

                <div class="row">
                    <div class="col">
                        <label for="name">Name</label>
                        <input id="name" type="text" name="name" value="<c:out value='${booking.name}'/>" required />
                    </div>
                    <div class="col">
                        <label for="email">Email</label>
                        <input id="email" type="email" name="email" value="<c:out value='${booking.email}'/>" required />
                    </div>
                </div>

                <div class="row">
                    <div class="col">
                        <label for="phone">Phone (10-digit Indian)</label>
                        <input id="phone" type="text" name="phone"
                               value="<c:out value='${booking.phone}'/>"
                               maxlength="10" inputmode="numeric"
                               pattern="^[6-9]\d{9}$"
                               title="10-digit Indian phone number starting with 6-9"
                               oninput="this.value=this.value.replace(/\D/g,'').slice(0,10);" />
                    </div>

                    <div class="col">
                        <label for="presentLocation">Present Location</label>
                        <select id="presentLocation" name="presentLocation" required>
                            <option value="" disabled <c:if test="${empty booking.presentLocation}">selected</c:if>>Select your location</option>

                            <c:choose>
                                <c:when test="${fn:toLowerCase(booking.mode) == 'train'}">
                                    <option value="Delhi" <c:if test="${booking.presentLocation == 'Delhi'}">selected</c:if>>Delhi</option>
                                    <option value="Mumbai" <c:if test="${booking.presentLocation == 'Mumbai'}">selected</c:if>>Mumbai</option>
                                    <option value="Chennai" <c:if test="${booking.presentLocation == 'Chennai'}">selected</c:if>>Chennai</option>
                                    <option value="Kolkata" <c:if test="${booking.presentLocation == 'Kolkata'}">selected</c:if>>Kolkata</option>
                                    <option value="Jaipur" <c:if test="${booking.presentLocation == 'Jaipur'}">selected</c:if>>Jaipur</option>
                                    <option value="Hyderabad" <c:if test="${booking.presentLocation == 'Hyderabad'}">selected</c:if>>Hyderabad</option>
                                </c:when>
                                <c:when test="${fn:toLowerCase(booking.mode) == 'bus'}">
                                    <option value="Rajpura" <c:if test="${booking.presentLocation == 'Rajpura'}">selected</c:if>>Rajpura</option>
                                    <option value="Patiala" <c:if test="${booking.presentLocation == 'Patiala'}">selected</c:if>>Patiala</option>
                                    <option value="Ludhiana" <c:if test="${booking.presentLocation == 'Ludhiana'}">selected</c:if>>Ludhiana</option>
                                </c:when>
                                <c:when test="${fn:toLowerCase(booking.mode) == 'flight'}">
                                    <option value="Delhi Airport" <c:if test="${booking.presentLocation == 'Delhi Airport'}">selected</c:if>>Delhi Airport</option>
                                    <option value="Mumbai Airport" <c:if test="${booking.presentLocation == 'Mumbai Airport'}">selected</c:if>>Mumbai Airport</option>
                                    <option value="Bangalore Airport" <c:if test="${booking.presentLocation == 'Bangalore Airport'}">selected</c:if>>Bangalore Airport</option>
                                </c:when>
                                <c:otherwise>
                                    <option value="Other" <c:if test="${booking.presentLocation == 'Other'}">selected</c:if>>Other</option>
                                </c:otherwise>
                            </c:choose>
                        </select>
                    </div>
                </div>

                <label for="address">Address</label>
                <input id="address" type="text" name="address" value="<c:out value='${booking.address}'/>" />

                <div class="row">
                    <div class="col">
                        <label for="dob">DOB</label>
                        <input id="dob" type="date" name="dob" value="<c:out value='${booking.dob}'/>" />
                    </div>
                    <div class="col">
                        <label for="travelDate">Travel Date</label>
                        <input id="travelDate" type="date" name="travelDate" value="<c:out value='${booking.travelDate}'/>" min="<%= java.time.LocalDate.now() %>" />
                    </div>
                </div>

                <label for="destination">Destination</label>
                <select id="destination" name="destination" required>
                    <option value="" disabled <c:if test="${empty booking.destination}">selected</c:if>>Select destination</option>
                    <option value="Delhi" <c:if test="${booking.destination == 'Delhi'}">selected</c:if>>Delhi</option>
                    <option value="Mumbai" <c:if test="${booking.destination == 'Mumbai'}">selected</c:if>>Mumbai</option>
                    <option value="Chennai" <c:if test="${booking.destination == 'Chennai'}">selected</c:if>>Chennai</option>
                    <option value="Jaipur" <c:if test="${booking.destination == 'Jaipur'}">selected</c:if>>Jaipur</option>
                    <option value="Bangalore" <c:if test="${booking.destination == 'Bangalore'}">selected</c:if>>Bangalore</option>
                </select>

                <div class="row">
                    <div class="col">
                        <label for="fare">Fare (INR)</label>
                        <input id="fare" type="number" name="fare" step="0.01" min="0" value="<c:out value='${booking.fare}'/>" />
                    </div>
                    <div class="col">
                        <label for="notes">Notes</label>
                        <textarea id="notes" name="notes"><c:out value="${booking.notes}"/></textarea>
                    </div>
                </div>

                <label for="additionalNotes">Additional Notes</label>
                <textarea id="additionalNotes" name="additionalNotes"><c:out value="${booking.additionalNotes}"/></textarea>

                <!-- legacy field kept for compatibility -->
                <input type="hidden" name="notesLegacy" value="<c:out value='${booking.notes}'/>" />

                <input type="submit" value="Update" />
            </form>
        </div>
    </div>

    <script>
        (function(){
            const form = document.querySelector('form');
            if (!form) return;
            const presentLocation = document.getElementById('presentLocation');
            const destination = document.getElementById('destination');
            const phone = document.getElementById('phone');

            form.addEventListener('submit', function(e){
                if (presentLocation && !presentLocation.value) { presentLocation.focus(); e.preventDefault(); return; }
                if (destination && !destination.value) { destination.focus(); e.preventDefault(); return; }
                if (phone) {
                    const v = String(phone.value||'').trim();
                    if (v.length>0 && !/^[6-9]\d{9}$/.test(v)) {
                        alert('Enter a valid 10-digit Indian phone number starting with 6-9');
                        phone.focus(); e.preventDefault(); return;
                    }
                }
                // allow submit otherwise
            });
        })();

        // decorative cubes
        for (let i=0;i<20;i++){
            const cube=document.createElement('div'); cube.className='cube';
            const maxLeft=Math.max(window.innerWidth-120,0);
            cube.style.left=(Math.random()*maxLeft)+'px';
            cube.style.animationDuration=(6+Math.random()*6)+'s';
            cube.style.backgroundColor=`rgba(76,175,80,${0.25+Math.random()*0.5})`;
            document.body.appendChild(cube);
        }
    </script>
</body>
</html>
```