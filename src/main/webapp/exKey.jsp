<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Keyboard Page</title>
  <style>
    body {
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      height: 100vh;
      margin: 0;
      font-family: Arial, sans-serif;
      background-color: #f0f8ff;
    }
    iframe {
      border: none;
      width: 300px;
      height: 100px;
      margin-bottom: 20px;
    }
    .keyboard {
      display: grid;
      grid-template-columns: repeat(3, 70px);
      gap: 10px;
    }
    button {
      font-size: 22px;
      padding: 15px;
      cursor: pointer;
      border: 2px solid #888;
      border-radius: 8px;
      background-color: #ffdead;
      transition: 0.2s;
    }
    button:hover {
      background-color: #ffa07a;
    }
    .wide {
      grid-column: span 3;
      background-color: #f08080;
    }
  </style>
</head>
<body> 

  <!-- Embed the input box -->
  <iframe src="exInput.jsp" id="inputFrame"></iframe>

  <!-- Keyboard buttons -->
  <div class="keyboard">
    <button onclick="sendNumber(1)">1</button>
    <button onclick="sendNumber(2)">2</button>
    <button onclick="sendNumber(3)">3</button>
    <button onclick="sendNumber(4)">4</button>
    <button onclick="sendNumber(5)">5</button>
    <button onclick="sendNumber(6)">6</button>
    <button onclick="sendNumber(7)">7</button>
    <button onclick="sendNumber(8)">8</button>
    <button onclick="sendNumber(9)">9</button>
    <button onclick="deleteChar()">⌫</button>
    <button onclick="sendNumber(0)">0</button>
    <button onclick="clearAll()">C</button>
  </div>

  <script src="atmUIscript.js"></script>

</body>
</html>
