import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./app/**/*.{ts,tsx}", "./components/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        bg: "#0B0B0D",
        card: "#141414",
        cardAlt: "#1B1B1E",
        border: "#232323",
        accent: "#FF2D55",
        sub: "#8C8C90",
        success: "#00E676",
        warning: "#FFB300",
      },
      borderRadius: {
        "3xl": "1.75rem",
      },
    },
  },
  plugins: [],
};

export default config;
