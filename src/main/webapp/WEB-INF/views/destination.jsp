<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Select Destination</title>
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

        html,body {
            height: 100%;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background: var(--bg);
            overflow-x: hidden;
            -webkit-font-smoothing:antialiased;
            -moz-osx-font-smoothing:grayscale;
        }

        /* Centering wrapper so the form fits nicely on all viewports */
        .page-wrap {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            box-sizing: border-box;
            position: relative;
        }

        .form-box {
            position: relative;
            z-index: 3;
            background-color: var(--card);
            padding: 28px;
            border-radius: 12px;
            box-shadow: 0 12px 24px rgba(0,0,0,0.18);
            text-align: left;
            width: 92%;
            max-width: 440px;
            box-sizing: border-box;
        }

        .form-box h2 {
            text-align: center;
            margin: 0 0 18px 0;
            font-size: 1.9em;
            color: #1b5e20;
        }

        .form-box label {
            display: block;
            margin-top: 14px;
            font-size: 1em;
            color: #2e7d32;
        }

        .form-box select,
        .form-box input[type="text"],
        .form-box input[type="email"],
        .form-box input[type="date"] {
            width: 100%;
            padding: 8px;
            margin-top: 6px;
            font-size: 0.95em;
            border-radius: 8px;
            border: 1px solid var(--input-border);
            background-color: var(--input-bg);
            box-sizing: border-box;
        }

        .form-box input[type="submit"] {
            margin-top: 18px;
            background-color: var(--accent);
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
            background-color: var(--accent-dark);
        }

        /* Animated decorative cubes */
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
            pointer-events: none; /* important so cubes don't block form interaction */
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
    <div class="page-wrap">
        <div class="form-box" role="form" aria-labelledby="titleDest">
            <h2 id="titleDest">Select Your Destination</h2>

            <form action="/summary" method="post">
                <!-- preserved values from previous steps -->
                <input type="hidden" name="mode" value="${mode}" />
                <input type="hidden" name="name" value="${name}" />
                <input type="hidden" name="email" value="${email}" />
                <input type="hidden" name="phone" value="${phone}" />
                <input type="hidden" name="address" value="${address}" />
                <input type="hidden" name="dob" value="${dob}" />
                <input type="hidden" name="presentLocation" value="${presentLocation}" />
                <input type="hidden" name="travelDate" value="${travelDate}" />

                <label for="destination">Destination</label>
                <select id="destination" name="destination" required>
                    <option value="" disabled selected>Select destination</option>
                    <option value="Delhi">Delhi</option>
                    <option value="Mumbai">Mumbai</option>
                    <option value="Chennai">Chennai</option>
                </select>

                <input type="submit" value="Next" />
            </form>
        </div>
    </div>

    <script>
        // create decorative cubes without blocking form interaction
        for (let i = 0; i < 20; i++) {
            const cube = document.createElement('div');
            cube.className = 'cube';
            // ensure the cube stays fully inside the viewport horizontally
            const maxLeft = Math.max(window.innerWidth - 120, 0);
            cube.style.left = (Math.random() * maxLeft) + 'px';
            cube.style.animationDuration = (6 + Math.random() * 6) + 's';
            cube.style.backgroundColor = `rgba(76, 175, 80, ${0.25 + Math.random() * 0.5})`;
            document.body.appendChild(cube);
        }

        // Small guard: some browsers preserve the placeholder as selected and allow submission with empty value.
        // This ensures user must pick a real destination before submitting.
        (function(){
            const form = document.querySelector('form');
            const sel = document.getElementById('destination');
            form.addEventListener('submit', function(e){
                if(!sel.value){
                    sel.focus();
                    e.preventDefault();
                }
            });
        })();
    </script>
</body>
</html>
