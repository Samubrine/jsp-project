<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Majapahit Reservation</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen flex items-center justify-center py-12">
    <div class="max-w-md w-full bg-white rounded-lg shadow-lg p-8">
        <div class="text-center mb-8">
            <h1 class="text-3xl font-bold text-gray-800">🌸 Majapahit</h1>
            <p class="text-gray-600 mt-2">Create Student Account</p>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <form action="register" method="post" class="space-y-6" onsubmit="return validateForm()">
            <div>
                <label for="fullName" class="block text-sm font-medium text-gray-700 mb-2">
                    Full Name <span class="text-red-500">*</span>
                </label>
                <input type="text" 
                       id="fullName" 
                       name="fullName" 
                       required 
                       value="<%= request.getAttribute("fullName") != null ? request.getAttribute("fullName") : "" %>"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Enter your full name">
            </div>
            
            <div>
                <label for="username" class="block text-sm font-medium text-gray-700 mb-2">
                    Username <span class="text-red-500">*</span>
                </label>
                <input type="text" 
                       id="username" 
                       name="username" 
                       required 
                       minlength="4"
                       value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Choose a username (min. 4 characters)">
                <p class="text-xs text-gray-500 mt-1">Username must be at least 4 characters long</p>
            </div>
            
            <div>
                <label for="password" class="block text-sm font-medium text-gray-700 mb-2">
                    Password <span class="text-red-500">*</span>
                </label>
                <input type="password" 
                       id="password" 
                       name="password" 
                       required 
                       minlength="6"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Enter your password (min. 6 characters)">
                <p class="text-xs text-gray-500 mt-1">Password must be at least 6 characters long</p>
            </div>
            
            <div>
                <label for="confirmPassword" class="block text-sm font-medium text-gray-700 mb-2">
                    Confirm Password <span class="text-red-500">*</span>
                </label>
                <input type="password" 
                       id="confirmPassword" 
                       name="confirmPassword" 
                       required 
                       minlength="6"
                       class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                       placeholder="Re-enter your password">
                <p id="passwordError" class="text-xs text-red-500 mt-1 hidden">Passwords do not match</p>
            </div>
            
            <button type="submit" 
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-4 rounded-lg transition duration-200">
                Create Account
            </button>
        </form>
        
        <div class="mt-6 text-center">
            <p class="text-sm text-gray-600">
                Already have an account? 
                <a href="login.jsp" class="text-blue-600 hover:text-blue-800 font-semibold">
                    Login here
                </a>
            </p>
        </div>
        
        <div class="mt-6 text-center">
            <a href="index.jsp" class="text-sm text-blue-600 hover:text-blue-800">
                ← Back to Home
            </a>
        </div>
        
        <div class="mt-8 p-4 bg-blue-50 border border-blue-200 rounded-lg">
            <p class="text-sm font-semibold text-blue-900 mb-2">ℹ️ Registration Info:</p>
            <ul class="text-xs text-blue-800 space-y-1">
                <li>• Registration is for students only</li>
                <li>• All fields are required</li>
                <li>• Username must be unique</li>
                <li>• You can start booking rooms after registration</li>
            </ul>
        </div>
    </div>
    
    <script>
        function validateForm() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const passwordError = document.getElementById('passwordError');
            
            if (password !== confirmPassword) {
                passwordError.classList.remove('hidden');
                document.getElementById('confirmPassword').classList.add('border-red-500');
                return false;
            }
            
            passwordError.classList.add('hidden');
            document.getElementById('confirmPassword').classList.remove('border-red-500');
            return true;
        }
        
        // Real-time password match validation
        document.getElementById('confirmPassword').addEventListener('input', function() {
            const password = document.getElementById('password').value;
            const confirmPassword = this.value;
            const passwordError = document.getElementById('passwordError');
            
            if (confirmPassword.length > 0) {
                if (password !== confirmPassword) {
                    passwordError.classList.remove('hidden');
                    this.classList.add('border-red-500');
                } else {
                    passwordError.classList.add('hidden');
                    this.classList.remove('border-red-500');
                    this.classList.add('border-green-500');
                }
            }
        });
    </script>
</body>
</html>
