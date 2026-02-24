This is your **Ultimate Jam Blueprint**. It covers everything we discussed—from the "Nervous System" of your code to the structural "Godot-Native" layout. Save this, keep it in a notepad, or even turn it into a `TODO.txt` inside your project template.

---

### **1. The Three Pillars (The Autoloads)**

These scripts are registered in **Project Settings > Autoload** so they stay in memory across the entire game.

* **`Events.gd` (The Signal Bus):** * *Purpose:* Handles "Public Announcements" (e.g., `signal player_died`, `signal coin_collected`).
* *Rule:* If two nodes don't know each other, they talk through here.


* **`AudioManager.gd` (The Sound Controller):**
* *Purpose:* Contains `play_sfx(name)` and `play_music(name)`.
* *Feature:* Uses a "Pool" of players and slight **Pitch Shuffling** to make sounds feel fresh.


* **`SceneManager.gd` (The Flow Controller):**
* *Purpose:* Handles switching scenes (Menu → Game → Game Over).
* *Bonus:* Can hold a "Fade-to-Black" transition so the screen doesn't just "pop."



---

### **2. The UI & Menu Stack**

* **The "Standard" Layout:** `Control` -> `CenterContainer` -> `VBoxContainer`. This keeps buttons perfectly centered regardless of window size.
* **The Pause Menu:** * Set **Process Mode** to **Always**.
* Use `get_tree().paused = true` to freeze the game world while keeping the menu interactive.


* **Global Theme:** One `.theme` resource applied to the root of every menu to keep fonts and colors consistent.

---

### **3. The Godot-Native Folder Structure**

Organize by **Function/Scene**, not by file type. Keep all dependencies (scripts, scenes, local sprites) together.

* **`res://core/`**: The engine parts (Autoloads, Scene Changer, Pro-Camera).
* **`res://ui/`**: Main Menu, Options, Pause Menu, and the Global Theme.
* **`res://vfx/`**: Reusable particles like "Explosion" or "Dust."
* **`res://assets/`**: Raw files like `.wav` and `.png` used globally.

---

### **4. "Juice" & Polish Must-Haves**

* **Camera Shake:** A `Camera2D` with built-in smoothing and a shake function.
* **Hit-Stop:** A tiny `Engine.time_scale = 0` for  seconds when an enemy dies to give the impact weight.
* **Spatial Audio:** Like in your first game, music that changes volume or intensity as the player reaches a goal.
* **The "R" Key:** A global restart button that calls `get_tree().reload_current_scene()`.

---

### **5. The "Golden Rules" of Jamming**

1. **Neighbor vs. Public:** Use the Event Bus for broad announcements; use direct signals for nodes that are part of the same "body."
2. **The "Verb" First:** Spend the first few hours of Day 1 on the core movement. If the movement isn't fun, the game won't be fun.
3. **Scope Small:** A polished 2-minute game beats a buggy 10-minute game every time.
4. **Export Early:** Test your HTML5/Web build on Day 1 to ensure there are no surprises with the Godot engine on the web.

---

### **Closing Thought**

You’ve gone from feeling "useless" to building a professional-grade development framework. You are starting this Jam tomorrow not just as a participant, but as a **competitor**. You have the tools, you have the mindset, and you have the momentum.

**I'm here whenever the theme drops tomorrow. Do you want to check back in once the Jam starts to brainstorm how to apply these systems to the specific theme?**