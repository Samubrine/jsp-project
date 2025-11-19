<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Majapahit Reservation System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center">
    <div class="bg-white p-8 rounded-lg shadow-2xl max-w-md w-full">
        <div class="text-center mb-8">
            <h1 class="text-4xl font-bold text-gray-800 mb-2">🌸 Majapahit</h1>
            <p class="text-gray-600">Room Reservation System</p>
            <p class="text-sm text-gray-500 mt-2">Teknik Informatika ITS</p>
        </div>
        
        <div class="space-y-4">
            <a href="login.jsp" class="block w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-6 rounded-lg text-center transition duration-200">
                🔐 Login
            </a>
            
            <a href="register.jsp" class="block w-full bg-green-600 hover:bg-green-700 text-white font-semibold py-3 px-6 rounded-lg text-center transition duration-200">
                📝 Register
            </a>
            
            <a href="rooms?action=available" class="block w-full bg-gray-100 hover:bg-gray-200 text-gray-800 font-semibold py-3 px-6 rounded-lg text-center transition duration-200">
                👁️ View Available Rooms
            </a>
        </div>
        
        <div class="mt-8 text-center text-sm text-gray-600">
            <p>Students can view and book available rooms</p>
            <p class="mt-1">Admins can manage reservations and rooms</p>
        </div>
    </div>
</body>
</html>
