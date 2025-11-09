# 💍 Ring Theory Visualizer

Interactive educational tool for exploring algebraic rings, modular arithmetic, and ring axioms.

## 🚀 Quick Start (HTML Version)

### Option 1: Double-click to Run
Simply **double-click `start-server.bat`** and your browser will open at http://localhost:8080

### Option 2: Manual Launch
```bash
# Using Python (comes pre-installed on Windows 10+)
python -m http.server 8080
```

Then open your browser to: **http://localhost:8080**

### Option 3: Direct File Open
Just **double-click `index.html`** to open directly in your browser (no server needed!)

---

## 📁 Files Included

### Simple HTML Version (Ready to Use!)
- **`index.html`** - Self-contained HTML + JavaScript + Tailwind CSS
  - Pure vanilla JavaScript
  - No build process required
  - Works offline
  - Dark-themed UI
  - Modular arithmetic for Z_n (n: 2-12)

### Advanced React Version (Requires Setup)
- **`RingVisualizer.jsx`** - Full React component with advanced features
  - SVG graph visualization
  - Interactive element selection
  - Distributivity checker
  - Ring property analysis
  - State export/import

---

## 🛠️ React Version Setup (Advanced)

If you want to use the full React version:

### 1. Install Dependencies
```bash
npm install
```

### 2. Run Development Server
```bash
npm run dev
```

### 3. Create Entry Files

**Create `vite.config.js`:**
```javascript
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
})
```

**Create `tailwind.config.js`:**
```javascript
export default {
  content: [
    "./index-react.html",
    "./src/**/*.{js,ts,jsx,tsx}",
    "./*.jsx"
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
```

**Create `postcss.config.js`:**
```javascript
export default {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
}
```

**Create `src/main.jsx`:**
```javascript
import React from 'react'
import ReactDOM from 'react-dom/client'
import RingVisualizer from '../RingVisualizer'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')).render(
  <React.StrictMode>
    <RingVisualizer />
  </React.StrictMode>,
)
```

**Create `src/index.css`:**
```css
@tailwind base;
@tailwind components;
@tailwind utilities;
```

**Create `index-react.html`:**
```html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Ring Theory Visualizer</title>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
```

Then run: `npm run dev`

---

## ✨ Features

### HTML Version
- ✅ Addition & Multiplication tables (Z_n)
- ✅ Modular arithmetic visualization
- ✅ Ring axioms explanation
- ✅ Zero divisor highlighting
- ✅ Responsive dark-themed UI
- ✅ No installation required

### React Version (Additional)
- ✅ SVG graph with circular layout
- ✅ Interactive node selection
- ✅ Real-time distributivity checking
- ✅ Ring property analysis (fields, units, zero divisors)
- ✅ State export/import
- ✅ Keyboard navigation
- ✅ Accessibility features
- ✅ Built-in test harness

---

## 🎓 Educational Content

Both versions explain:
- What is a ring?
- Why Z_n forms a ring
- Abelian group properties (addition)
- Monoid properties (multiplication)
- Distributivity
- When Z_n becomes a field (prime n)
- Zero divisors and units

---

## 🌐 Browser Compatibility

- Chrome/Edge: ✅ Full support
- Firefox: ✅ Full support
- Safari: ✅ Full support
- Opera: ✅ Full support

---

## 📝 Notes

- **HTML Version**: Perfect for quick demos and learning. Just open and run!
- **React Version**: For advanced users who want more interactive features and customization.
- **Port 8080**: Default port for the server. Change it in `start-server.bat` if needed.
- **Python**: Pre-installed on Windows 10+ and most Linux/Mac systems.

---

## 🐛 Troubleshooting

**"Python not found"**
- Install Python from https://www.python.org/downloads/
- Or just double-click `index.html` to open directly

**Port 8080 already in use**
- Change the port in `start-server.bat`: `python -m http.server 8081`

**React version not working**
- Make sure you ran `npm install`
- Check that all config files are created
- Run `npm run dev` and check for errors

---

## 📄 License

MIT License - Free to use for educational purposes

---

**Enjoy exploring Ring Theory! 💍✨**
