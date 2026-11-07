import React from "react";

function Navbar() {
    const categories = ['All', 'Movies', 'Shows', 'Anime', 'Books'];
    const activeCategory = 'All'

    return (
        <header className="sticky top-0 z-50 bg-black/70 backdrop-blur-md border-b border-white/10 px-6 py-4">
            <div className="max-w-7xl mx-auto flex  items-center justify-between">
        
            {/* Brand Logo */}
            <div className="flex items-center gap-3">
                <div className="w-8 h-8 rounded-full    bg-white flex item-center justify-center   font-bold text-black text-sm">  
                M 
                </div>
                <span className="text-xl font-bold  tracking-tight text-white">
                MediaVerse 
                </span>
            </div>

            {/* Floating category Pill */}
            <nav className="hidden md:flex items-center     gap-1 bg-neutral-900/80 border bordr-white/10   p-1.5 rounded-full">
            {categories.map((cat) => (
                <button
                    key = {cat}
                    className={`px-4 py-1.5 rounded-full    text-xs font-medium transition-all ${
                        activeCategory === cat
                        ? 'bg-white text-black shadow-sm'
                        : 'text-neutral-400     hover:text-white    hover:bg-neutral-800/50'
                    }`}
                    >
                        {cat}
                    </button>
            ))}
            </nav>

            {/* Action Buttons */}
            <div className="flex items-center gap-3">
                <button className="bg-white     hover:bg-neutral-200 text-black text-xs     font-semibold px-4 py-2 rounded-full    transition-all flex items-center gap-2     shadow-sm">
                    <span>✨</span>
                    <span>Add via</span>
                </button>
            </div>

            </div>
        </header>
    );
}
export default Navbar;

