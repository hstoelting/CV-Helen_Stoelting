library(shiny)
library(bslib)

data.experience <- read.csv(file = file.path("data", "Experience.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.education <- read.csv(file = file.path("data", "Education.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.employment <- read.csv(file = file.path("data", "Employment.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.pubs <- read.csv(file = file.path("data", "CV_pubs.csv"))
data.conferences <- read.csv(file = file.path("data", "Conferences.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.prizes <- read.csv(file = file.path("data", "Prizes.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.skills <- read.csv(file = file.path("data", "Skills.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.commitment <- read.csv(file = file.path("data", "Commitment.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)
data.contact <- read.csv(file = file.path("data", "Contact.csv"), fileEncoding = "UTF-8", stringsAsFactors = FALSE)

#UI ---- 
ui <- page_navbar(
  theme = bs_theme(
    version = 5, 
    primary = "#006DAE",
    secondary = "#862164", 
    base_font = "Arial Narrow",
    heading_font = "Arial Narrow"
    # base_font = font_google("Roboto Condensed", local = TRUE),
    # heading_font = font_google("Roboto", local = TRUE)
  ), 
  #CSS styles ----
  tags$head(
    tags$style(
      HTML("body {font-size: 12px; }
    h5 { font-size: 12px; font-weight: bold; }
    h4 { font-size: 14px; font-weight: bold; margin-top: 0px; margin-bottom: 0px; }
    h3 { font-size: 16px; font-weight: bold; }
    h2 { font-size: 18px;  font-weight: bold; }
    h1 { font-size: 20px;  font-weight: bold; }
    t14 { font-size: 14px; }
    .exptype {font-size: 16px;  text-transform: uppercase; color: #006dae; margin-bottom: 0.5rem; }
    .exptitle {font-size: 14px; font-weight: 400;  }
    .expdate {color: #7F7F7F; font-size: 14px; font-weight: 100; }
    .expplace {color: #7F7F7F; font-size: 14px; font-weight: 200; }
    .exptext {font-size: 14px; }
    .edutitle {font-size: 16px;  font-weight: 600; color: #006dae;  }
    p.msg {font-size: 14px; line-height: 2; margin-bottom: 14px; font-weight: 500;   }
    .shiny-input-container input {font-size: 12px; }
    .shiny-text-output {font-size: 12px; text-align: center; font-weight: bold; }
    .selectize-input {font-size: 12px; }
    .selectize-dropdown {font-size: 12px; }
    .control-label {font-size: 13px; font-weight: 600; }
    .form-check-label{font-size: 13px; font-weight: 600; }
    .card-header{text-align: center; display: flex; justify-content: center; align-items: center; font-weight: bold; font-size: 14px; }
    .card-body{text-align: center; display: flex; flex-direction: column; justify-content: center}
    .navbar .nav-link{color: black; font-weight: 400; }
    .navbar .nav-link:hover {color: #862164; }
    .navbar .nav-link.active {color: #862164; font-weight: 700 !important; }
    .navcard-custom .card {background-color: white ; border-radius: 0px; padding: 0px ; border: 1px solid #F6F6F6; box-shadow: 2px 5px 2px #F6F6F6;  }
    .navcard-custom .nav-link{color: black; font-weight: 400; }
    .navcard-custom .nav-link:hover {color: #006dae; }
    .navcard-custom .nav-link.active {color: #006dae; font-weight: 700 !important; }
     .card-custom-home {background-color: #F6F6F6; border-radius: 0px; padding: 5px ; border: 1px solid #bebebe; box-shadow: 2px 5px 2px #bebebe;  }
    .card-custom-home .card-body {color: black; font-size: 14px; text-align: center; display: flex; flex-direction: column; justify-content: center}
    .card-custom-home .card-header {text-align: center; display: flex; justify-content: center; align-items: center; }
    .card-custom {background-color: #F6F6F6; border-radius: 0px; padding: 5px ; border: 1px solid #bebebe; box-shadow: 2px 5px 2px #bebebe; align-self: stretch; }
    .card-custom .card-body {color: black; font-size: 14px; text-align: left; display: flex; flex-direction: column; justify-content: flex-start; }
    .card-custom .card-header {text-align: center; display: flex; justify-content: center; align-items: center; min-height: 120px}
    .card-content {background-color: white ; border-radius: 0px; padding: 0px ; border: 1px solid #F6F6F6; box-shadow: 2px 5px 2px #F6F6F6; 
                  min-height: 0px; height: auto;  }
    .card-content .card-body {color: black; font-size: 14px; text-align: left; padding: 5px;  }
    .card-content .card-header {text-align: center; }
    .card-content-sm {background-color: white ; border-radius: 0px; padding: 0px ; border: 1px solid #F6F6F6; box-shadow: 2px 5px 2px #F6F6F6; 
                  min-height: 200px; height: auto;  }
    .card-content-sm .card-body {color: black; font-size: 14px; text-align: center; padding: 5px;  }
    .card-content-sm .card-header {text-align: center; }
    .button-grey {background-color: #006dae; font-size: 14px; text-align: center; color: white; border: none; 
                  border-radius: 1px; font-weight: 600; height: 60px; }
    .button-grey-sm {background-color: #006dae; font-size: 12px; text-align: center; color: white; border: none; 
                  border-radius: 1px; font-weight: 600; height: 30px; margin-bottom: 16px;  }
    .dt-button {background-color: #006dae; font-size: 12px; text-align: center; color: white; border: none; 
                  border-radius: 1px; font-weight: 600; height: 30px; margin-bottom: 16px;  }
    .dataTables_wrapper .dt-buttons {display: inline-block; margin-right: 15px; }
    .dataTables_filter {display: inline-block; float: right; }
    .flip-card {background-color: #F6F6F6; perspective: 1000px; cursor: pointer; width: 100%; max-width: 700px; min-height: 350px; 
                border-radius: 0px; padding: 5px ; border: 1px solid #bebebe; box-shadow: 2px 5px 2px #bebebe;  }
    .flip-card-inner {position: relative; width: 100%; height: 100%; transition: transform 0.6s; transform-style: preserve-3d; }
    .flip-card.flipped .flip-card-inner {transform: rotateY(180deg); }
    .flip-card-front, .flip-card-back {position: absolute; width:  100%; height: 100%; backface-visibility: hidden; 
                  background-color: white ; border-radius: 0px; padding: 15px ; border: 1px solid #F6F6F6; box-shadow: 2px 5px 2px #F6F6F6; 
                  box-sizing: border-box; 
                  display: flex; align-items: center; justify-contents: center; }
    .flip-card-back {transform: rotateY(180deg); flex-direction: column; }
    .flip-img {width: 100%; height: auto; max-height: 100%; object-fit: contain; display: block; }

         ")
    ),#tags$style
    tags$script(
      HTML("
     $(document).on('click', '.flip-card', function() {
      $(this).toggleClass('flipped');
    });
         ")#HTML
    ),#tags$script
    tags$link(
      rel = "icon", 
      type = "image/svg+xml",
      href = "favicon.svg"
    )#tags$link
  ), #$tags$head
  
  
  # App title ----
  title = tags$a(
    href = "#",
    onclick = "Shiny.setInputValue('logo_click', Date.now()); return false;",
    tags$img(
      src = "favicon.svg",
      height = "50px"
    )
  ),
  id = "main_nav",
  #tab 0: landing page ----
  nav_panel(
    title = "Home",
    fluidRow(
      layout_column_wrap(
        width = 1, 
        card(
          style = "padding-left: 20px; padding-right: 20px; padding-top: 10px; padding-bottom: 10px; ", 
          class = "card-custom-home", 
          card_header(
            style = "background-color: #006dae; color: white; font-size: 14px; font-weight: bold; border-radius: 0px;",
            "Curriculum Vitae of Dr Helen Stölting"),
          #height = 120,
          div(
            class = "exptext", 
            style = "text-align: left; ",
            tags$ul(
              tags$li("Passionate postdoctoral immunologist with a proven publication record across mucosal immunology, infection, and metabolic disease."),
              tags$li("Skilled in bridging wet-lab disease models with data-driven bioinformatic pipelines (R, omics analysis, Shiny)."),
              tags$li("Actively contributing to the ECR community in committee chair and member roles."),
              tags$li("Open to postdoctoral, fellowship, and industry roles focused on exciting, hypothesis-led, and data-driven immunology projects.")
              )
            )
            

          
          
        )#card
      ), #column 
      layout_column_wrap(
        width = "250px",
        gap = "15px", 
        card(
          class = "card-custom-home",
          height = 110,
          card_body(
            actionButton(
              "goexperience",
              "Research Experience",
              class = "button-grey",
              width = "100%", 
              icon = icon("vial-circle-check")
            )
            
          )#end of card_body
        ), #end of card
        card(
          class = "card-custom-home",
          height = 110,
          card_body(
            actionButton(
              "goeducation",
              "Education",
              class = "button-grey",
              width = "100%", 
              icon = icon("graduation-cap")
            )#end of actionButton
          )#end of card_body
        ), #end of card
        card(
          class = "card-custom-home", 
          card_body(
            height = 110,
            actionButton(
              "goemployment",
              "Employment History",
              class = "button-grey",
              width = "100%",
              icon = icon("briefcase")
            )#end of actionButton),
            
          )#card_body
        ),
        card(
          height = 110, 
          class = "card-custom-home", 
          card_body(
            actionButton(
              "gopublications", 
              "Publications", 
              class = "button-grey",
              width = "100%", 
              icon = icon("book")
            )
          )
        ), #card
        card(
          height = 50, 
          class = "card-custom-home", 
          card_body(
            actionButton(
              "gogrants", 
              "Grants, Awards and Prizes", 
              class = "button-grey",
              width = "100%", 
              icon = icon("trophy")
            )
          )
        ), #card
        card(
          height = 110, 
          class = "card-custom-home", 
          card_body(
            actionButton(
              "goconferences", 
              "Conferences and Meetings", 
              class = "button-grey",
              width = "100%", 
              icon = icon("person-chalkboard")
            )
          )
        ), #card
        
        card(
          height = 110,
          class = "card-custom-home", 
          card_body(
            actionButton(
              "goskills",
              "Skills",
              class = "button-grey",
              width = "100%", 
              icon = icon("wrench")
            )#end of actionButton
          )#card_body
          
        ), #card
        card(
          height = 110,
          class = "card-custom-home", 
          card_body(
            actionButton(
              "gocommitment",
              "Commitment",
              class = "button-grey",
              width = "100%", 
              icon = icon("hand-holding-heart")
            )#end of actionButton
          )#card_body
          
        ), #end of card#end of card
        card(
          height = 110,
          class = "card-custom-home", 
          card_body(
            actionButton(
              "gocontact",
              "Contact Info and References",
              class = "button-grey",
              width = "100%", 
              icon = icon("address-card")
            )#end of actionButton
          )#card_body
          
        )#end of card#end of card
      ) #end of column
      
    )#end of fluidRow
  ), #end of nav_panel 
  #tab 1: Research Experience ----
  nav_panel(
    title = "Research Experience", 
    div(
      uiOutput("experience")
    )
  ), #end of nav_panel
  nav_panel(
    title = "Education", 
    div(
      uiOutput("education")
    )
  ), #end of nav_panel
  nav_panel(
    title = "Employment",
    div(
      uiOutput("employment")
    )
  ), #end of nav_panel
  nav_panel(
    title = "Publications", 
    div(
      style = "margin-bottom: -25px; ",
      card(
        class = "card-content", 
        style = "min-height: 0px; justify-content: left; ", 
        div(
          class = "exptext",
          style = "font-weight: 600; ", 
          "External links: ",
          icon("google"),
          tags$a(
            href = "https://scholar.google.com/citations?user=gGL4jeIAAAAJ&hl=en", 
            target = "_blank", 
            "Google Scholar"
          ),
          " · ",
          icon("orcid"), 
          tags$a(
            href = "https://orcid.org/0000-0002-7830-2776", 
            target = "_blank", 
            "ORCiD"
          ), 
          uiOutput("pubs_last_updated")
        )
          
      )
    ), 
    div(
      uiOutput("publications")
    )
  ), 
  nav_panel(
    title = "Grants, Awards and Prizes", 
    div(
      uiOutput("prizes")
    )
  ), 
  nav_panel(
    title = "Conferences", 
    div(
      uiOutput("conferences")
    )
  ), 
  nav_panel(
    title = "Skills", 
    div(
      uiOutput("skills")
    )
  ), 
  nav_panel(
    title = "Commitment", 
    div(
      uiOutput("commitment")
    )
  ),
  nav_panel(
    title = "Contact and Refs",
    div(
      uiOutput("contact")
    )
  )
) #end of page_navbar



#server ---- 
server <- function (input, output, session){
  
  date_formatter <- function(date_str){ 
    # Pattern matches 3 letters, a hyphen, and 2 digits (e.g., "Jan-24")
    is_mmm_yy <- grepl("^[A-Za-z]{3}-[0-9]{2}$", date_str)
    ifelse(
      is_mmm_yy,
      # Convert "Jan-24" -> "01/2024"
      format(as.Date(paste0("01-", date_str), format = "%d-%b-%y"), "%m/%Y"),
      # Keep everything else ("2020-2022", "since 2023", etc.) as-is
      date_str
    )
  }
  format_authors <- function(authors, my_name) {
    
    author_list <- trimws(strsplit(authors, "; ")[[1]])
    
    formatted <- sapply(author_list, function(author) {
      if (grepl(my_name, author) == TRUE) {
        paste0("<strong><u style = 'color: #000000'>", author, "</u></strong>")
      } else {
        author
      }
    })
    
    HTML(paste(formatted, collapse = "; "))
  }
  get_year <- function(x) {
    
    x <- trimws(x)
    
    if(nchar(x) == 4){
      return(x)
    }
    else if(grepl("^\\d{4}-\\d{2}-\\d{2}", x)) {
      return(substr(x, 1, 4))
    }
    else if (grepl("^\\d{4}(-\\d{2})?$(-\\d{2})?$", x)) {
      # yyyy-mm OR yyyy
      return(substr(x, 1, 4))
    }
    
    else if (grepl("^\\d{2}/\\d{2}/\\d{2}$", x)) {
      # dd/mm/yy
      return(paste0("20", substr(x, 7, 8)))
    }
    
    
    else{NA_character_}
    
  }
  
  #actionButton observers ---- 
  observeEvent(input$logo_click, {
    updateNavbarPage(session, "main_nav", selected = "Home")
  })
  observeEvent(input$goexperience, {
    updateNavbarPage(session, "main_nav", selected = "Research Experience")
  })
  observeEvent(input$goeducation, {
    updateNavbarPage(session, "main_nav", selected = "Education")
  })
  observeEvent(input$goemployment, {
    updateNavbarPage(session, "main_nav", selected = "Employment")
  })
  observeEvent(input$gopublications, {
    updateNavbarPage(session, "main_nav", selected = "Publications")
  })
  observeEvent(input$gogrants, {
    updateNavbarPage(session, "main_nav", selected = "Grants, Awards and Prizes")
  })
  observeEvent(input$goconferences, {
    updateNavbarPage(session, "main_nav", selected = "Conferences")
  })
  observeEvent(input$goskills, {
    updateNavbarPage(session, "main_nav", selected = "Skills")
  })
  observeEvent(input$gocommitment, {
    updateNavbarPage(session, "main_nav", selected = "Commitment")
  })
  observeEvent(input$gocontact, {
    updateNavbarPage(session, "main_nav", selected = "Contact and Refs")
  })
  
  
  #research experience renderUI----
  make_exp_entry <- function(row) {
    
    card(
      class = "card-custom",
      card_header(
          div(
            tags$img(src = row$Logo, 
                     style = "height: 50px; width: auto; max-width: 100%; object-fit: contain;")
            )
        
      ),

      card_body(
        div(
          class = "edutitle", 
          row$Type), 
        div(
          class = "exptitle", 
          style = "font-weight: 600; ", 
          row$Title), 
        div(
          class = "expdate",
          date_formatter(row$From), 
          " – ", 
          date_formatter(row$To)),

        div(class = "expplace", 
            style = "color: #000000; ",
              HTML(gsub("\r?\n", "<br>", row$Place))
        ),
        p(
          row$Summary
        ),
        if(!is.na(row$Publications) & nzchar(row$Publications)){
          string <- strsplit(row$Publications, ";")[[1]]
          shortstring <- gsub(pattern = "doi.org/", replacement = "", x = string)
          print(string)
          print(shortstring)
          journals <- data.pubs$journal[match(shortstring, data.pubs$doi)]
          years <-  data.pubs$publication_date[match(shortstring, data.pubs$doi)]
          print(journals)
          print(years)
          div(div(
            class = "exptext", 
            "Publications from this experience"), 
              tags$ul(
                lapply(seq_along(string), function(i) {
                  tags$li(
                    tags$a(
                      href = paste0("https://", string[i]),
                      paste0(journals[i], " (", get_year(years[i]), ")"),
                      target = "_blank"
                    )
                  )
                })
              )
          )
        }
        
      )
    )
  }
  output$experience <- renderUI({
    
    expcards <- lapply(seq_len(nrow(data.experience)), function(i) {
      make_exp_entry(data.experience[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        expcards
      )
    )
  })
  
  
  #education----
  make_edu_entry <- function(row) {
    
    card(
      class = "card-custom", 
      card_header(
        div(
          tags$img(src = row$Logo, 
                   style = "height: 50px; width: auto; max-width: 100%; object-fit: contain;")
        )
        
      ),
      
      card_body(
        
        div(
          div(style = "min-height: 48px; ", 
            class = "edutitle", 
            row$Type, 
            row$Title), 
            div(class = "exptext",
                style = "color: #000000; font-weight: 300; ", 
                row$Uni), 
            div(
              class = "expdate",
              date_formatter(row$From), 
              " – ", 
              date_formatter(row$To))
            ), 
        div(class = "exptext", 
            "Thesis title:", 
            row$Thesis, 
            div(class = "expdate", "Supervised by:", 
            row$Supervisor)
            ),

        if(!is.na(row$Grade) & nzchar(row$Grade)){
          div(class = "exptext", 
              "Grade:", 
              row$Grade
          )
        } 
        ,div(class = "exptext", 
            HTML(gsub("\r?\n", "<br>", row$Info))
        )
    )
    )
  }
  
  output$education <- renderUI({
    
    educards <- lapply(seq_len(nrow(data.education)), function(i) {
      make_edu_entry(data.education[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        educards
      )
    )
  })
  #employment----
  make_emp_entry <- function(row) {
    
    card(
      class = "card-custom", 
      card_header(
        div(
          tags$img(src = row$Logo, 
                   style = "height: 50px; width: auto; max-width: 100%; object-fit: contain;")
        )
        
      ),
      
      card_body(
        
        div(
          div(style = "min-height: 48px; ", 
              class = "edutitle", 
              row$Title), 
          div(class = "exptext",
              style = "color: #000000; font-weight: 300; ", 
              row$Employer), 
          div(
            class = "expdate",
            date_formatter(row$From), 
            " – ", 
            date_formatter(row$To))
        ), 
        div(class = "expdate", 
            "Supervised by:", 
                row$Supervisor
        
        )
      )
    )
  }
  
  output$employment <- renderUI({
    
    empcards <- lapply(seq_len(nrow(data.employment)), function(i) {
      make_emp_entry(data.employment[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        empcards
      )
    )
  })
  
  #publications ----
  
  
  make_pub_entry <- function(row) {
    
    card(
      class = "card-custom", 
      card_header(
        div(
          div(
            tags$img(src = row$logo, style = "max-width: 100%; max-height: 80px; "))
          
        )
        
      ),
      
      card_body(
        
        div(
          div(
            class = "exptext",
            style = "font-weight: 600;  ", 
            row$journal, " · ",
            get_year(row$publication_date)
            ),
          div(style = "min-height: 48px; margin-bottom: 0.5rem; ", 
              class = "edutitle", 
              row$title), 
          
          
          div(class = "exptext",
              style = "color: #000000; ", 
              format_authors(row$authors, "lting"))
         
        ) ,
        if(row$type != "preprint"){
          div(class = "exptext", 
              style = "font-weight: 600; ", 
             paste0("Citations: ", row$cited_by, " · FWCI: ", signif(row$FWCI, 3))
             )
        }
        ,div(class = "exptext", 
             style = "color: #006dae; font-weight: 600; ", 
                  tags$a(
                    href = paste0("https://doi.org/", row$doi),
                    paste0("DOI: ", row$doi), 
                    target = "_blank"
                  )

            
        )
      )
    )
  }
  
  output$publications <- renderUI({
    
    pubcards <- lapply(seq_len(nrow(data.pubs)), function(i) {
      make_pub_entry(data.pubs[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        pubcards
      )
    )
  })
  
  output$pubs_last_updated <- renderUI({
    # Read from the saved text file created during fetch
    if (file.exists("data/pubs_last-updated.txt")) {
      last_date <- readLines("data/pubs_last-updated.txt", n = 1)
    } else {
      # Fallback to the CSV file's modified date
      last_date <- format(file.info("data/cv_pubs.csv")$mtime, "%H:%M, %d %B %Y")
    }
    
    tags$p(
      class = "expdate",
      paste("Last updated:", last_date)
    )
  })
  #conferences ----
  make_conf_entry <- function(row) {
    
    card(
      class = "card-custom", 
      card_header(
        div(
          div(
            tags$img(src = row$Logo, style = "max-width: 100%; max-height: 80px; "))
          
        )
        
      ), 
      
      card_body(
        
        div(
          div(
            class = "edutitle",
            style = "margin-bottom: 0.5rem;  ", 
            row$Event
          ),
          div(
            class = "exptext",
            date_formatter(row$Date), " · ", row$Location
          ),
          div(style = "font-weight: 600; margin-bottom: 0.5rem;  ", 
              class = "edutext", 
              row$Role), 

          if(nzchar(row$AdditionalNotes)){
            div(class = "expdate", 
                row$AdditionalNotes
            )
          } 
      )
    )
    )
    
  }
  
  output$conferences <- renderUI({
    
    confcards <- lapply(seq_len(nrow(data.conferences)), function(i) {
      make_conf_entry(data.conferences[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        confcards
      )
    )
  })
  
  #prizes ----
  # make_prize_entry <- function(row) {
  #   
  #   card(
  #     class = "card-custom", 
  #     card_header(
  #       style = "min-height: 10px;",
  #       div(
  #         div(
  #           class = "exptext",
  #           date_formatter(row$Date), " · ", row$Type
  #         )
  #         
  #       )
  #       
  #     ),
  #     
  #     card_body(
  #       
  #       div(
  #         div(
  #           class = "edutitle",
  #           style = "margin-bottom: 0.5rem;  ", 
  #           row$Title
  #         ),
  #         if(!is.na(row$Description)){
  #           div(class = "exptext", 
  #               style = "margin-top: 0.5rem;  ", 
  #               row$Description
  #           )
  #         }, 
  #         div(class = "exptext", 
  #             style = "margin-top: 0.5rem; margin-bottom: 0.5rem;  ", 
  #             "Value: ", row$Value),
  #         
  #         if(!is.na(row$Image)){
  #           div(
  #             tags$img(src = row$Image, style = "max-width: 100%; max-height: 150px; "))
  #         }
  #         
  #         
  #       )
  #     )
  #   )
  #   
  # }
  # 
  # output$prizes <- renderUI({
  #   
  #   prizecards <- lapply(seq_len(nrow(data.prizes)), function(i) {
  #     make_prize_entry(data.prizes[i, ])
  #   })
  #   
  #   do.call(
  #     layout_column_wrap,
  #     c(
  #       list(
  #         width = 250,
  #         style = "grid-auto-rows: auto;"
  #       ),
  #       prizecards
  #     )
  #   )
  # })
  make_prize_divs <- function(row) {
    
    div(
      style = "margin: 0px; padding: 0px; ",
      if(!is.na(row$Title)){
        div(
          class = "exptitle", 
          style = "font-weight: 600; margin-top: 0rem; ", 
          "▪ ", row$Title
        )
      }, 
      if(!is.na(row$Date)){
        div(
          class = "expdate", 
          date_formatter(row$Date)
        )
      },     
      if(!is.na(row$Description)){
        div(class = "exptext", 
            style = "margin-top: 0.5rem;  ", 
            row$Description
        )
      },
      if(!is.na(row$Value)){
        div(
          class = "exptext", 
          style = "font-weight: 400; color: #006dae; margin-bottom: 0rem; margin-top: 0.5rem;",  
          row$Value
        )
      }, 
      if(!is.na(row$Image)){
                  div(
                    tags$img(src = row$Image, style = "max-width: 100%; max-height: 150px; "))
                }
    )
    
  }
  
  output$prizes <- renderUI({
    message("starting output prizes")
    cats <- unique(as.character(data.prizes$Category))
    print(cats)
    # 1. Group data 
    # Preserve unique type order as factor levels
    data.prizes$Category <- factor(
      data.prizes$Category, 
      levels = cats
    )
    
    print(data.prizes)
    # Split data frame into a named list by Type
    grouped_prizes <- split(data.prizes, data.prizes$Category, drop = TRUE)
    grouped_prizes <- grouped_prizes[cats[cats %in% names(grouped_prizes)]]
    print(grouped_prizes)
    cards <- mapply(
      function(type_name, sub_df) {
        
        # Generate the list of row divs for this specific Type
        body_divs <- lapply(seq_len(nrow(sub_df)), function(i) {
          make_prize_divs(sub_df[i, ])
        })
        print(sub_df$Logo)
        # Construct the Card
        card(
          class = "card-custom", 
          card_header(
            div(
              div(
                tags$img(src = unique(sub_df$Logo), style = "max-width: 100%; height: 80px; ")
              )
            )
          ), 
          card_body(
            div(
              class = "edutitle", 
              type_name
            ),
            body_divs
          )
        )
      },
      names(grouped_prizes),
      grouped_prizes,
      SIMPLIFY = FALSE,
      USE.NAMES = FALSE
    )
    
    # Return the list of cards wrapped in a container
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        cards
      )
    )
  })
  #skills----
  output$skills <- renderUI({
    
    # 1. Group data by Category & Logo
    # Preserve unique category order
    unique_cats <- c("In vivo", "In vitro", "General", "Analysis", "Software", "Languages")

    # Group and aggregate descriptions into lists
    grouped_skills <- aggregate(
      Description ~ Category + Logo, 
      data = data.skills, 
      FUN = as.list
    )
    
    # Rename column to match original output
    names(grouped_skills)[names(grouped_skills) == "Description"] <- "Descriptions"
    
    # Set factor levels to maintain original category order
    grouped_skills$Category <- factor(grouped_skills$Category, levels = unique_cats)
    # Order the data frame rows by the factor levels
    grouped_skills <- grouped_skills[order(grouped_skills$Category), ]
    
    # 2. Map through each category to construct a bslib card
    skillcards <- mapply(
      function(Category, Logo, Descriptions) {
        card(
          class = "card-custom", 
          card_header(
            div(
              div(
                tags$img(src = Logo, style = "max-width: 100%; height: 80px; ")
              )
            )
          ),
          card_body(
            div(
              class = "edutitle", 
              Category
            ),
            tags$ul(
              lapply(Descriptions, tags$li)
            )
          )
        )
      },
      grouped_skills$Category,
      grouped_skills$Logo,
      grouped_skills$Descriptions,
      SIMPLIFY = FALSE,
      USE.NAMES = FALSE
    )
    
    # 3. Render grid layout (responsive: 3 columns on wide screens, minimum width 300px)
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        skillcards
      )
    )
  })
  
  #commitment----
  make_commitment_divs <- function(row) {
    
    div(
      
      if(!is.na(row$Description)){
        div(
          class = "exptitle", 
          style = "font-weight: 600; ", 
          row$Description
        )
      }, 
      if(!is.na(row$Date)){
        div(
          class = "expdate", 
          date_formatter(row$Date)
        )
      }, 
      if(!is.na(row$Info)){
        div(class = "exptext", 
            style = "margin-top: 0.5rem;  ", 
            row$Info
        )
      },
      if(!is.na(row$Bullets)){
        string <- strsplit(row$Bullets, ";")[[1]]
        div( 
          tags$ul(
            lapply(seq_along(string), function(i) {
              tags$li(
                string[i]
              )
            })
          )
        )
      }, 
      if(!is.na(row$Link) & nzchar(row$Link)){
        div(div(
          class = "exptext", 
          "Available at:"), 
                tags$a(
                  href = row$Link,
                  target = "_blank", 
                  row$Link
                )
              )
      }
    )
    
  }
  output$commitment <- renderUI({
    
    types <- unique(as.character(data.commitment$Type))
    # 1. Group data 
    # Preserve unique type order as factor levels
    data.commitment$Type <- factor(
      data.commitment$Type, 
      levels = types
    )
    
    # Split data frame into a named list by Type
    grouped_commitment <- split(data.commitment, data.commitment$Type, drop = TRUE)
    grouped_commitment <- grouped_commitment[types[types %in% names(grouped_commitment)]]
    
    cards <- mapply(
      function(type_name, sub_df) {
        
        # Generate the list of row divs for this specific Type
        body_divs <- lapply(seq_len(nrow(sub_df)), function(i) {
          make_commitment_divs(sub_df[i, ])
        })
        print(sub_df$Logo)
        # Construct the Card
        card(
          class = "card-custom", 
          card_header(
            div(
              div(
                tags$img(src = unique(sub_df$Logo), style = "max-width: 100%; height: 80px; ")
              )
            )
          ), 
          card_body(
              div(
                class = "edutitle", 
                type_name
              ),
            body_divs
          )
        )
      },
      names(grouped_commitment),
      grouped_commitment,
      SIMPLIFY = FALSE,
      USE.NAMES = FALSE
    )
    
    # Return the list of cards wrapped in a container
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        cards
      )
    )
  })
  
  #contact ----
  make_cont_entry <- function(row) {
    
    card(
      class = "card-custom", 
      card_header(
        style = "min-height: 0px; ",
        div(class = "edutitle", 
            if(row$Type == "Reference"){
              paste0("Reference: ", row$Name)
            }
            else {
              row$Name 
            }
            )
      ), 
      
      card_body(
        
        div(
          div(
            class = "exptitle", 
            style = "font-weight: 600; margin-bottom: 0.5rem; ", 
            row$Title
          ), 
          div(class = "edutext", 
              lapply(seq_along(strsplit(row$Address, ";")[[1]]), function(i) {
                div(strsplit(row$Address, ";")[[1]][i])
              }) 
          
        ),
        div(
          class = "edutext", 
          style = "margin-top: 0.5rem; ", 
          tags$a(href = paste0("mailto:", row$Email), 
                 target = "_blank", 
                 row$Email)
        )
      )
    )
    )
    
  }
  
  output$contact <- renderUI({
    
    contcards <- lapply(seq_len(nrow(data.contact)), function(i) {
      make_cont_entry(data.contact[i, ])
    })
    
    do.call(
      layout_column_wrap,
      c(
        list(
          width = 250,
          style = "grid-auto-rows: auto;"
        ),
        contcards
      )
    )
  })
  
}

shinyApp(ui = ui, server = server)