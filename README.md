# FarmMate 🌾

FarmMate is a Flutter app built to help smallholder farmers keep track of their farms in a simple, organized way. It's designed with accessibility in mind, including support for both English and Twi.

## Features

- **Farm & Plot Management** — Add, view, and delete farms/plots, with data stored locally using SQLite
- **Weather Alerts** — Live weather updates powered by the Open-Meteo API
- **Farming Tips** — Categorized, expandable tips to guide farmers on best practices
- **Language Support** — Toggle between English and Twi for accessibility
- **Custom Theme** — Green/earth-tone design with rounded cards and styled navigation for a clean, farm-friendly look

## Tech Stack

- **Framework:** Flutter
- **Local Database:** sqflite (with sqflite_common_ffi for desktop support)
- **State Management:** provider
- **Networking:** http (Open-Meteo API for weather data)
- **Other Packages:** path, shared_preferences, intl

## Project Structure

The app follows a phased build:
1. Bottom navigation shell (Home / Farms / Weather / Tips / Settings)
2. Home dashboard + Farms screen with SQLite-backed add/delete
3. Weather screen (Open-Meteo API)
4. Tips screen with static, categorized content
5. Settings screen with English/Twi toggle (shared_preferences)
6. App-wide custom theming

## About This Project

FarmMate was built as a personal project to explore full-stack mobile development with Flutter — from local database design to API integration and UI/UX polish. It also served as a practical example for studying software quality concepts (ISO/IEC 25010) in coursework.

## Status

Actively maintained and improved as I continue learning Flutter and mobile app development.
