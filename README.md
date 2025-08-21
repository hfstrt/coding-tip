# Coding Tip Flutter App

A Flutter application inspired by LinkedIn, Instagram, and YouTube, with real-time posts, messaging, notifications, and customizable themes.

---

## Table of Contents

1. [Overview](#overview)  
2. [Features](#features)  
3. [Getting Started](#getting-started)  
4. [Project Structure](#project-structure)  
5. [Theme & UI Guidelines](#theme--ui-guidelines)  
6. [How to Add New Features](#how-to-add-new-features)  
7. [Dependencies](#dependencies)  
8. [Screenshots](#screenshots)  

---

## Overview

This app allows users to:

- Create posts (text, images, videos, PDFs)  
- View real posts (feed)  
- Follow and unfollow other users  
- Chat with users  
- Receive notifications  
- Switch themes dynamically  
- Explore trending topics and search content  

---

## Features

### 1. Real Posts
- Users can post **text, images, videos, PDFs**.
- Real posts appear in a feed for all users.
- Each post shows **author, timestamp, content type, likes, comments**.

### 2. Follow/Unfollow
- Users can **follow** or **unfollow** other users.
- The feed dynamically updates based on followed users.

### 3. Messaging
- Private chat between users.
- Chat supports **text messages**, sent in real-time using GetX controllers.
- Chats include **timestamp, sender info, online status**.

### 4. Notifications
- Users get notified when:
  - Someone follows them.
  - Someone likes or comments on their post.
  - Someone sends a message.
- Notifications are expandable and mark as read when tapped.

### 5. Search
- Search users, posts, or topics.
- Shows **recent searches** and **suggested results** like LinkedIn/Instagram.

### 6. Theme
- Supports **dark and light modes**.
- Primary colors: Dark Red, White.
- All widgets should use **Theme.of(context)** for color consistency.

---

## Getting Started

### Prerequisites
- Flutter >= 3.7.0
- Dart SDK
- Firebase (optional, for real-time database & authentication)

### Installation
1. Clone the repository:
```bash
git clone https://github.com/yourusername/coding_tip.git
