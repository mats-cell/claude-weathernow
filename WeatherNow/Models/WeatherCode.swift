import Foundation

/// WMO Weather Interpretation Code mapping to SF Symbols and human-readable descriptions.
struct WeatherCode {
    let code: Int

    var symbolName: String {
        switch code {
        case 0:       return "sun.max.fill"
        case 1:       return "sun.max.fill"
        case 2:       return "cloud.sun.fill"
        case 3:       return "cloud.fill"
        case 45, 48:  return "cloud.fog.fill"
        case 51, 53:  return "cloud.drizzle.fill"
        case 55:      return "cloud.drizzle.fill"
        case 56, 57:  return "cloud.sleet.fill"
        case 61, 63:  return "cloud.rain.fill"
        case 65:      return "cloud.heavyrain.fill"
        case 66, 67:  return "cloud.sleet.fill"
        case 71, 73:  return "cloud.snow.fill"
        case 75:      return "cloud.snow.fill"
        case 77:      return "snowflake"
        case 80, 81:  return "cloud.rain.fill"
        case 82:      return "cloud.heavyrain.fill"
        case 85, 86:  return "cloud.snow.fill"
        case 95:      return "cloud.bolt.fill"
        case 96, 99:  return "cloud.bolt.rain.fill"
        default:      return "cloud.fill"
        }
    }

    var description: String {
        switch code {
        case 0:       return String(localized: "Clear Sky")
        case 1:       return String(localized: "Mainly Clear")
        case 2:       return String(localized: "Partly Cloudy")
        case 3:       return String(localized: "Overcast")
        case 45:      return String(localized: "Foggy")
        case 48:      return String(localized: "Icy Fog")
        case 51:      return String(localized: "Light Drizzle")
        case 53:      return String(localized: "Drizzle")
        case 55:      return String(localized: "Heavy Drizzle")
        case 56, 57:  return String(localized: "Freezing Drizzle")
        case 61:      return String(localized: "Light Rain")
        case 63:      return String(localized: "Rain")
        case 65:      return String(localized: "Heavy Rain")
        case 66, 67:  return String(localized: "Freezing Rain")
        case 71:      return String(localized: "Light Snow")
        case 73:      return String(localized: "Snow")
        case 75:      return String(localized: "Heavy Snow")
        case 77:      return String(localized: "Snow Grains")
        case 80:      return String(localized: "Rain Showers")
        case 81:      return String(localized: "Heavy Showers")
        case 82:      return String(localized: "Violent Showers")
        case 85, 86:  return String(localized: "Snow Showers")
        case 95:      return String(localized: "Thunderstorm")
        case 96, 99:  return String(localized: "Thunderstorm with Hail")
        default:      return String(localized: "Cloudy")
        }
    }
}
