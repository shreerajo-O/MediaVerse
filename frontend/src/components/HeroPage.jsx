import React from "react";

function Hero() {
    return (
        <section className="py-8 px-2 text-center max-w-4xl mx-auto">
            {/* Main Headline */}
            <h1 className="text-4xl sm:text-6xl font-extrabold text-white tracking-tight leading-tight mb-4">
                Everything you watch, read and love.
            </h1>
            <p className="text-neutral-400 text-base sm:text-lg max-w-xl mx-auto mb-10">
                Log movies, track series and seasons, curate books and have the metadata automatically be filled in.
            </p>

            {/* Floating Pill Search Bar */}
            <div className="relative max-w-xl mx-auto">
                <div className="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-neutral-500">
                    <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                    </svg>
                </div>
                <input 
                    type="text"
                    placeholder="Search by title, author, director, or genre..."
                    className="w-full bg-neutral-900/90 border border-white/10 rounded-full py-3.5 pl-12 pr-4 text-sm text-white placeholder-neutral-500 focus:outline-none focus:border-white/40 focus:ring-1 focus:ring-white/40 transition-all shadow-inner"/>
            </div>
        </section>
    );
}
export default Hero;