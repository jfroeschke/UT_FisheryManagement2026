# R/scenarios.R

# --------------------------------------------------
# Exercise topics
# --------------------------------------------------

scenario_choices <- c(
  "Rebuilding plan and harvest restrictions" = "rebuilding",
  "Red tide and natural mortality" = "red_tide",
  "Season length and bag-limit alternatives" = "season"
)

scenario_descriptions <- list(
  
  rebuilding = paste(
    "Evaluate the biological, economic, and social effects",
    "of continuing the Gag Grouper rebuilding plan. Consider",
    "the effects of reduced harvest on stock recovery, fishing",
    "opportunities, businesses, and fishing communities."
  ),
  
  red_tide = paste(
    "Evaluate the effects of a red tide event that causes",
    "additional natural mortality in Gag Grouper. Consider",
    "how environmental mortality may interact with fishing",
    "mortality, rebuilding objectives, and fishing-dependent",
    "businesses and communities."
  ),
  
  season = paste(
    "Compare the current approach of a short recreational",
    "season with an alternative that reduces the bag limit",
    "in an effort to extend the season. Consider whether",
    "the alternative changes total harvest, the distribution",
    "of fishing opportunities, or the economic and social",
    "benefits of the fishery."
  )
)


# --------------------------------------------------
# Background material
# --------------------------------------------------

gag_background <- list(
  
  rebuilding = list(
    title = "1. Rebuilding plan and harvest restrictions",
    
    paragraphs = c(
      paste(
        "The SEDAR 72 stock assessment determined that Gulf",
        "Gag Grouper was overfished and experiencing overfishing.",
        "The assessment also identified a very low proportion",
        "of males in the population, raising concerns about",
        "reproductive capacity."
      ),
      
      paste(
        "Reef Fish Amendment 56 established an 18-year",
        "rebuilding timeline, revised catch limits and sector",
        "allocations, and changed the recreational season",
        "opening to September 1. The allocation was revised",
        "to 65% recreational and 35% commercial."
      ),
      
      paste(
        "The rebuilding strategy is intended to reduce fishing",
        "mortality and allow the stock to recover. However,",
        "harvest restrictions can reduce fishing opportunities",
        "and affect recreational anglers, commercial harvesters,",
        "charter and headboat operators, and coastal businesses."
      )
    ),
    
    questions = c(
      "What are the immediate costs and potential long-term benefits of rebuilding?",
      "Who bears the costs of reduced harvest across recreational and commercial sectors?",
      "Does biological recovery necessarily result in economic or social recovery?"
    ),
    
    links = list(
      list(
        label = "Gulf Council — Reef Fish Amendment 56",
        url = "https://gulfcouncil.org/amendments/reef-fish-amendment-56/"
      ),
      list(
        label = "NOAA Fisheries — Amendment 56 implementation",
        url = "https://www.fisheries.noaa.gov/bulletin/changes-catch-levels-sector-allocations-recreational-accountability-measures"
      )
    )
  ),
  
  red_tide = list(
    title = "2. Red tide and natural mortality",
    
    paragraphs = c(
      paste(
        "Red tide is an environmental source of mortality",
        "that can affect Gag Grouper independently of fishing.",
        "The SEDAR 72 assessment included an ecosystem-based",
        "analysis of red tide mortality when evaluating the",
        "stock. Historical events considered in the assessment",
        "included 2005, 2014, and 2018."
      ),
      
      paste(
        "Environmental mortality presents a challenge for",
        "fisheries management. Fishing restrictions can reduce",
        "fishing mortality, but they cannot prevent mortality",
        "caused by environmental events. Such events may",
        "complicate projections of stock recovery and the",
        "evaluation of rebuilding progress."
      ),
      
      paste(
        "Red tide can also affect fishing activity, seafood",
        "markets, tourism, and other businesses that depend",
        "on healthy coastal resources. These effects may occur",
        "at the same time that managers are implementing",
        "harvest restrictions."
      )
    ),
    
    questions = c(
      "How should managers account for environmental mortality when setting catch limits?",
      "Could red tide mortality slow rebuilding even when fishing mortality is reduced?",
      "How might an environmental event compound the economic and social effects of restrictive regulations?"
    ),
    
    links = list(
      list(
        label = "Gulf Council — June 2022 meeting summary",
        url = "https://gulfcouncil.org/june-2022-council-meeting-summary/"
      ),
      list(
        label = "SEDAR 72 — Gulf Gag Grouper assessment",
        url = "https://sedarweb.org/assessments/sedar-72/"
      )
    )
  ),
  
  season = list(
    title = "3. Recreational season length and bag limits",
    
    paragraphs = c(
      paste(
        "Amendment 56 changed the federal recreational",
        "Gag Grouper season opening to September 1. The",
        "recreational season closes when the annual catch",
        "target (ACT) is projected to be met. The intent",
        "was to shift fishing activity and manage harvest",
        "within the recreational catch target."
      ),
      
      paste(
        "Despite the revised season structure, recreational",
        "fishing opportunities can still be limited by short",
        "seasons. For example, NOAA announced that the 2026",
        "federal recreational season would open September 1",
        "and close October 1 based on projected harvest of",
        "the recreational ACT."
      ),
      
      paste(
        "One possible management alternative is to reduce",
        "the recreational bag limit in an effort to distribute",
        "harvest across more days and potentially extend the",
        "season. A lower bag limit could provide more days",
        "of access, but may reduce the number of fish retained",
        "per trip. The effects may differ among private anglers,",
        "charter operators, headboats, and coastal businesses."
      )
    ),
    
    questions = c(
      "Is a longer season with a lower bag limit preferable to a short season with a higher bag limit?",
      "Would the effects be different for private anglers, charter operators, and headboats?",
      "Would a lower bag limit reduce total harvest, or mainly change when harvest occurs?"
    ),
    
    links = list(
      list(
        label = "Gulf Council — Reef Fish Amendment 56",
        url = "https://gulfcouncil.org/amendments/reef-fish-amendment-56/"
      ),
      list(
        label = "NOAA Fisheries — 2026 Gag recreational season",
        url = "https://www.fisheries.noaa.gov/bulletin/noaa-fisheries-announces-2026-gag-recreational-season-federal-waters-gulf"
      )
    )
  )
)


# --------------------------------------------------
# National Standards
# --------------------------------------------------

national_standards <- list(
  
  list(
    number = 1,
    title = "Optimum Yield",
    description = paste(
      "Prevent overfishing while achieving, on a continuing",
      "basis, optimum yield from each fishery."
    )
  ),
  
  list(
    number = 2,
    title = "Scientific Information",
    description = paste(
      "Management decisions must be based on the best",
      "scientific information available."
    )
  ),
  
  list(
    number = 3,
    title = "Management Units",
    description = paste(
      "Manage individual stocks throughout their range",
      "and coordinate management of interrelated stocks."
    )
  ),
  
  list(
    number = 4,
    title = "Allocations",
    description = paste(
      "Allocations must be fair and equitable, reasonably",
      "calculated to promote conservation, and must not",
      "allow excessive shares."
    )
  ),
  
  list(
    number = 5,
    title = "Efficiency",
    description = paste(
      "Consider efficiency in the utilization of fishery",
      "resources, but economic allocation cannot be the",
      "sole purpose of conservation and management."
    )
  ),
  
  list(
    number = 6,
    title = "Variations and Contingencies",
    description = paste(
      "Take into account variations and contingencies",
      "in fisheries, fishery resources, and catches."
    )
  ),
  
  list(
    number = 7,
    title = "Costs and Benefits",
    description = paste(
      "Where practicable, minimize costs and avoid",
      "unnecessary duplication."
    )
  ),
  
  list(
    number = 8,
    title = "Communities",
    description = paste(
      "Consistent with conservation requirements, consider",
      "the importance of fishery resources to fishing",
      "communities, provide for their sustained participation,",
      "and minimize adverse economic impacts where practicable."
    )
  ),
  
  list(
    number = 9,
    title = "Bycatch",
    description = paste(
      "Where practicable, minimize bycatch and, when",
      "bycatch cannot be avoided, minimize its mortality."
    )
  ),
  
  list(
    number = 10,
    title = "Safety of Life at Sea",
    description = paste(
      "Where practicable, promote the safety of human",
      "life at sea."
    )
  )
)


# --------------------------------------------------
# Time horizons and impact dimensions
# --------------------------------------------------

time_horizons <- c(
  "Short term (1 year)" = "1 year",
  "Medium term (4 years)" = "4 years",
  "Long term (10 years)" = "10 years"
)

impact_dimensions <- c(
  "Biological",
  "Economic",
  "Social"
)