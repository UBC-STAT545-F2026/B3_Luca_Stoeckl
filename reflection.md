# Statement on Generative AI use

I was auditing STAT 545 and wanted to see how a Shiny app like this is built and deployed, so I used generative AI (Claude, Anthropic) for the whole project. Claude helped me pick the wildfire data set from the diversedata package, wrote app.R and the README, and walked me through running the app in RStudio, committing to GitHub and deploying to shinyapps.io. Because I did not write the code myself, this was mainly a demonstration for me rather than hands-on practice.

The parts where I learned the most were the problems along the way. My first runApp() call failed with "No Shiny application exists at the path", because R was still in the folder of an older project, so I learned that runApp() looks for the app folder relative to the working directory. My first rsconnect::setAccountInfo() call failed because I had copied the command before clicking "Show secret", so it still contained the placeholder `<SECRET>`. I also learned that a commit in RStudio only stays on my computer until I push it, and that the token and secret for shinyapps.io work like a password and should not be shared. Overall, having AI write everything got me a working app very quickly, but if I had to build one on my own, I would need to go back and write the code step by step to really understand it.

Example commands:

- Asked which data set to use and what the app should contain (plot, table, third feature)
- Asked what the error "No Shiny application exists at the path 'wildfire_app'" means and how to fix it
- Asked why rsconnect::setAccountInfo() said "You've copied and pasted the wrong thing"
- Asked how to commit and push the project from RStudio's Git tab, and how to edit the README on GitHub
