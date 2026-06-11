library(shiny)
library(shinydashboard)
library(ggplot2)
library(corrplot)

data <- read.csv("student.csv")

model <- lm(
  Final_Marks ~ Attendance +
    Study_Hours +
    Previous_Marks +
    Assignments,
  data = data
)

data$Performance <- cut(
  data$Final_Marks,
  breaks = c(0,50,70,85,100),
  labels = c("Poor","Average","Good","Excellent")
)

ui <- dashboardPage(
  
  dashboardHeader(
    title = "AI Student Performance Analysis System"
  ),
  
  dashboardSidebar(
    
    sidebarMenu(
      
      menuItem(
        "Prediction",
        tabName = "prediction",
        icon = icon("user-graduate")
      ),
      
      menuItem(
        "Analytics",
        tabName = "analytics",
        icon = icon("chart-line")
      )
      
    )
  ),
  
  dashboardBody(
    
    tabItems(
      
      tabItem(
        tabName = "prediction",
        
        fluidRow(
          
          valueBoxOutput("totalStudents"),
          valueBoxOutput("avgMarks"),
          valueBoxOutput("topMarks"),
          valueBoxOutput("passRate")
          
        ),
        
        fluidRow(
          
          box(
            width = 4,
            
            textInput(
              "student_name",
              "Student Name"
            ),
            
            textInput(
              "student_class",
              "Class"
            ),
            
            textInput(
              "roll_no",
              "Roll Number"
            ),
            
            numericInput(
              "attendance",
              "Attendance (%)",
              80
            ),
            
            numericInput(
              "study",
              "Study Hours",
              4
            ),
            
            numericInput(
              "previous",
              "Previous Marks",
              75
            ),
            
            numericInput(
              "assignments",
              "Assignments",
              8
            ),
            
            numericInput(
              "math",
              "Math",
              70
            ),
            
            numericInput(
              "science",
              "Science",
              70
            ),
            
            numericInput(
              "english",
              "English",
              70
            ),
            
            numericInput(
              "computer",
              "Computer",
              70
            ),
            
            actionButton(
              "predict",
              "Analyze Performance"
            )
            
          ),
          
          box(
            width = 8,
            
            h3("Student Analysis Report"),
            
            verbatimTextOutput("prediction"),
            
            h3("AI Academic Advisor"),
            
            verbatimTextOutput("advisor")
            
          )
          
        )
        
      ),
      
      tabItem(
        tabName = "analytics",
        
        fluidRow(
          
          box(
            width = 6,
            title = "Study Hours vs Marks",
            plotOutput("studyPlot")
          ),
          
          box(
            width = 6,
            title = "Attendance vs Marks",
            plotOutput("attendancePlot")
          )
          
        ),
        
        fluidRow(
          
          box(
            width = 6,
            title = "Performance Distribution",
            plotOutput("performancePlot")
          ),
          
          box(
            width = 6,
            title = "Correlation Heatmap",
            plotOutput("heatmap")
          )
          
        )
        
      )
      
    )
    
  )
  
)

server <- function(input, output){
  
  output$totalStudents <- renderValueBox({
    
    valueBox(
      nrow(data),
      "Total Students",
      icon = icon("users")
    )
    
  })
  
  output$avgMarks <- renderValueBox({
    
    valueBox(
      round(mean(data$Final_Marks),2),
      "Average Marks",
      icon = icon("calculator")
    )
    
  })
  
  output$topMarks <- renderValueBox({
    
    valueBox(
      max(data$Final_Marks),
      "Top Performer",
      icon = icon("trophy")
    )
    
  })
  
  output$passRate <- renderValueBox({
    
    valueBox(
      paste0(
        round(mean(data$Final_Marks >= 40)*100,1),
        "%"
      ),
      "Pass Percentage",
      icon = icon("check")
    )
    
  })
  
  observeEvent(input$predict, {
    
    new_student <- data.frame(
      
      Attendance = input$attendance,
      Study_Hours = input$study,
      Previous_Marks = input$previous,
      Assignments = input$assignments
      
    )
    
    predicted_marks <- round(
      predict(model,new_student),
      2
    )
    
    performance <- if(predicted_marks >= 85){
      "Excellent"
    }else if(predicted_marks >= 70){
      "Good"
    }else if(predicted_marks >= 50){
      "Average"
    }else{
      "Poor"
    }
    
    risk <- if(
      input$attendance < 70 ||
      input$study < 2 ||
      input$previous < 60
    ){
      "HIGH RISK"
    }else{
      "LOW RISK"
    }
    
    rank <- sum(
      data$Final_Marks >
        predicted_marks
    )+1
    
    improvement <- round(
      predicted_marks -
        input$previous,
      2
    )
    
    trend <- if(improvement > 0){
      "Improving"
    }else if(improvement < 0){
      "Declining"
    }else{
      "Stable"
    }
    
    scholarship <- if(
      input$attendance > 85 &&
      predicted_marks > 80
    ){
      "YES"
    }else{
      "NO"
    }
    
    subjects <- c(
      Math = input$math,
      Science = input$science,
      English = input$english,
      Computer = input$computer
    )
    
    weak_subject <- names(
      which.min(subjects)
    )
    
    recommendation <- switch(
      weak_subject,
      "Math" = "Practice Algebra and Statistics",
      "Science" = "Focus on concepts and diagrams",
      "English" = "Improve reading and writing skills",
      "Computer" = "Practice coding regularly"
    )
    
    badge <- if(
      performance == "Excellent"
    ){
      "Academic Star"
    }else if(
      performance == "Good"
    ){
      "Consistent Learner"
    }else if(
      performance == "Average"
    ){
      "Improving Student"
    }else{
      "Needs Support"
    }
    
    output$prediction <- renderText({
      
      paste(
        
        "Student Name:",
        input$student_name,
        
        "\nClass:",
        input$student_class,
        
        "\nRoll Number:",
        input$roll_no,
        
        "\n\nPredicted Marks:",
        predicted_marks,
        
        "\nPerformance:",
        performance,
        
        "\nRisk Level:",
        risk,
        
        "\nClass Rank:",
        rank,
        "/",
        nrow(data),
        
        "\nImprovement:",
        improvement,
        
        "\nTrend:",
        trend,
        
        "\nScholarship Eligible:",
        scholarship,
        
        "\nWeakest Subject:",
        weak_subject,
        
        "\nRecommendation:",
        recommendation,
        
        "\nBadge Earned:",
        badge
        
      )
      
    })
    
    output$advisor <- renderText({
      
      paste(
        
        "• Increase attendance above 80%",
        
        "\n• Study one extra hour daily",
        
        "\n• Focus more on",
        weak_subject,
        
        "\n• Complete assignments regularly",
        
        "\n• Revise previous weak topics"
        
      )
      
    })
    
  })
  
  output$studyPlot <- renderPlot({
    
    ggplot(
      data,
      aes(
        Study_Hours,
        Final_Marks
      )
    )+
      geom_point(size=3)+
      geom_smooth(method="lm")
    
  })
  
  output$attendancePlot <- renderPlot({
    
    ggplot(
      data,
      aes(
        Attendance,
        Final_Marks
      )
    )+
      geom_point(size=3)+
      geom_smooth(method="lm")
    
  })
  
  output$performancePlot <- renderPlot({
    
    ggplot(
      data,
      aes(
        Performance
      )
    )+
      geom_bar()
    
  })
  
  output$heatmap <- renderPlot({
    
    num_data <- data[,c(
      "Attendance",
      "Study_Hours",
      "Previous_Marks",
      "Assignments",
      "Math",
      "Science",
      "English",
      "Computer",
      "Final_Marks"
    )]
    
    corrplot(
      cor(num_data),
      method="color"
    )
    
  })
  
}

shinyApp(ui, server)