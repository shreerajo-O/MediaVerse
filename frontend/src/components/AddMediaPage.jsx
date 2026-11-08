import React, { useState } from "react";

function AddMediaPage({ onBackToCatalogue }) {
  // 1. The list of media items added to the batch
  const [queue, setQueue] = useState([
    {
      id: 1,
      title: "Interstellar",
      type: "Movie",
      isEditing: false,
      isFetching: false,
      hasMetadata: true,
    },
  ]);

  // 2. The active bottom input row state
  const [draftTitle, setDraftTitle] = useState("");
  const [draftType, setDraftType] = useState("Movie");

  // Handler: When user clicks "Done" on the active input
  const handleAddToQueue = (e) => {
    e.preventDefault();
    if (!draftTitle.trim()) return;

    const newItemId = Date.now(); // unique ID

    // A. Add to queue immediately with isFetching: true
    const newItem = {
      id: newItemId,
      title: draftTitle.trim(),
      type: draftType,
      isEditing: false,
      isFetching: true,
      hasMetadata: false,
    };

    setQueue((prevQueue) => [...prevQueue, newItem]);

    // B. Reset only the active bottom input
    setDraftTitle("");

    // C. Simulate Background AI Fetching (Takes 2 seconds)
    setTimeout(() => {
      setQueue((prevQueue) =>
        prevQueue.map((item) =>
          item.id === newItemId
            ? { ...item, isFetching: false, hasMetadata: true }
            : item
        )
      );
    }, 2000);
  };

  // Handler: Toggle inline editing for an item in the stack
  const toggleEditItem = (id) => {
    setQueue((prevQueue) =>
      prevQueue.map((item) =>
        item.id === id ? { ...item, isEditing: !item.isEditing } : item
      )
    );
  };

  // Handler: Update title of an existing stacked item
  const handleItemTitleChange = (id, newTitle) => {
    setQueue((prevQueue) =>
      prevQueue.map((item) =>
        item.id === id ? { ...item, title: newTitle } : item
      )
    );
  };

  // Handler: Update media type of an existing stacked item
  const handleItemTypeChange = (id, newType) => {
    setQueue((prevQueue) =>
      prevQueue.map((item) =>
        item.id === id ? { ...item, type: newType } : item
      )
    );
  };

  return (
    <div className="max-w-3xl mx-auto px-6 py-10">
      {/* Top Header with Back Button */}
      <div className="flex items-center justify-between mb-8">
        <div>
          <button
            onClick={onBackToCatalogue}
            className="text-xs font-semibold text-neutral-400 hover:text-white flex items-center gap-2 mb-2 transition-colors"
          >
            ← Back to Catalogue
          </button>
          <h1 className="text-3xl font-extrabold text-white tracking-tight">
            Add Media Batch
          </h1>
          <p className="text-xs text-neutral-400 mt-1">
            Quickly queue items. AI will fetch metadata in the background as you type.
          </p>
        </div>

        {/* Global Save Button */}
        <button
          disabled={queue.length === 0}
          className="bg-white hover:bg-neutral-200 disabled:opacity-30 disabled:cursor-not-allowed text-black text-xs font-bold px-5 py-2.5 rounded-full shadow-lg transition-all"
        >
          Review & Save ({queue.length})
        </button>
      </div>

      {/* THE STACK: Previously Added Items */}
      <div className="flex flex-col gap-3 mb-4">
        {queue.map((item, index) => (
          <div
            key={item.id}
            className="flex items-center justify-between bg-neutral-900/90 border border-white/10 rounded-2xl px-5 py-3.5 transition-all hover:border-white/20"
          >
            {/* Left: Number + Title (Clickable for inline edit) */}
            <div className="flex items-center gap-3 flex-1 mr-4">
              <span className="text-xs font-mono text-neutral-500 w-4">
                {index + 1}.
              </span>

              {item.isEditing ? (
                <input
                  type="text"
                  value={item.title}
                  onChange={(e) => handleItemTitleChange(item.id, e.target.value)}
                  onBlur={() => toggleEditItem(item.id)}
                  autoFocus
                  className="bg-black border border-white/20 rounded-lg px-3 py-1 text-sm text-white focus:outline-none focus:border-white flex-1"
                />
              ) : (
                <span
                  onClick={() => toggleEditItem(item.id)}
                  title="Click to edit title"
                  className="text-sm font-semibold text-white cursor-pointer hover:underline decoration-neutral-500 underline-offset-4"
                >
                  {item.title}
                </span>
              )}
            </div>

            {/* Middle: Type Selector */}
            <select
              value={item.type}
              onChange={(e) => handleItemTypeChange(item.id, e.target.value)}
              className="bg-neutral-800 text-neutral-300 text-xs font-medium rounded-lg px-2.5 py-1.5 border border-white/5 mr-4 focus:outline-none"
            >
              <option value="Movie">Movie</option>
              <option value="Show">Show</option>
              <option value="Anime">Anime</option>
              <option value="Book">Book</option>
            </select>

            {/* Right: Metadata Status Indicator */}
            <div className="flex items-center gap-2 min-w-[100px] justify-end">
              {item.isFetching ? (
                <div className="flex items-center gap-2 text-neutral-500 text-xs">
                  <span className="animate-spin inline-block">🔄</span>
                  <span>Metadata</span>
                </div>
              ) : item.hasMetadata ? (
                <div className="flex items-center gap-1.5 text-xs text-white font-semibold">
                  <span className="w-2 h-2 rounded-full bg-emerald-400"></span>
                  <span>Metadata</span>
                </div>
              ) : null}
            </div>
          </div>
        ))}
      </div>

      {/* ACTIVE INPUT ROW: For typing the next media */}
      <form
        onSubmit={handleAddToQueue}
        className="flex items-center gap-3 bg-black/60 border border-dashed border-white/20 rounded-2xl p-2 pl-4 focus-within:border-white/50 transition-all"
      >
        <input
          type="text"
          placeholder="Enter title and press enter (e.g. Blade Runner)..."
          value={draftTitle}
          onChange={(e) => setDraftTitle(e.target.value)}
          className="bg-transparent text-sm text-white placeholder-neutral-500 focus:outline-none flex-1"
        />

        <select
          value={draftType}
          onChange={(e) => setDraftType(e.target.value)}
          className="bg-neutral-900 text-neutral-300 text-xs font-medium rounded-xl px-3 py-2 border border-white/10 focus:outline-none"
        >
          <option value="Movie">Movie</option>
          <option value="Show">Show</option>
          <option value="Anime">Anime</option>
          <option value="Book">Book</option>
        </select>

        <button
          type="submit"
          className="bg-white hover:bg-neutral-200 text-black text-xs font-bold px-4 py-2 rounded-xl transition-all shadow-sm active:scale-95"
        >
          + Done
        </button>
      </form>
    </div>
  );
}
export default AddMediaPage;