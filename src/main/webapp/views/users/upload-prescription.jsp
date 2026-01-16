<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Upload Prescription | Medishop</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        /* Base Reset */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f0f4f8;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        /* Card Container */
        .container {
            background: white;
            padding: 2.5rem;
            width: 100%;
            max-width: 500px; /* Slightly wider for the upload box */
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            border-top: 5px solid #007bff;
            text-align: center;
        }

        .container h2 {
            color: #333;
            margin-bottom: 0.5rem;
        }

        .container p {
            color: #666;
            margin-bottom: 2rem;
            font-size: 0.95rem;
        }

        /* File Input Styling (Drop Zone look) */
        .file-upload-wrapper {
            margin-bottom: 1.5rem;
        }

        input[type="file"] {
            width: 100%;
            padding: 30px;
            border: 2px dashed #ccc;
            border-radius: 8px;
            background-color: #fafafa;
            color: #555;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="file"]:hover {
            border-color: #007bff;
            background-color: #eef6ff; /* Light blue tint on hover */
        }

        /* Submit Button */
        button {
            width: 100%;
            background-color: #007bff;
            color: white;
            border: none;
            padding: 12px;
            font-size: 1rem;
            font-weight: bold;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #0056b3;
        }

        /* Back Link */
        .back-link {
            display: block;
            margin-top: 1.5rem;
            color: #666;
            text-decoration: none;
            font-size: 0.9rem;
        }

        .back-link:hover {
            color: #007bff;
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Upload Prescription</h2>
    <p>Please upload a clear image or PDF of your doctor's prescription.</p>

    <form action="${pageContext.request.contextPath}/user/upload-prescription"
          method="post"
          enctype="multipart/form-data">

        <div class="file-upload-wrapper">
            <input type="file" name="file" required accept="image/*,.pdf" />
        </div>

        <button type="submit">Upload Now</button>
    </form>

    <a href="${pageContext.request.contextPath}/user/dashboard" class="back-link">
        &larr; Back to Dashboard
    </a>
</div>

</body>
</html>