import React from "react";

function MediaDetailModal({media, onClose}) {
    if(!media) return null;

    return(
        <div
            onClick={onClose}
            className="fixed inset-0 z-50 bg-black/80 backdrop-blur-md flex items-center justify-center p-4 sm:p-6 animate-fadeIn">
            
            <div 
        onClick={(e) => e.stopPropagation()}
        className="relative w-full max-w-2xl bg-neutral-900 border border-white/10 rounded-3xl overflow-hidden shadow-2xl flex flex-col md:flex-row max-h-[90vh]"
      >
        {/* Close Button */}
        <button
          onClick={onClose}
          className="absolute top-4 right-4 z-10 w-8 h-8 rounded-full bg-black/60 hover:bg-black/90 border border-white/10 text-white flex items-center justify-center text-sm transition-all"
        >
          ✕
        </button>
        {/* Left: Poster Image */}
        <div className="w-full md:w-2/5 aspect-[2/3] md:aspect-auto bg-black shrink-0">
          <img
            src={media.posterURL}
            alt={media.title}
            className="w-full h-full object-cover"
          />
        </div>
        {/* Right: Detailed Metadata */}
        <div className="p-6 md:p-8 flex flex-col justify-between overflow-y-auto flex-1">
          <div>
            {/* Type & Year badges */}
            <div className="flex items-center gap-2 mb-2">
              <span className="text-[10px] uppercase font-bold tracking-wider px-2.5 py-0.5 rounded-full bg-white/10 text-neutral-300">
                {media.type}
              </span>
              <span className="text-xs text-neutral-400">{media.year}</span>
            </div>
            {/* Title */}
            <h2 className="text-2xl font-black text-white tracking-tight mb-2">
              {media.title}
            </h2>
            {/* Rating & Genre */}
            <div className="flex items-center gap-3 text-xs text-neutral-300 mb-4">
              <span className="text-amber-400 font-bold flex items-center gap-1">
                ★ {media.rating}
              </span>
              <span>•</span>
              <span className="text-neutral-400">{media.genre}</span>
            </div>
            {/* Synopsis / Summary */}
            <p className="text-neutral-300 text-xs sm:text-sm leading-relaxed mb-6">
              {media.synopsis || "Detailed description and metadata logged in the database catalogue. Connected via foreign keys across genres, creators, and user lists."}
            </p>
          </div>
          {/* User Tracker Actions (DBMS user_libraries table) */}
          <div className="pt-4 border-t border-white/10 flex items-center justify-between gap-3">
            <select className="bg-neutral-800 text-xs font-semibold text-neutral-200 border border-white/10 rounded-xl px-3 py-2 focus:outline-none flex-1">
              <option value="Plan to Watch">Plan to Watch / Read</option>
              <option value="In Progress">In Progress</option>
              <option value="Completed">Completed</option>
              <option value="Dropped">Dropped</option>
            </select>
            <button 
              onClick={() => {
                alert(`Added ${media.title} to your library!`);
                onClose();
              }}
              className="bg-white hover:bg-neutral-200 text-black text-xs font-bold px-4 py-2 rounded-xl transition-all shadow-sm"
            >
              Log Entry
            </button>
          </div>
        </div>
        </div>
        </div>
    );
}
export default MediaDetailModal;