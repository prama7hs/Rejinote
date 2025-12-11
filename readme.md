# Rejinote

A SwiftUI journaling app built with **SwiftData**, **MVVM**, and the **Repository pattern**.  
Users can create, edit, view, and delete journal entries stored locally on device.

---
## 📸 Screenshots

### Initial Home Screen
<img src="Rejinote/Screenshots/img1.png" width="150">

### Add / Edit Entry Sheet
<img src="Rejinote/Screenshots/img1.png" width="150">

### Journal Entries
<img src="Rejinote/Screenshots/img1.png" width="150">

---

## ✨ Features
- Local persistence using **SwiftData**
- Create, update, delete journal entries
- Clean architecture: **View → ViewModel → Repository**
- Each entry includes: `id`, `postDate`, `content`, `wellBeingRating`

---

## 🧱 Project Structure

### **Models**
- `JournalEntry` — domain model used by UI  
- `JournalEntryLocalModel` — `@Model` stored by SwiftData  

### **Repository**
`LocalJournalEntryRepository`  
- Responsible for all CRUD operations  
- Converts between domain model and SwiftData model  
- Runs inside `@ModelActor` for thread safety  

### **ViewModel**
`HomeViewModel`  
- Holds published UI state (`journalEntries`, `journalContent`, `rating`)  
- Calls repository methods  
- Updates SwiftUI views using `@Published`

### **Views**
`HomeView`  
- Displays list of entries  
- Sheet for creating/updating entries  
- Handles empty state and loading spinner  

---
## ▶️ Requirements
- Xcode 15+  
- iOS 17+ (required for SwiftData)



