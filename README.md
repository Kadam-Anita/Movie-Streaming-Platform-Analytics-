# 🎬 Movie Streaming Platform Analytics

## 📌 Project Overview

This project focuses on analyzing a movie streaming platform dataset to extract meaningful insights about user behavior, content performance, and subscription patterns.

The analysis helps identify:

* Popular movies and genres
* Customer churn risk
* User engagement levels
* Monthly viewing trends

## 🎯 Objectives

* Analyze user watch history and subscriptions
* Identify high-performing content
* Segment users based on engagement
* Detect churn-prone users
* Generate business insights for decision-making

## 🛠️ Tools & Technologies

* MySQL
* SQL (Joins, CASE, GROUP BY, Window Functions, CTEs)

## 📂 Dataset

* File: `Streaming.sql`
* Contains:

  * Users
  * Movies
  * WatchHistory
  * Subscriptions
  * Ratings

## 📊 Key Analysis Performed

### 🔹 Basic Analysis

* Movies by genre
* Users by subscription type

### 🔹 Intermediate Analysis

* Genre-wise watch time
* Customer churn segmentation
* User engagement levels (Recency-based & RFM-based)

### 🔹 Advanced Analysis

* Movie ranking using window functions
* Engagement score calculation (RFM model)
* Monthly watch trends

## 📈 Key Features

### 🎬 Movie Ranking

* Identified top-performing movies using ranking functions

### 👥 User Segmentation

* Classified users into:

  * High Engagement
  * Medium Engagement
  * Low Engagement

### ⚠️ Churn Analysis

* Identified users likely to churn based on inactivity and subscription expiry

### 📅 Time-Based Insights

* Monthly trends of watch activity

## 💡 Key Insights

* Users with low engagement are more likely to churn
* Certain genres have significantly higher watch time
* High-frequency users contribute most to platform activity
* Recent activity strongly impacts engagement levels
