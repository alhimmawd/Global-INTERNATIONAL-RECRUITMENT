/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        brand: {
          navy: "#0A192F",
          gold: "#D4AF37",
          navySoft: "#102440",
          slate: "#7C8799"
        },
        status: {
          success: "#22C55E",
          warning: "#F59E0B",
          danger: "#EF4444"
        }
      },
      boxShadow: {
        gold: "0 10px 30px rgba(212, 175, 55, 0.25)"
      },
      backgroundImage: {
        luxury:
          "radial-gradient(circle at top right, rgba(212, 175, 55, 0.16), transparent 35%), linear-gradient(180deg, #0A192F 0%, #071225 100%)"
      }
    }
  },
  plugins: []
};
