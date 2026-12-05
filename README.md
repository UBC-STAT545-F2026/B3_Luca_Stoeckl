# Alberta Wildfire Explorer

This R Shiny app, called **Alberta Wildfire Explorer**, lets users explore every wildfire recorded in Alberta, Canada, between 2006 and 2024. It uses the `wildfire` data set from the diversedata package (Government of Alberta), with about 26,500 fires in total. Users can filter fires by year range, fire size class and cause, then see the results as a plot, a table or a map.

There are three main features of this app:

- **FEATURE 1:** A bar chart showing the number of wildfires per cause (e.g., lightning, recreation, resident). It updates when the user changes the year range slider, selects size classes, or picks specific causes.
- **FEATURE 2:** An interactive table (built with the DT package) of the wildfires that match the user's filters, showing fire number, year, cause, size class and area burned. It updates with the same inputs and shows a message stating how many wildfires were found.
- **FEATURE 3:** An interactive map (built with the leaflet package) showing where the selected fires started, with clustered markers and popups. The plot, table and map are placed in separate tabs, and a download button saves the filtered fires as a CSV file.

You can test out the app for yourself at [https://lucastoeckl.shinyapps.io/wildfire_app/](https://lucastoeckl.shinyapps.io/wildfire_app/)

## Run it locally

```r
install.packages(c("shiny", "dplyr", "ggplot2", "DT", "leaflet", "pak"))
pak::pak("diverse-data-hub/diversedata")
shiny::runApp("wildfire_app")
```

## Note

This app was built with Claude (Anthropic) as a learning example while auditing STAT 545. It is not graded coursework.
