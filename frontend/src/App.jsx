import React from "react";
import Navbar from './components/Navbar';
import Hero from "./components/HeroPage";
import MediaCard from "./components/MediaCard";

const SAMPLE_MEDIA = [
  {
    id: 1,
    title: 'Spirited Away',
    type: 'Movie/Anime',
    year: '2001',
    rating: '8.6',
    genre: 'Fantasy, Animation',
    posterURL: 'https://image.tmdb.org/t/p/w500/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg',
  },
  {
    id: 2,
    title: 'Interstellar',
    type: 'Movie',
    year: '2014',
    rating: '8.7',
    genre: 'Sci-Fi, Adventure',
    posterURL: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
  },
  {
    id: 3,
    title: 'Dune',
    type: 'Book',
    year: '1965',
    rating: '8.9',
    genre: 'Science Fiction',
    posterURL: 'https://images.booksense.com/images/9780441013593/JPG/9780441013593.jpg',
  },
  {
    id: 4,
    title: 'Attack on Titan',
    type: 'Show / Anime',
    year: '2013',
    rating: '9.1',
    genre: 'Action, Mystery',
    posterURL: 'https://image.tmdb.org/t/p/w500/hTP1DtLGFamjfu8WqjnuQdP1n4i.jpg',
  },
];

function App() {
  return(
  <div className="min-h-screen bg-black text-white selection:bg-white selection:text-black">
    <Navbar/>
    <Hero/>
      {/* Catalogue Grid */}
      <main className="max-w-7xl mx-auto px-6 pb-20">
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-xl font-bold tracking-tight text-white">
            Your Catalogue
          </h2>
          <span className="text-xs text-neutral-400">
            {SAMPLE_MEDIA.lenght} items
          </span>
        </div>
      
      {/* Responsive Grid: 2 columns on mobile, 4 on desktop */}
      <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-6">
        {SAMPLE_MEDIA.map((item) => (
          <MediaCard 
            key={item.id}
            title={item.title}
            type={item.type}
            year={item.year}
            rating={item.rating}
            genre={item.genre}
            posterURL={item.posterURL} />
        ))}
      </div>
      </main>
  </div>
  );
}
export default App;