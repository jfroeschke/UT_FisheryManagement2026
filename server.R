# server.R

server <- function(input, output, session) {
  
  # --------------------------------------------------
  # 1. Display the selected issue description
  # --------------------------------------------------
  
  output$scenario_description <- renderUI({
    
    req(input$scenario)
    
    tags$div(
      class = "scenario-description",
      tags$p(scenario_descriptions[[input$scenario]])
    )
    
  })
  
  
  # --------------------------------------------------
  # 2. Collect the nine impact scores
  # --------------------------------------------------
  
  assessment_scores <- reactive({
    
    req(
      input$bio_1,
      input$econ_1,
      input$social_1,
      input$bio_4,
      input$econ_4,
      input$social_4,
      input$bio_10,
      input$econ_10,
      input$social_10
    )
    
    tibble(
      
      dimension = rep(
        c("Biological", "Economic", "Social"),
        each = 3
      ),
      
      time_horizon = rep(
        c("1 year", "4 years", "10 years"),
        times = 3
      ),
      
      score = c(
        
        input$bio_1,
        input$bio_4,
        input$bio_10,
        
        input$econ_1,
        input$econ_4,
        input$econ_10,
        
        input$social_1,
        input$social_4,
        input$social_10
        
      )
      
    ) %>%
      
      mutate(
        
        time_horizon = factor(
          time_horizon,
          levels = c("1 year", "4 years", "10 years")
        ),
        
        dimension = factor(
          dimension,
          levels = c("Biological", "Economic", "Social")
        )
        
      )
    
  })
  
  
  # --------------------------------------------------
  # 3. Generate the impact plot
  # --------------------------------------------------
  
  output$assessment_plot <- renderPlot({
    
    make_impact_plot(assessment_scores())
    
  })
  
  
  # --------------------------------------------------
  # 4. Reset all scores to zero
  # --------------------------------------------------
  
  observeEvent(input$reset, {
    
    slider_ids <- c(
      
      "bio_1", "bio_4", "bio_10",
      "econ_1", "econ_4", "econ_10",
      "social_1", "social_4", "social_10"
      
    )
    
    lapply(slider_ids, function(id) {
      
      updateSliderInput(
        session,
        inputId = id,
        value = 0
      )
      
    })
    
  })
  
  
  # --------------------------------------------------
  # 5. Download the assessment as CSV
  # --------------------------------------------------
  
  output$download <- downloadHandler(
    
    filename = function() {
      
      paste0(
        "gag_grouper_assessment_",
        input$scenario,
        "_",
        Sys.Date(),
        ".csv"
      )
      
    },
    
    content = function(file) {
      
      scores <- assessment_scores()
      
      # Convert the selected scenario key to its label
      scenario_label <- names(scenario_choices)[
        match(input$scenario, scenario_choices)
      ]
      
      download_data <- scores %>%
        
        mutate(
          scenario = scenario_label,
          rationale = input$rationale,
          .before = 1
        ) %>%
        
        select(
          scenario,
          rationale,
          dimension,
          time_horizon,
          score
        )
      
      write.csv(
        download_data,
        file,
        row.names = FALSE,
        na = ""
      )
      
    }
    
  )
  
}