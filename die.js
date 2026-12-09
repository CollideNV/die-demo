// Each number has its own color, and each color belongs to exactly one number.
// Rainbow order makes the colors easy for small kids to name.
const FACES = {
  1: { name: "Red",    color: "#e53935", pip: "#ffffff" },
  2: { name: "Orange", color: "#fb8c00", pip: "#ffffff" },
  3: { name: "Yellow", color: "#fdd835", pip: "#333333" },
  4: { name: "Green",  color: "#43a047", pip: "#ffffff" },
  5: { name: "Blue",   color: "#1e88e5", pip: "#ffffff" },
  6: { name: "Purple", color: "#8e24aa", pip: "#ffffff" },
};

// Pip positions on a 3x3 grid (1 = top-left ... 9 = bottom-right).
const PIP_LAYOUT = {
  1: [5],
  2: [1, 9],
  3: [1, 5, 9],
  4: [1, 3, 7, 9],
  5: [1, 3, 5, 7, 9],
  6: [1, 3, 4, 6, 7, 9],
};

const die = document.getElementById("die");
const pips = die.querySelector(".pips");
const result = document.getElementById("result");
let rolling = false;

function show(number) {
  const face = FACES[number];
  die.style.backgroundColor = face.color;
  pips.innerHTML = "";
  for (let cell = 1; cell <= 9; cell++) {
    const spot = document.createElement("span");
    if (PIP_LAYOUT[number].includes(cell)) {
      spot.className = "pip";
      spot.style.backgroundColor = face.pip;
    }
    pips.appendChild(spot);
  }
}

function roll() {
  if (rolling) return;
  rolling = true;
  result.textContent = "Rolling…";
  die.classList.add("shake");

  let flips = 0;
  const timer = setInterval(() => {
    show(1 + Math.floor(Math.random() * 6));
    if (++flips >= 8) {
      clearInterval(timer);
      const number = 1 + Math.floor(Math.random() * 6);
      show(number);
      result.innerHTML = `<span style="color:${FACES[number].color}">${FACES[number].name}</span> ${number}!`;
      die.classList.remove("shake");
      rolling = false;
    }
  }, 80);
}

die.addEventListener("click", roll);
document.addEventListener("keydown", (e) => {
  if (e.code === "Space" && e.target !== die) {
    e.preventDefault();
    roll();
  }
});

show(1);
