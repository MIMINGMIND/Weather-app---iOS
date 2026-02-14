

import Foundation
import SwiftUI


struct WeatherResponse: Codable {
    let name: String
    let weather: [Weather]
    let main: Main
    let wind: Wind
}

struct Weather: Codable, Hashable {
    let main: String
    let description: String
    let icon: String
}

struct Main: Codable {
    let temp: Double
    let humidity: Int
    let feels_like: Double
}

struct Wind: Codable {
    let speed: Double
}


import Foundation

class ViewModel: ObservableObject {
    @Published var apidata: WeatherResponse?   // Replace with your model type
    
    func fetch(city: String = "jabalpur") {
        guard let url = URL(
            string: "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=36547996c19f0d809fc730fad1950406&units=metric"
        ) else { return }
        
        URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let data = data, error == nil else { return }
            do {
                let result = try JSONDecoder().decode(WeatherResponse.self, from: data)
                DispatchQueue.main.async {
                    self?.apidata = result
                }
            } catch {
                print("Decoding failed:", error)
            }
        }.resume()
    }
}


