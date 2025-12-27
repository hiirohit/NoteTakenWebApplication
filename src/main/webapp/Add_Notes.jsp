<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Notes</title>
<!-- Tailwind CDN -->
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-r from-indigo-950 via-purple-900 to-indigo-900 min-h-screen flex flex-col">

    <%@include file="NavBar.jsp"%>

    <div class="flex-grow flex items-center justify-center px-4 py-10">
        <div class="bg-white/10 backdrop-blur-lg shadow-2xl rounded-2xl w-full max-w-lg p-8 text-white border border-white/20">

            <h1 class="text-3xl font-bold text-center mb-6 tracking-wide">
                📝 Add a New Note
            </h1>

            <form action="servlet" method="post" class="space-y-6">

                <!-- Date -->
                <div>
                    <label for="Date" class="block text-sm font-medium mb-2">Date</label>
                    <input 
                        type="date" 
                        id="Date" 
                        name="Date"
                        required
                        class="w-full rounded-lg border border-white/20 bg-white/10 text-white placeholder-gray-300 focus:ring-2 focus:ring-purple-400 focus:outline-none p-2.5"
                    />
                </div>

                <!-- Title -->
                <div>
                    <label for="title" class="block text-sm font-medium mb-2">Note Title</label>
                    <input 
                        type="text" 
                        id="title" 
                        name="title"
                        placeholder="Enter title..."
                        required
                        class="w-full rounded-lg border border-white/20 bg-white/10 text-white placeholder-gray-300 focus:ring-2 focus:ring-purple-400 focus:outline-none p-2.5"
                    />
                    <small class="text-gray-300">You can type title here.</small>
                </div>

                <!-- Content -->
                <div>
                    <label for="contant" class="block text-sm font-medium mb-2">Content</label>
                    <textarea 
                        id="contant" 
                        name="contant"
                        placeholder="Enter your content here..."
                        required
                        class="w-full rounded-lg border border-white/20 bg-white/10 text-white placeholder-gray-300 focus:ring-2 focus:ring-purple-400 focus:outline-none p-2.5 h-40 resize-none"
                    ></textarea>
                </div>

                <!-- Submit Button -->
                <div class="text-center">
                    <button 
                        type="submit" 
                        class="w-full py-2.5 bg-purple-600 hover:bg-purple-700 text-white font-semibold rounded-lg shadow-md transition duration-300 ease-in-out"
                    >
                        ➕ Add Note
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
