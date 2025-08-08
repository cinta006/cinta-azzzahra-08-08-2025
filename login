<html lang="en">
<head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>meow word Login</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" rel="stylesheet"/>
  <link href="https://fonts.googleapis.com/css2?family=Grand+Hotel&display=swap" rel="stylesheet"/>
  <style>
    body {
      font-family: 'Inter', sans-serif;
    }
    .font-instagram {
      font-family: 'Grand Hotel', cursive;
    }
    .hidden { display: none; }
  </style>
</head>
<body class="bg-black text-white min-h-screen flex flex-col justify-between">
  <!-- Kotak Login -->
    <section class="w-full max-w-sm text-center" id="loginBox">
      <h1 class="font-instagram text-white text-4xl mb-6">meow word </h1>
      <form class="flex flex-col space-y-3 mb-4" onsubmit="return false;">
        <input id="username" class="bg-black border border-gray-700 rounded px-3 py-2 text-sm text-white placeholder-gray-400 focus:outline-none focus:ring-1 focus:ring-blue-600" placeholder="Phone number, username or email address" type="text"/>
        <input id="password" class="bg-black border border-gray-700 rounded px-3 py-2 text-sm text-white placeholder-gray-400 focus:outline-none focus:ring-1 focus:ring-blue-600" placeholder="Password" type="password"/>
        <div id="errorMsg" class="text-red-500 text-xs hidden"></div>
        <button type="button" onclick="login()" class="bg-blue-700 font-semibold rounded py-2 text-white text-sm hover:bg-blue-800 transition">Log in</button>
      </form>
      <div class="flex items-center text-gray-500 text-xs mb-4">
        <hr class="flex-grow border-gray-600"/>
        <span class="mx-2">OR</span>
        <hr class="flex-grow border-gray-600"/>
      </div>
      <button class="flex items-center justify-center space-x-2 text-blue-600 font-semibold text-sm mb-4 hover:underline" type="button">
        <i class="fab fa-facebook-square text-lg"></i>
        <span>Log in with meowbook </span>
      </button>
      <a class="text-xs font-bold text-white mb-6 inline-block hover:underline" href="#">Forgotten your password?</a>
      <p class="text-xs text-gray-400">Don't have an account? <a class="font-semibold text-blue-600 hover:underline" href="#">Sign up</a></p>
    </section>

    <!-- Halaman Selamat Datang -->
    <section class="w-full max-w-sm text-center hidden" id="welcomeBox">
      <h1 class="font-instagram text-white text-4xl mb-6">meow word </h1>
      <p id="welcomeUser" class="mb-4"></p>
      <button onclick="logout()" class="bg-red-500 font-semibold rounded py-2 text-white text-sm hover:bg-red-600 transition">Logout</button>
    </section>
  </main>

  <footer class="text-gray-500 text-xs text-center py-6 px-4 select-none">
    © 2025 meow word from cinta </footer>

  <script>
    const user = "admin";
    const pass = "123";

    if (localStorage.getItem("loginUser")) {
      showWelcome(localStorage.getItem("loginUser"));
    }

    function login() {
      const uname = document.getElementById("username").value.trim();
      const pwd = document.getElementById("password").value.trim();
      const errorMsg = document.getElementById("errorMsg");

      if (!uname || !pwd) {
        errorMsg.textContent = "Username dan password wajib diisi.";
        errorMsg.classList.remove("hidden");
        return;
      }

      if (uname === user && pwd === pass) {
        localStorage.setItem("loginUser", uname);
        showWelcome(uname);
      } else {
        errorMsg.textContent = "Username atau password salah.";
        errorMsg.classList.remove("hidden");
      }
    }

    function logout() {
      localStorage.removeItem("loginUser");
      document.getElementById("loginBox").classList.remove("hidden");
      document.getElementById("welcomeBox").classList.add("hidden");
      document.getElementById("username").value = "";
      document.getElementById("password").value = "";
    }

    function showWelcome(name) {
      document.getElementById("loginBox").classList.add("hidden");
      document.getElementById("welcomeBox").classList.remove("hidden");
      document.getElementById("welcomeUser").textContent = "Halo, " + name;
    }
  </script>

</body>
</html>