# 🎵 iTunes Song Search App

A SwiftUI-based iOS application that allows users to search songs using the iTunes Search API, preview tracks, and manage favourites with local persistence.

---

## 🚀 Features

### 🔎 Search
- Search songs by artist or track name
- Debounced API calls
- Infinite scroll pagination
- Loading & empty states
- Recent searches (last 5 stored locally)

### 🎧 Track Details
- Artwork
- Track name
- Artist
- Album
- Genre
- Release date
- Price
- 30-sec audio preview using AVPlayer

### ⭐ Favourites
- Add / Remove favourites
- Persisted locally using Core Data
- Separate Favourites tab
- Preview support from favourites
- Swipe-to-delete

---

## 🏗 Architecture

This project follows **MVVM architecture** with clean separation of concerns.

### Layers

- **View (SwiftUI)**
- **ViewModel (Business Logic & State)**
- **Repository Layer**
- **Core Data (Persistence)**
- **Network Layer (Async/Await)**

### Data Flow

API → DTO → Domain Model → View  
Core Data → Entity → Domain Model → View  

UI depends only on the **Domain Model**, not API DTOs or Core Data entities.

---

## 🌐 API

- iTunes Search API  
  https://itunes.apple.com/search

### Parameters Used
- term
- entity = song
- limit
- offset

---

## 🛠 Technologies Used

- SwiftUI
- MVVM
- Async/Await
- Core Data
- AVPlayer
- UserDefaults (Recent Searches)

---

## 📂 Project Structure
