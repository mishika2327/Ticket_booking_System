<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Summary</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <style>
        :root{
            --bg:#e0f7e9;
            --card:#c8e6c9;
            --accent:#43a047;
            --accent-dark:#2e7d32;
            --text:#2e7d32;
            --muted:#1b5e20;
            --input-bg:#f1f8e9;
            --input-border:#a5d6a7;
        }

        html,body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: var(--bg);
            -webkit-font-smoothing:antialiased;
            -moz-osx-font-smoothing:grayscale;
        }

        .page-wrap {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            box-sizing: border-box;
            position: relative;
        }

        .summary-box {
            position: relative;
            z-index: 3;
            background-color: var(--card);
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 12px 24px rgba(0,0,0,0.18);
            text-align: left;
            width: 92%;
            max-width: 520px;
            box-sizing: border-box;
        }

        .summary-box h2 {
            text-align: center;
            margin: 0 0 18px 0;
            font-size: 1.9em;
            color: var(--muted);
        }

        .summary-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px 20px;
            align-items: start;
            margin-top: 8px;
        }

        .summary-item {
            display: flex;
            flex-direction: column;
        }

        .summary-item .label {
            font-weight: 600;
            color: #185a23;
            font-size: 0.95em;
            margin-bottom: 6px;
        }

        .summary-item .value {
            color: var(--text);
            font-size: 0.98em;
            word-break: break-word;
        }

        .summary-box form {
            margin-top: 20px;
        }

        .summary-box input[type="submit"] {
            margin-top: 8px;
            background-color: var(--accent);
            color: white;
            padding: 11px;
            font-size: 1em;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.25s ease;
            display: block;
            width: 100%;
        }

        .summary-box input[type="submit"]:hover {
            background-color: var(--accent-dark);
        }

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
            pointer-events: none;
        }

        @keyframes rise {
            0% { transform: translateY(0) rotate(0deg); }
            100% { transform: translateY(-120vh) rotate(360deg); }
        }

        @media (max-width: 640px) {
            .summary-grid {
                grid-template-columns: 1fr;
            }
            .summary-box { padding: 20px; }
            .summary-box h2 { font-size: 1.5em; }
        }
    </style>
</head>
<body>
    <div class="page-wrap">
        <div class="summary-box" role="region" aria-labelledby="summaryTitle">
            <h2 id="summaryTitle">Review Your Booking Details</h2>

            <div class="summary-grid">
                <div class="summary-item">
                    <div class="label">Booking ID</div>
                    <div class="value"><c:out value="${id}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Mode</div>
                    <div class="value"><c:out value="${mode}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Name</div>
                    <div class="value"><c:out value="${name}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Email</div>
                    <div class="value"><c:out value="${email}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Phone</div>
                    <div class="value"><c:out value="${phone}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Present Location</div>
                    <div class="value"><c:out value="${presentLocation}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Address</div>
                    <div class="value"><c:out value="${address}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Date of Birth</div>
                    <div class="value"><c:out value="${dob}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Travel Date</div>
                    <div class="value"><c:out value="${travelDate}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Destination</div>
                    <div class="value"><c:out value="${destination}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Fare</div>
                    <div class="value">₹ <c:out value="${fare}" /></div>
                </div>

                <div class="summary-item">
                    <div class="label">Notes</div>
                    <div class="value"><c:out value="${notes}" /></div>
                </div>
            </div>

            <!-- Form action uses context path; minimal client-side checks only -->
            <form action="${pageContext.request.contextPath}/submit" method="post" aria-label="Confirm booking">
                <input type="hidden" name="id" value="${id}" />
                <input type="hidden" name="mode" value="${mode}" />
                <input type="hidden" name="name" value="${name}" />
                <input type="hidden" name="email" value="${email}" />
                <input type="hidden" name="phone" value="${phone}" />
                <input type="hidden" name="presentLocation" value="${presentLocation}" />
                <input type="hidden" name="address" value="${address}" />
                <input type="hidden" name="dob" value="${dob}" />
                <input type="hidden" name="travelDate" value="${travelDate}" />
                <input type="hidden" name="destination" value="${destination}" />
                <input type="hidden" name="fare" value="${fare}" />
                <input type="hidden" name="notes" value="${notes}" />

                <input type="submit" value="Confirm and Submit" />
            </form>
        </div>
    </div>

    <script>
        // decorative cubes that won't block interaction
        for (let i = 0; i < 20; i++) {
            const cube = document.createElement('div');
            cube.className = 'cube';
            const maxLeft = Math.max(window.innerWidth - 120, 0);
            cube.style.left = (Math.random() * maxLeft) + 'px';
            cube.style.animationDuration = (6 + Math.random() * 6) + 's';
            cube.style.backgroundColor = `rgba(76, 175, 80, ${0.25 + Math.random() * 0.5})`;
            document.body.appendChild(cube);
        }

        // Non-blocking phone format check: alerts only if phone exists and is invalid; otherwise allows submit
        (function(){
            const form = document.querySelector('form[method="post"]');
            if (!form) return;
            form.addEventListener('submit', function(e){
                const phoneInput = form.querySelector('input[name="phone"]');
                if (phoneInput) {
                    const phoneVal = String(phoneInput.value || '').trim();
                    if (phoneVal.length > 0) {
                        const re = /^[6-9]\d{9}$/;
                        if (!re.test(phoneVal)) {
                            alert('Enter a valid 10-digit Indian phone number starting with 6,7,8 or 9');
                            phoneInput.focus();
                            e.preventDefault(); // prevent submit only when phone present but invalid
                            return;
                        }
                    }
                }
                // otherwise allow submission to proceed
            });
        })();
    </script>
</body>
</html>
