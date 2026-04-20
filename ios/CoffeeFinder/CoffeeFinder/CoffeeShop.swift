import CoreLocation

struct CoffeeShop: Identifiable, Hashable, Equatable {
    let id: String
    let name: String
    let address: String
    let neighborhood: String
    let hours: String?
    let phone: String?
    let website: String?
    let coordinate: CLLocationCoordinate2D

    static func == (lhs: CoffeeShop, rhs: CoffeeShop) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// Live data from Mapbox Search API — SF coffee shops
// Source: Mapbox category_search_tool (coffee_shop, proximity: SF center)
let sfCoffeeShops: [CoffeeShop] = [
    CoffeeShop(
        id: "blue-bottle-soma",
        name: "Blue Bottle Coffee",
        address: "55 S Van Ness Ave",
        neighborhood: "SoMa",
        hours: "Daily 7:00 AM – 3:30 PM",
        phone: "+1 (510) 661-3510",
        website: "https://bluebottlecoffee.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.77393642, longitude: -122.41867751)
    ),
    CoffeeShop(
        id: "progeny-coffee",
        name: "Progeny Coffee",
        address: "30 Otis St",
        neighborhood: "SoMa",
        hours: "Daily 8:00 AM – 4:00 PM",
        phone: nil,
        website: "https://progenycoffee.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.7730755, longitude: -122.41923514)
    ),
    CoffeeShop(
        id: "doppio-coffee",
        name: "Doppio Coffee & Brunch",
        address: "1551 Mission St",
        neighborhood: "SoMa",
        hours: "Mon–Fri 6:30 AM – 5:00 PM, Sat–Sun 8:00 AM – 5:00 PM",
        phone: "+1 (628) 867-7985",
        website: "https://doppiosf.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.77331446, longitude: -122.41801655)
    ),
    CoffeeShop(
        id: "ritual-hayes-valley",
        name: "Ritual Coffee Roasters",
        address: "432B Octavia St",
        neighborhood: "Hayes Valley",
        hours: "Mon–Fri 7:00 AM – 6:00 PM, Sat–Sun 7:00 AM – 7:00 PM",
        phone: "+1 (415) 865-0989",
        website: "http://ritualroasters.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.776391, longitude: -122.424194)
    ),
    CoffeeShop(
        id: "pixlcat-coffee",
        name: "Pixlcat Coffee",
        address: "57 9th St",
        neighborhood: "SoMa",
        hours: "Mon–Fri 7:30 AM – 1:30 PM, Sat–Sun 8:30 AM – 2:00 PM",
        phone: "+1 (415) 624-3550",
        website: "https://pixlcatcoffee.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.776908, longitude: -122.415253)
    ),
    CoffeeShop(
        id: "cumaica-coffee",
        name: "Cumaica: Artesanos del Cafe",
        address: "1398 Mission St",
        neighborhood: "SoMa",
        hours: "Mon–Fri 5:30 AM – 2:00 PM, Sat–Sun 6:00 AM – 2:00 PM",
        phone: "+1 (415) 551-2600",
        website: "http://cumaica.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.77545074, longitude: -122.41587948)
    ),
    CoffeeShop(
        id: "sextant-coffee",
        name: "Sextant Coffee Roasters",
        address: "1415 Folsom St",
        neighborhood: "SoMa",
        hours: "Mon–Fri 7:30 AM – 4:00 PM, Sat–Sun 8:00 AM – 4:00 PM",
        phone: "+1 (415) 355-1415",
        website: "http://sextantcoffee.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.772465, longitude: -122.412957)
    ),
    CoffeeShop(
        id: "heyma-coffee",
        name: "Heyma Yemeni Coffee",
        address: "248 9th St",
        neighborhood: "SoMa",
        hours: "Daily 7:00 AM – 11:30 PM",
        phone: "+1 (415) 906-1040",
        website: "https://heymacoffeeca.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.7742577, longitude: -122.41252609)
    ),
    CoffeeShop(
        id: "cafe-suspiro",
        name: "Cafe Suspiro",
        address: "1246 Folsom St",
        neighborhood: "SoMa",
        hours: "Mon–Fri 8:00 AM – 4:00 PM, Sat 9:00 AM – 2:00 PM, Sun 11:00 AM – 5:00 PM",
        phone: nil,
        website: "http://cafesuspiro.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.774597, longitude: -122.411003)
    ),
    CoffeeShop(
        id: "philz-golden-gate",
        name: "Philz Coffee",
        address: "399 Golden Gate Ave",
        neighborhood: "Tenderloin",
        hours: "Mon–Fri 6:00 AM – 5:00 PM, Sat–Sun 6:30 AM – 5:00 PM",
        phone: "+1 (415) 621-7000",
        website: "https://philzcoffee.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.7813465, longitude: -122.4169904)
    ),
    CoffeeShop(
        id: "peets-van-ness",
        name: "Peet's Coffee",
        address: "601 Van Ness Ave",
        neighborhood: "Downtown",
        hours: "Mon–Fri 5:30 AM – 6:00 PM, Sat–Sun 6:00 AM – 5:00 PM",
        phone: "+1 (415) 593-2661",
        website: "https://peets.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.781691, longitude: -122.4209605)
    ),
    CoffeeShop(
        id: "la-boulangerie-hayes",
        name: "La Boulangerie",
        address: "500 Hayes St",
        neighborhood: "Hayes Valley",
        hours: "Daily 7:00 AM – 5:00 PM",
        phone: "+1 (415) 400-4451",
        website: "http://laboulangeriesf.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.7767884, longitude: -122.4248071)
    ),
    CoffeeShop(
        id: "les-deux-amis",
        name: "Les Deux Amis",
        address: "1288 Howard St",
        neighborhood: "SoMa",
        hours: "Mon–Thu 8:00 AM – 4:00 PM, Fri–Sun 8:00 AM – 9:00 PM",
        phone: "+1 (415) 636-8017",
        website: "https://lesdeuxamissf.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.77543972, longitude: -122.41302399)
    ),
    CoffeeShop(
        id: "paris-cafe",
        name: "Paris Cafe",
        address: "142 McAllister St",
        neighborhood: "Tenderloin",
        hours: "Mon–Fri 7:00 AM – 6:00 PM, Sat–Sun 8:00 AM – 5:00 PM",
        phone: "+1 (415) 798-1162",
        website: "https://pariscafesf.com",
        coordinate: CLLocationCoordinate2D(latitude: 37.78093524, longitude: -122.41443236)
    ),
]
