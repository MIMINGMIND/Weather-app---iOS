

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = ViewModel()
    @State private var city: String = ""   // store city input
    
    var body: some View {
        ZStack {
            VStack() {
                Text("City Weather")
                    .font(.largeTitle.weight(.black))
                    .foregroundStyle(.white.gradient)
                    .frame(minWidth: 0, maxWidth: .infinity, alignment: .center)
                    .padding(.vertical)
                HStack {
                    TextField("Enter city name", text: $city)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                                
                    Button(action: {
                        viewModel.fetch(city: city.isEmpty ? "jabalpur" : city)
                    }) {
                        Text("Search")
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                            }
                .padding(.horizontal)
                if let weather = viewModel.apidata {
                    AsyncImage(
                        url: URL(string: "https://openweathermap.org/img/wn/\(weather.weather[0].icon)@2x.png")
                    ) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 200, height: 200)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 250, height: 250)
                        case .failure:
                            Image(systemName: "cloud.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 250, height: 250)
                                .foregroundColor(.white)
                        @unknown default:
                            EmptyView()
                        }
                    }
                    
                    Text("\(weather.main.temp, specifier: "%.1f")°C")
                        .font(.system(size: 50))
                        .foregroundColor(.white)
                    
                    Text(weather.name)
                        .font(.title)
                        .foregroundColor(.white)
                    
                    Text("Humidity: \(weather.main.humidity) %")
                        .foregroundColor(.white)
                    
                    Text("Feels like: \(weather.main.feels_like, specifier: "%.1f")°C")
                        .foregroundColor(.white)
                    
                    Text("Wind speed: \(weather.wind.speed * 3.6, specifier: "%.2f") km/h")
                        .foregroundColor(.white)
                    
                    Text("Condition: \(weather.weather[0].description)")
                        .foregroundColor(.white)
                } else {
                    Text("Welcome to Weather App")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding(.bottom, 20)
                }
            }
            .padding(.bottom, 100)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(
                gradient: Gradient(colors: [.blue, .purple]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
        )
        .onAppear {
            viewModel.fetch()
        }
    }
}




#Preview {
    ContentView()
}
