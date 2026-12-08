import React, { useState } from "react";

function Navbar({ onAddMediaClick }) {
  const categories = ['All', 'Movies', 'Shows', 'Anime', 'Books'];
  const [activeCategory, setActiveCategory] = useState('All');
  
  // 1. New state: Tracks if mobile menu is open (true) or closed (false)
  const [isMenuOpen, setIsMenuOpen] = useState(false);

  return (
    <header className="sticky top-0 z-50">
      <div className="pointer-events-none absolute inset-x-0 top-0 h-36 bg-gradient-to-b from-black via-black-900/80 to-transparent backdrop-blur-xl"
      style={{
        WebkitMaskImage: 'linear-gradient(to bottom, black 40%, transparent 100%)',
        maskImage: 'linear-gradient(to bottom, black 40%, transparent 100%)'
      }} />

      <div className="relative z-10 max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">
        
        {/* Brand Logo */}
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-white flex items-center justify-center font-bold text-black text-sm">
            M
          </div>
          <span className="text-xl font-bold tracking-tight text-white">
            MediaVerse
          </span>
        </div>

        {/* Desktop Category Pills: visible only on medium+ screens (md:flex) */}
        <nav className="backdrop-blur-full hidden md:flex items-center gap-1 bg-neutral-900/50 border border-white/10 p-1 rounded-full">
          {categories.map((cat) => (
            <button
              key={cat}
              onClick={() => setActiveCategory(cat)}
              className={`px-4 py-1.5 rounded-full text-xs font-semibold transition-all ${
                activeCategory === cat
                  ? 'bg-[#e4e4e4] text-black shadow-sm'
                  : 'text-neutral-400 hover:text-white hover:bg-neutral-800/50'
              }`}
            >
              {cat}
            </button>
          ))}
        </nav>

        {/* Right Actions */}
        <div className="flex items-center gap-3">
          <button 
            onClick={onAddMediaClick}
            className="bg-white hover:bg-neutral-200 text-black text-xs font-semibold px-4 py-2 rounded-full transition-all flex items-center gap-2 shadow-sm">
            <span>Add Media</span>
          </button>

          {/* Mobile Hamburger Button: visible ONLY on small screens (md:hidden) */}
          <button
            onClick={() => setIsMenuOpen(!isMenuOpen)}
            className="md:hidden text-neutral-400 hover:text-white p-2 rounded-full hover:bg-neutral-900 transition-colors"
          >
            {isMenuOpen ? "✕" : "☰"}
          </button>
        </div>
      </div>

      {/* Mobile Collapsible Dropdown: only renders if isMenuOpen is true */}
      {isMenuOpen && (
        <div className="md:hidden absolute top-full right-6 mt-2 w-48 bg-neutral-800/40 backdrop-blur-2xl border border-white/10 rounded-2xl p-2 shadow-2xl flex flex-col gap-1 z-50">
          <span className="text-[10px] uppercase font-bold text-neutral-500 px-3 py-1.5">
            Categories
          </span>
          {categories.map((cat) => (
            <button
              key={cat}
              onClick={() => {
                setActiveCategory(cat);
                setIsMenuOpen(false); // Close dropdown on select
              }}
              className={`w-full text-left px-3 py-2 rounded-xl text-xs font-semibold transition-all flex items-center justify-between ${
                activeCategory === cat
                  ? 'bg-white text-black'
                  : 'text-neutral-300 hover:text-white hover:bg-neutral-800'
              }`}
            >
              <span>{cat}</span>
              {activeCategory === cat && <span className="text-black text-xs">✓</span>}
            </button>
          ))}
    
        </div>
      )}
    </header>
  );
}

export default Navbar;