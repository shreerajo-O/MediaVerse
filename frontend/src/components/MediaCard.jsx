import React from "react";
function MediaCard({ title, type, year, rating, genre, posterURL, onClick }) {
    return (
        <div onClick={onClick} className="group cursor-pointer flex flex-col">
            {/* Poster Container with smooth hover zoom */}
            <div className="relative aspect-[3/4] w-full rounded-2xl overflow-hidden bg-neutral-900 border border-white/10 mb-3 transition-transform duration-300 group-hover:scale-[1.02]">
                <img
                    src={posterURL}
                    alt={title}
                    className="w-full h-full object-cover"/>
                {/* Floating Rating Badge */}
                {rating && (
                    <div className="absolute top-2.5 right-2.5 bg-black/70 backdrop-blur-md border border-white/15 px-2 py-0.5 rounded-full text-xs font-semibold text-white flex items-center gap-1">
                        <span>★</span>
                        <span>{rating}</span>
                    </div>
                )}
                {/* Type Badge (Movie / Show / Book) */}
                <div className="absolute bottom-3 left-3 bg-neutral-900/80 backdrop-blur-md border border-white/10 px-1.5 py-0.5 rounded-full text-[10px] uppercase font-bold tracking-wider text-neutral-300">
                    {type}
                </div>
            </div>
            {/* Title and Metadata */}
            <h3 className="text-white font-semibold text-sm truncate group-hover:text-neutral-200">
                {title}
            </h3>
            <div className="flex items-center gap-2 text-xs text-neutral-400 mt-1">
                <span>{year}</span>
                <span>•</span>
                <span className="truncate">{genre}</span>
            </div>
            </div>
    );
}
export default MediaCard;