🚇 Flutter Metro Guide App

A simple Flutter application that helps users find metro routes between stations.
The app works fully offline using local data only, with no APIs or databases required.

🚀 Features

    🚉 Select start and destination metro stations
    
    🧭 Displays the complete metro route
    
    🔢 Shows the number of stations between them
    
    🔁 Displays required line changes
    
    🎟️ Calculates estimated ticket price(Depending on number of stations, if you have any disabilities and the age)
    
    ⏱️ Shows approximate travel time(each station takes about 2 minutes)
    
    📍 Detects the nearest metro station based on user location
    
    🧩 Validates user input (stations must be different, no empty fields for any essential input)
    
    ⚡ Fast and lightweight (no API calls, no local database)
    
    📴 Works completely offline

🛠️ Tech Stack

    Flutter
    
    Dart
    
    GetX (state management & navigation)
    
    DartX (utility extensions)
    
    Geolocator (user location)
    
    Geocoding (address & location mapping)
    
    Map Location Picker (selecting locations on map)

📲 How It Works

    User selects a starting station or allows location access to detect the nearest station.
    
    User selects a destination station.
    
    The app validates the input:
    
        Stations must be different.
    
    The app searches for the route using predefined local metro data.
    
    The app calculates:
    
        Total number of stations
        
        Required line changes
        
        Estimated travel time
        
        Estimated ticket price
        
        Results are displayed instantly.

📂 Data Source

    All metro stations, lines, and routes are stored locally in the app using Dart data structures such as Lists and Maps.
    No internet connection is required.

🧠 Calculations Logic (Overview)

    Nearest Station: Calculated using distance between user location and station coordinates.
    
    Ticket Price: Based on number of stations traveled.
    
    Travel Time: Estimated using average time per station.
    
    Line Changes: Determined by analyzing metro line intersections.

🧑‍💻 Setup Instructions

    Clone the repository:
    1 - git clone https://github.com/your-username/metro-guide-app.git
    
    
    Navigate to the project folder:
    2 - cd metro-guide-app
    
    
    Install dependencies:
    3 - flutter pub get
    
    
    Run the app:
    4 - flutter run

🧪 Example Validation Logic

    visual message on the screen
    
    if (fromStation == toStation) {
    
      showError("Please select two different stations");
      
      return;
      
    }



🎯 Future Improvements

    🗺️ Visual metro map with interactive lines(streaming)
    
    🌙 Dark mode support
    
    🌍 Multi-language support
    
    📊 Trip history & favorites

🤝 Contributing

  Contributions are welcome!
  
  Feel free to open an issue or submit a pull request.
