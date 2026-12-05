# Alberta Wildfire Explorer

This R Shiny app, called **Alberta Wildfire Explorer**, lets users explore every wildfire recorded in Alberta, Canada, between 2006 and 2024. It uses the `wildfire` data set from the [diversedata](https://diverse-data-hub.github.io/) package (Government of Alberta, Open Government Licence - Alberta). Users can filter fires by year range, size class and cause.

There are three main features of this app:

- **FEATURE 1:** A bar chart showing the number of wildfires per cause. It updates when the user changes the year range, size classes or causes.
- **FEATURE 2:** An interactive table (DT package) of the matching fires, with a live count ("We found N wildfires matching your filters"). It updates with the same inputs.
- **FEATURE 3:** An interactive leaflet map of where the selected fires started (with clustering and popups), plot/table/map in separate tabs, and a button to download the selected fires as a CSV file.

You can test out the app for yourself at [https://lucastoeckl.shinyapps.io/wildfire_app/](https://lucastoeckl.shinyapps.io/wildfire_app/)

## Files

- `wildfire_app/app.R` - the whole app (UI and server)

## Run it locally

```r
install.packages(c("shiny", "dplyr", "ggplot2", "DT", "leaflet", "pak"))
pak::pak("diverse-data-hub/diversedata")
shiny::runApp("wildfire_app")
```

## Note

This app was built with Claude (Anthropic) as a learning example while auditing STAT 545. It is not graded coursework.
