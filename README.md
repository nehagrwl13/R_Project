🎓 AI Powered Student Performance Analysis System
📌 Project Overview
The AI Powered Student Performance Analysis System is an interactive web application built using R Shiny. It helps analyze and predict student performance based on academic and behavioral factors such as attendance, study hours, previous marks, and assignments.

The system also provides:
Performance prediction
Risk analysis
Personalized recommendations
Data visualization dashboards

🚀 Features
🔹 Prediction Module
Predicts student final marks using Linear Regression
Classifies performance:
Poor
Average
Good
Excellent
Shows:
Risk Level (High/Low)
Class Rank
Improvement Trend
Scholarship Eligibility
Weakest Subject Detection
AI-based Recommendations
🔹 Analytics Dashboard
📊 Study Hours vs Marks (Scatter Plot)
📊 Attendance vs Marks (Scatter Plot)
📊 Performance Distribution (Bar Chart)
📊 Correlation Heatmap
🧠 Technologies Used
R Programming
Shiny
shinydashboard
ggplot2
corrplot

📂 Dataset Information
Dataset Name: student.csv
Contains:
Attendance
Study Hours
Previous Marks
Assignments
Subject Marks (Math, Science, English, Computer)
Final Marks
Approximate Size: 100–500 records (can vary)

🖥️ How It Works
User enters student details
Model predicts final marks using:
Attendance
Study Hours
Previous Marks
Assignments
System analyzes:
Performance category
Risk level
Improvement trend
AI Advisor provides suggestions for improvement

📈 Model Used
Linear Regression Model
lm(Final_Marks ~ Attendance + Study_Hours + Previous_Marks + Assignments)

🎯 Key Insights
Higher study hours → better performance
Attendance strongly impacts results
Previous marks help predict future outcomes
Weak subjects identified automatically

🏆 Output Example
Predicted Marks: 78
Performance: Good
Risk Level: Low
Rank: 5 / 100
Weak Subject: Math
Recommendation: Practice Algebra and Statistics

🔮 Future Enhancements
Add Machine Learning models (Random Forest, XGBoost)
Deploy on cloud (Shiny Server / AWS)
Add login system for students
Real-time database integration
