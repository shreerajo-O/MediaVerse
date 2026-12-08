import React, {useState} from "react";
import Navbar from './components/Navbar';
import Hero from "./components/HeroPage";
import MediaCard from "./components/MediaCard";
import AddMediaPage from "./components/AddMediaPage";
import MediaDetailModal from "./components/MediaDetailModal";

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
  const [selectedMedia, setSelectedMedia] = useState(null);
  const [currentView, setCurrentView] = useState('catalogue');
  return(
  <div className="min-h-screen bg-black text-white selection:bg-white selection:text-black">
    <Navbar onAddMediaClick={() => setCurrentView('add_media')}/>
    {currentView === 'catalogue' ? (
      <>
      <Hero/>
      {/* Catalogue Grid */}
      <main className="max-w-7xl mx-auto px-6 pb-20">
        {/* ================= 1. RECENTLY ADDED (ALL MEDIA) ================= */}
        <section className="mb-14">
          <div className="flex items-center justify-between mb-4">
            <div>
              <h2 className="text-xl font-bold tracking-tight text-white">
                Recently Added
              </h2>
              <p className="text-xs text-neutral-400">
                Latest additions across movies, shows, and books
              </p>
            </div>
            <span className="text-xs text-neutral-400">
              {SAMPLE_MEDIA.length} items
            </span>
          </div>

          {/* Cards for all recent media */}
          <div className="grid grid-cols-4 sm:grid-cols-5 md:grid-cols-6 gap-6">
            {SAMPLE_MEDIA.map((item) => (
              <MediaCard 
                key={item.id}
                title={item.title}
                type={item.type}
                year={item.year}
                rating={item.rating}
                genre={item.genre}
                posterURL={item.posterURL} 
                onClick={() => setSelectedMedia(item)}
              />
            ))}
          </div>
        </section>

        {/* ================= 2. MOVIES SHELF ================= */}
        <section className="mb-14">
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-xl font-bold tracking-tight text-white">
              Movies
            </h2>
            <span className="text-xs text-neutral-400">
              {SAMPLE_MEDIA.filter((item) => item.type.includes('Movie')).length} items
            </span>
          </div>

          <div className="grid grid-cols-4 sm:grid-cols-5 md:grid-cols-6 gap-6">
            {SAMPLE_MEDIA
              .filter((item) => item.type.includes('Movie'))
              .map((item) => (
                <MediaCard 
                  key={item.id}
                  title={item.title}
                  type={item.type}
                  year={item.year}
                  rating={item.rating}
                  genre={item.genre}
                  posterURL={item.posterURL} 
                  onClick={() => setSelectedMedia(item)}
                />
              ))}
          </div>
        </section>

        {/* ================= 3. TV SHOWS SHELF ================= */}
        <section className="mb-14">
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-xl font-bold tracking-tight text-white">
              TV Shows
            </h2>
            <span className="text-xs text-neutral-400">
              {SAMPLE_MEDIA.filter((item) => item.type.includes('Show')).length} items
            </span>
          </div>

          <div className="grid grid-cols-4 sm:grid-cols-5 md:grid-cols-6 gap-6">
            {SAMPLE_MEDIA
              .filter((item) => item.type.includes('Show'))
              .map((item) => (
                <MediaCard 
                  key={item.id}
                  title={item.title}
                  type={item.type}
                  year={item.year}
                  rating={item.rating}
                  genre={item.genre}
                  posterURL={item.posterURL} 
                  onClick={() => setSelectedMedia(item)}
                />
              ))}
          </div>
        </section>

        {/* ================= 4. BOOKS SHELF ================= */}
        <section className="mb-14">
          <div className="flex items-center justify-between mb-4">
            <h2 className="text-xl font-bold tracking-tight text-white">
              Books
            </h2>
            <span className="text-xs text-neutral-400">
              {SAMPLE_MEDIA.filter((item) => item.type.includes('Book')).length} items
            </span>
          </div>

          <div className="grid grid-cols-4 sm:grid-cols-5 md:grid-cols-6 gap-6">
            {SAMPLE_MEDIA
              .filter((item) => item.type.includes('Book'))
              .map((item) => (
                <MediaCard 
                  key={item.id}
                  title={item.title}
                  type={item.type}
                  year={item.year}
                  rating={item.rating}
                  genre={item.genre}
                  posterURL={item.posterURL} 
                  onClick={() => setSelectedMedia(item)}
                />
              ))}
          </div>
        </section>

      </main>
      </>
    ) : (
      <AddMediaPage onBackToCatalogue={() => 
        setCurrentView('catalogue')} />
    )}
    {/* Expandable Detail Modal */}
    <MediaDetailModal 
      media={selectedMedia} 
      onClose={() => setSelectedMedia(null)} 
    />
      </div>
  );
}
export default App;