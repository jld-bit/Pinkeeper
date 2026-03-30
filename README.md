# PinKeeper (SwiftUI iPhone App)

This repository contains a complete SwiftUI codebase for **PinKeeper**, an iPhone app that helps users save and revisit exact places.

## Features implemented
- Save current GPS location
- Reverse geocode to readable address
- Add custom place name, notes, category, photo
- Save favorite places
- View all saved places in list and map tabs
- Search by name or category
- Edit or delete saved places
- Navigate to a place in Apple Maps
- Local persistence via SwiftData

## Project structure

```text
PinKeeper/
  PinKeeperApp.swift
  Models/
    SavedPlace.swift
  Managers/
    LocationManager.swift
    StorageManager.swift
  ViewModels/
    PlacesViewModel.swift
  Views/
    RootTabView.swift
    HomeView.swift
    SavedPlacesView.swift
    PlaceCardView.swift
    AllPinsMapView.swift
    FavoritesView.swift
    PlaceDetailView.swift
    EditPlaceView.swift
  Resources/
    Info.plist
```

## Running in Xcode
1. Create a new **iOS App** project in Xcode named `PinKeeper` using **SwiftUI** and **SwiftData**.
2. Replace generated source files with the files from this repository.
3. Ensure `NSLocationWhenInUseUsageDescription` from `Resources/Info.plist` is included in your target Info settings.
4. Build and run on an iPhone or iPhone simulator.

> Note: Photos and location permissions require simulator/device privacy settings.
