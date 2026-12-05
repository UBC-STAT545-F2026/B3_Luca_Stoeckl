Generative AI Statement
I built this Shiny app and repository myself for STAT 545, using generative AI (Claude, Anthropic) selectively as a targeted debugging and development aid rather than having it generate the project:

Interactive table: I used Claude to help structure and refine the interactive table using the DT package.

Generative AI Statement
I built this Shiny app and repository for STAT 545, using generative AI (Claude, Anthropic) selectively as a targeted debugging and development aid rather than having it generate the project:

Interactive table: I used Claude to help structure and refine the interactive table using the DT packageDebugging deployment to shinyapps.io: Deployment is where AI helped most. My initial attempts to publish failed with a confusing "not a valid Quarto input document" error and later a "static content" error. Working through those messages with AI helped me diagnose that rsconnect::deployApp() expects a directory containing a file named app.R. I also tracked down an issue where app.R was nearly empty because I hadn't saved my changes before moving the file—something I caught by checking the file size with file.size().

I handled the dataset exploration, UI layout, plotting, mapping, and repository setup myself, turning to AI mainly when I hit unfamiliar error messages or wanted help with a specific piece of code.

Reflection
Debugging those deployment and file-structure errors taught me more about how Shiny apps are organized and hosted than lectures alone did—especially the practical differences between running an app locally in RStudio and publishing it to shinyapps.io. At the same time, leaning on AI for quick answers meant I occasionally pasted in snippets before reading through every line carefully, so I went back afterward to trace through core pieces like reactive() and downloadHandler() on my own. Overall, AI was most useful when I asked it to explain why an error happened rather than just asking it to rewrite the code.

I consent to the use of this anonymized reflection outside of this assignment.

Example commands
Asked what errors like "not a valid Quarto input document", "static content", and "appDir does not exist" mean and why my deployApp() calls were failing

Asked what was wrong with my folder structure when deployment failed (discovering I had an app.R file nested inside a folder also named app.R)

Asked how to configure column options and search/display behavior in a DT::datatable() output
