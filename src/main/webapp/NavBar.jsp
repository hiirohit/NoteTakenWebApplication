<!-- Tailwind CSS CDN -->
<script src="https://cdn.tailwindcss.com"></script>

<nav class="bg-gradient-to-r from-indigo-700 via-purple-700 to-indigo-800 shadow-lg sticky top-0 z-50">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex items-center justify-between h-16">

      <!-- left: logo -->
      <div class="flex items-center">
        <a href="index.jsp" class="text-white font-bold text-xl md:text-2xl tracking-wide hover:text-purple-200 transition">
          📝 Note Taken
        </a>
      </div>

      <!-- hidden checkbox - acts as toggle (no JS) -->
      <input id="nav-toggle" type="checkbox" class="peer hidden" />

      <!-- middle / desktop menu -->
      <div class="hidden md:flex md:items-center md:space-x-8">
        <a href="index.jsp" class="text-gray-100 hover:text-white font-medium transition">Home</a>
        <a href="Add_Notes.jsp" class="text-gray-100 hover:text-white font-medium transition">Add Note</a>
        <a href="all_notes.jsp" class="text-gray-100 hover:text-white font-medium transition">Show Notes</a>
      </div>

      <!-- mobile hamburger (label toggles the hidden checkbox) -->
      <div class="md:hidden">
        <label for="nav-toggle" class="cursor-pointer inline-flex items-center p-2 text-white rounded-lg hover:bg-white/10">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" aria-hidden="true">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
              d="M4 6h16M4 12h16M4 18h16" />
          </svg>
        </label>
      </div>

    </div>
  </div>

  <!-- MOBILE MENU -->
  <div
    class="peer-checked:flex hidden flex-col md:hidden bg-indigo-900 text-white text-center space-y-3 py-4 px-4">
    <a href="index.jsp" class="block py-2 rounded hover:text-purple-300">Home</a>
    <a href="Add_Notes.jsp" class="block py-2 rounded hover:text-purple-300">Add Note</a>
    <a href="all_notes.jsp" class="block py-2 rounded hover:text-purple-300">Show Notes</a>
  </div>
</nav>
