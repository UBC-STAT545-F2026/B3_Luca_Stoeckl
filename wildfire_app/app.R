# Alberta Wildfire Explorer
# Shiny app exploring Alberta wildfires 2006-2024
# Data: diversedata::wildfire (Government of Alberta, Open Government Licence - Alberta)
#
# Built with Claude (AI) as a learning/audit example, not as graded coursework.

# ---- 1. Packages --------------------------------------------------------------
# shiny = the app framework, dplyr = filtering, ggplot2 = the plot,
# DT = interactive table, leaflet = interactive map, diversedata = the data.
library(shiny)
library(dplyr)
library(ggplot2)
library(DT)
library(leaflet)
library(diversedata)

# ---- 2. Prepare the data (runs once when the app starts) ----------------------
# Code outside ui/server runs only once, so data cleaning belongs here.
data("wildfire", package = "diversedata")

fires <- wildfire |>
  mutate(
    year          = as.integer(year),
    general_cause = as.character(general_cause),
    size_class    = as.character(size_class)
  ) |>
  filter(!is.na(year), !is.na(size_class), !is.na(general_cause))

# Alberta's official size classes, so the checkboxes show readable labels.
size_labels <- c(
  A = "A: up to 0.1 ha",
  B = "B: 0.1 - 4 ha",
  C = "C: 4 - 40 ha",
  D = "D: 40 - 200 ha",
  E = "E: over 200 ha"
)
size_choices <- sort(unique(fires$size_class))
# checkboxGroupInput uses the names as labels and the values as data values.
names(size_choices) <- ifelse(size_choices %in% names(size_labels),
                              size_labels[size_choices],
                              size_choices)

cause_choices <- sort(unique(fires$general_cause))
year_min <- min(fires$year)
year_max <- max(fires$year)

fire_colour <- "#B5452B"

# ---- 3. User interface ----------------------------------------------------------
# The UI only describes the layout: where inputs go and where outputs appear.
# Each input gets an ID (e.g. "yearInput") that the server reads as input$yearInput.
ui <- fluidPage(

  titlePanel("Alberta Wildfire Explorer (2006-2024)"),

  p("This app lets you explore every wildfire recorded in Alberta, Canada,
    between 2006 and 2024, using the wildfire data set from the diversedata
    package (Government of Alberta)."),
  p(strong("How to use it:"), "pick a range of years, the fire size classes
    you are interested in and, optionally, specific causes. The plot, table
    and map all update automatically. Use the tabs to switch between them,
    and the button to download the fires you selected as a CSV file."),
  hr(),

  sidebarLayout(
    sidebarPanel(
      # Two values in `value` turn the slider into a range slider.
      sliderInput(
        "yearInput", "Years:",
        min = year_min, max = year_max,
        value = c(year_min, year_max),
        step = 1, sep = ""          # sep = "" avoids "2,006"
      ),
      checkboxGroupInput(
        "sizeInput", "Fire size class (area burned):",
        choices  = size_choices,
        selected = size_choices
      ),
      selectInput(
        "causeInput", "Causes (leave empty for all):",
        choices  = cause_choices,
        multiple = TRUE
      ),
      downloadButton("downloadData", "Download selected fires (CSV)")
    ),

    mainPanel(
      h4(textOutput("countText")),
      tabsetPanel(
        tabPanel("Plot",  plotOutput("causePlot", height = "500px")),
        tabPanel("Table", DT::DTOutput("fireTable")),
        tabPanel("Map",   leafletOutput("fireMap", height = 550))
      )
    )
  )
)

# ---- 4. Server ---------------------------------------------------------------------
# The server computes outputs from inputs. Whenever an input changes, every output
# that depends on it re-runs automatically ("reactivity").
server <- function(input, output, session) {

  # A reactive is a shared, cached result: filter once, reuse in plot, table,
  # map and download. Call it like a function: filtered().
  filtered <- reactive({
    data <- fires |>
      filter(
        year >= input$yearInput[1],
        year <= input$yearInput[2],
        size_class %in% input$sizeInput
      )
    # An empty cause selection means "all causes".
    if (length(input$causeInput) > 0) {
      data <- filter(data, general_cause %in% input$causeInput)
    }
    data
  })

  # Feature: live count of matching fires
  output$countText <- renderText({
    n <- nrow(filtered())
    paste0("We found ", format(n, big.mark = ","),
           ifelse(n == 1, " wildfire", " wildfires"),
           " matching your filters.")
  })

  # FEATURE 1: bar chart of fires per cause
  output$causePlot <- renderPlot({
    # validate/need shows a friendly message instead of an error when empty.
    validate(need(nrow(filtered()) > 0,
                  "No wildfires match your filters. Try selecting more size classes or years."))

    filtered() |>
      count(general_cause) |>
      ggplot(aes(x = reorder(general_cause, n), y = n)) +
      geom_col(fill = fire_colour) +
      coord_flip() +
      labs(
        x = NULL,
        y = "Number of wildfires",
        title = paste0("Alberta wildfires by cause, ",
                       input$yearInput[1], "-", input$yearInput[2])
      ) +
      theme_minimal(base_size = 14)
  })

  # FEATURE 2: interactive table (sortable, searchable via DT)
  output$fireTable <- DT::renderDT({
    filtered() |>
      select(fire_number, year, general_cause, size_class, current_size) |>
      DT::datatable(
        rownames = FALSE,
        colnames = c("Fire number", "Year", "Cause", "Size class", "Area burned (ha)"),
        options  = list(pageLength = 10)
      )
  })

  # FEATURE 3: interactive map of fire locations
  output$fireMap <- renderLeaflet({
    points <- filtered() |>
      filter(!is.na(latitude), !is.na(longitude))
    validate(need(nrow(points) > 0, "No wildfires with coordinates match your filters."))

    leaflet(points) |>
      addTiles() |>
      addCircleMarkers(
        lng = ~longitude, lat = ~latitude,
        radius = 5, stroke = FALSE,
        fillColor = fire_colour, fillOpacity = 0.7,
        popup = ~paste0("<b>Fire ", fire_number, "</b><br>",
                        "Year: ", year, "<br>",
                        "Cause: ", general_cause, "<br>",
                        "Area burned: ", current_size, " ha"),
        # Clustering keeps the map fast with thousands of points.
        clusterOptions = markerClusterOptions()
      )
  })

  # Extra: download the filtered rows as CSV
  output$downloadData <- downloadHandler(
    filename = function() {
      paste0("alberta_wildfires_", input$yearInput[1], "_", input$yearInput[2], ".csv")
    },
    content = function(file) {
      write.csv(filtered(), file, row.names = FALSE)
    }
  )
}

# ---- 5. Run the app ----------------------------------------------------------------
shinyApp(ui = ui, server = server)
