<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>3D Form with Icons</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Arial', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f0f0f0;
        }

        .form-container {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            width: 90%;
            max-width: 500px;
            transform: perspective(1000px);
            transition: transform 0.3s ease;
        }

        .form-container:hover {
            transform: perspective(1000px) rotateX(2deg) translateY(-5px);
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
            transition: transform 0.3s ease;
        }

        .form-group:hover {
            transform: translateX(10px);
        }

        label {
            display: block;
            margin-bottom: 0.5rem;
            color: #fff;
            font-weight: 500;
            padding-left: 35px;
        }

        .input-icon {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255,255,255,0.8);
            font-size: 1.2rem;
        }

        input, textarea {
            width: 100%;
            padding: 12px 12px 12px 40px;
            border: none;
            border-radius: 8px;
            background: rgba(255,255,255,0.15);
            color: #fff;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        input:focus, textarea:focus {
            outline: none;
            background: rgba(255,255,255,0.25);
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }

        textarea {
            padding-left: 40px;
            resize: vertical;
        }

        .submit-btn {
            background: rgba(255,255,255,0.9);
            color: #764ba2;
            padding: 15px 40px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: block;
            margin: 20px auto 0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            width: 80%;
            max-width: 200px;
        }

        .submit-btn:hover {
            background: #fff;
            transform: scale(1.05) rotate(-2deg);
            box-shadow: 0 6px 20px rgba(0,0,0,0.3);
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 1.5rem;
            }
            
            input, textarea {
                padding: 10px 10px 10px 35px;
                font-size: 14px;
            }
            
            .input-icon {
                font-size: 1rem;
            }
            
            .submit-btn {
                width: 100%;
                padding: 12px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <form action="Addagent" method="post">
            <div class="form-group">
                <label for="name">
                  <i class="fa-solid fa-user"></i>
                    Agent_Number
                </label>
                <input type="text" name ="number" id="number" required>
            </div>

            <div class="form-group">
                <label for="email">
                    <i class="fas fa-envelope input-icon"></i>
                    Name
                </label>
                <input type="text" name="name" id="name" required>
            </div>

            <div class="form-group">
                <label for="password">
                    <i class="fas fa-lock input-icon"></i>
                    Password
                </label>
                <input type="password" name="password" id="password" required>
            </div>

			<div class="form-group">
                <label for="password">
                 <i class="fa-solid fa-chalkboard-user"></i>
                    SuperviserID
                </label>
                <input type="text" name="superviserID"id="superviserID" required>
            </div>
            
			<div class="form-group">
                <label for="password">
                 <i class="fa-solid fa-circle-exclamation"></i>
                    Status
                </label>
                <input type="text" name="status"id="status" required>
            </div>
			<!-- 
            <div class="form-group">
                <label for="message">
                    <i class="fas fa-comment-dots input-icon"></i>
                    Message
                </label>
                <textarea id="message" rows="4" required></textarea>
            </div> -->

            <button type="submit" class="submit-btn">Submit</button>
        </form>
    </div>
</body>
</html>