# ui.R

ui <- navbarPage(
  
  title = "Gag Grouper: Fisheries Management",
  
  id = "main_nav",
  
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly"
  ),
  
  header = tags$head(
    tags$link(
      rel = "stylesheet",
      type = "text/css",
      href = "styles.css"
    )
  ),
  
  # ==================================================
  # TAB 1: GAG GROUPER BACKGROUND
  # ==================================================
  
  tabPanel(
    title = "Gag Grouper Background",
    value = "background",
    
    fluidPage(
      
      h2("Gulf of Mexico Gag Grouper"),
      
      p(
        "Gag Grouper provides a useful case study for examining",
        "the interaction of biological, economic, and social",
        "considerations in fisheries management."
      ),
      
      p(
        "The fishery is subject to a rebuilding plan, environmental",
        "mortality associated with red tide, and management decisions",
        "affecting recreational fishing seasons and bag limits."
      ),
      
      # Gag Grouper photograph
      tags$div(
        style = "text-align: center; margin: 20px 0;",
        
        tags$img(
          src = "gag_grouper.jpg",
          style = paste(
            "width: 100%;",
            "max-width: 700px;",
            "height: auto;",
            "border-radius: 8px;"
          ),
          alt = "Gag Grouper recreational fishery"
        ),
        
        tags$p(
          "Gag Grouper recreational fishery",
          style = "font-style: italic; color: #666; margin-top: 8px;"
        )
      ),
      
      hr(),
      
      # Rebuilding plan
      card(
        card_header(
          h4("1. Rebuilding plan and harvest restrictions")
        ),
        
        lapply(
          gag_background$rebuilding$paragraphs,
          tags$p
        ),
        
        h5("Questions to consider"),
        
        tags$ul(
          lapply(
            gag_background$rebuilding$questions,
            tags$li
          )
        ),
        
        h5("Additional information"),
        
        tags$ul(
          lapply(
            gag_background$rebuilding$links,
            function(link) {
              tags$li(
                tags$a(
                  href = link$url,
                  target = "_blank",
                  link$label
                )
              )
            }
          )
        )
      ),
      
      br(),
      
      # Red tide
      card(
        card_header(
          h4("2. Red tide and natural mortality")
        ),
        
        lapply(
          gag_background$red_tide$paragraphs,
          tags$p
        ),
        
        h5("Questions to consider"),
        
        tags$ul(
          lapply(
            gag_background$red_tide$questions,
            tags$li
          )
        ),
        
        h5("Additional information"),
        
        tags$ul(
          lapply(
            gag_background$red_tide$links,
            function(link) {
              tags$li(
                tags$a(
                  href = link$url,
                  target = "_blank",
                  link$label
                )
              )
            }
          )
        )
      ),
      
      br(),
      
      # Season and bag limit
      card(
        card_header(
          h4("3. Recreational season length and bag limits")
        ),
        
        lapply(
          gag_background$season$paragraphs,
          tags$p
        ),
        
        h5("Questions to consider"),
        
        tags$ul(
          lapply(
            gag_background$season$questions,
            tags$li
          )
        ),
        
        h5("Additional information"),
        
        tags$ul(
          lapply(
            gag_background$season$links,
            function(link) {
              tags$li(
                tags$a(
                  href = link$url,
                  target = "_blank",
                  link$label
                )
              )
            }
          )
        )
      ),
      
      br(),
      
      p(
        class = "text-muted",
        "Background information is provided to establish context.",
        "Students should develop their own assessments of the",
        "direction and magnitude of impacts."
      )
    )
  ),
  
  
  # ==================================================
  # TAB 2: CLASS EXERCISE
  # ==================================================
  
  tabPanel(
    title = "Class Exercise",
    value = "exercise",
    
    page_sidebar(
      
      sidebar = sidebar(
        
        width = 340,
        
        h4("Management issue"),
        
        selectInput(
          inputId = "scenario",
          label = NULL,
          choices = scenario_choices,
          selected = "rebuilding"
        ),
        
        uiOutput("scenario_description"),
        
        hr(),
        
        h4("Group rationale"),
        
        p(
          "Explain the reasoning behind your scores.",
          class = "text-muted"
        ),
        
        textAreaInput(
          inputId = "rationale",
          label = NULL,
          placeholder = paste(
            "What drove your group's assessment?",
            "Which stakeholders or trade-offs mattered most?"
          ),
          width = "100%",
          height = "150px"
        ),
        
        hr(),
        
        actionButton(
          inputId = "reset",
          label = "Reset scores",
          class = "btn-outline-secondary"
        ),
        
        br(),
        br(),
        
        downloadButton(
          outputId = "download",
          label = "Download assessment",
          class = "btn-primary"
        )
      ),
      
      h3("Evaluate the impacts"),
      
      p(
        "For the selected management issue, score the anticipated",
        "biological, economic, and social impacts over three time",
        "horizons. Use -5 for a very negative impact, 0 for neutral,",
        "and +5 for a very positive impact."
      ),
      
      p(
        class = "text-muted",
        "Scores are subjective group assessments, not measured estimates."
      ),
      
      layout_columns(
        
        col_widths = c(4, 4, 4),
        
        card(
          card_header("Short term — 1 year"),
          
          sliderInput(
            "bio_1", "Biological",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "econ_1", "Economic",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "social_1", "Social",
            min = -5, max = 5, value = 0, step = 1
          )
        ),
        
        card(
          card_header("Medium term — 4 years"),
          
          sliderInput(
            "bio_4", "Biological",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "econ_4", "Economic",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "social_4", "Social",
            min = -5, max = 5, value = 0, step = 1
          )
        ),
        
        card(
          card_header("Long term — 10 years"),
          
          sliderInput(
            "bio_10", "Biological",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "econ_10", "Economic",
            min = -5, max = 5, value = 0, step = 1
          ),
          
          sliderInput(
            "social_10", "Social",
            min = -5, max = 5, value = 0, step = 1
          )
        )
      ),
      
      hr(),
      
      card(
        card_header("Impact trajectories"),
        
        plotOutput(
          outputId = "assessment_plot",
          height = "420px"
        )
      )
    )
  ),
  
  
  # ==================================================
  # TAB 3: NATIONAL STANDARDS
  # ==================================================
  
  tabPanel(
    title = "National Standards",
    value = "standards",
    
    fluidPage(
      
      h2("The Ten National Standards"),
      
      p(
        "The Magnuson-Stevens Fishery Conservation and",
        "Management Act establishes ten national standards",
        "that guide federal fisheries conservation and management."
      ),
      
      p(
        "Fishery management plans and implementing regulations",
        "must be consistent with these standards."
      ),
      
      br(),
      
      lapply(
        national_standards,
        function(standard) {
          
          card(
            class = "standard-card",
            
            card_header(
              h4(
                paste0(
                  "National Standard ",
                  standard$number,
                  ": ",
                  standard$title
                )
              )
            ),
            
            p(standard$description)
          )
        }
      ),
      
      br(),
      
      card(
        card_header(
          h4("Magnuson-Stevens Act")
        ),
        
        p(
          "Read more about the federal law governing marine",
          "fisheries management in the United States."
        ),
        
        tags$a(
          href = "https://www.fisheries.noaa.gov/topic/laws-policies/magnuson-stevens-act",
          target = "_blank",
          class = "btn btn-primary",
          "Magnuson-Stevens Act — NOAA Fisheries"
        ),
        
        br(),
        br(),
        
        tags$a(
          href = "https://www.fisheries.noaa.gov/national/laws-policies/national-standard-guidelines",
          target = "_blank",
          "NOAA Fisheries — National Standard Guidelines"
        )
      )
    )
  )
)