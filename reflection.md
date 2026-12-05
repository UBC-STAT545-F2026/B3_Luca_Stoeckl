## Generative AI Statement

Generative AI (through Claude, Anthropic) was used to help me complete this assignment in the following ways.

1. Choosing the data set and planning the app: Claude helped me pick the `wildfire` data set from the diversedata package and decide on the plot (wildfires per cause), the table and the third feature (a leaflet map, tabs and a CSV download).

2. Writing the code and text: Claude wrote `wildfire_app/app.R`, with comments explaining each step, as well as the README.

3. Running the app locally: I got the error "No Shiny application exists at the path 'wildfire_app'". Claude helped me see that R was still in the working directory of an older project, so `runApp()` could not find the app folder.

4. Deploying to shinyapps.io: my first `rsconnect::setAccountInfo()` call failed with "You've copied and pasted the wrong thing", because I had copied the command before clicking "Show secret", so it still contained the placeholder `<SECRET>`. After that, Claude pointed out that I had only logged in and still needed to run `rsconnect::deployApp("wildfire_app")`.

5. GitHub: Claude explained that files have to be staged in the Git tab (not the Files tab) and that a commit only reaches GitHub after pushing. Claude also put the final files on GitHub for me through the browser.

I was auditing STAT 545, so this project was a demonstration of how a Shiny app is built and deployed, not graded work. Generative AI was used to generate the code and text in this repository.

## Reflection

Because Claude wrote the code, I did not practise writing a Shiny app myself, so this was mainly a demonstration for me rather than hands-on learning. The parts where I learned the most were the errors along the way: that `runApp()` looks for the app folder relative to the working directory, that the shinyapps.io token and secret work like a password and should not be shared, and that a commit stays on my computer until I push it. Having AI do everything got me a working, deployed app very quickly, but if I had to build one on my own, I would need to go back and write the code step by step to really understand parts like `reactive()` and the server function.

Example commands:

- Asked which data set to use and what the app should contain (plot, table, third feature)
- Asked what the error "No Shiny application exists at the path 'wildfire_app'" means and how to fix it
- Asked why `rsconnect::setAccountInfo()` said "You've copied and pasted the wrong thing"
- Asked how to commit and push the project from RStudio's Git tab, and how to edit the README on GitHub
