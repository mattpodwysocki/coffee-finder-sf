import SwiftUI
import MapboxMaps

struct ContentView: View {
    @State private var selectedShop: CoffeeShop?
    @State private var searchText = ""
    @State private var viewport: Viewport = .camera(
        center: CLLocationCoordinate2D(latitude: 37.776, longitude: -122.4194),
        zoom: 13.5
    )

    var filteredShops: [CoffeeShop] {
        guard !searchText.isEmpty else { return sfCoffeeShops }
        return sfCoffeeShops.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.neighborhood.localizedCaseInsensitiveContains(searchText) ||
            $0.address.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationSplitView {
            VStack(spacing: 0) {
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Search coffee shops…", text: $searchText)
                        .autocorrectionDisabled()
                }
                .padding(10)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 16)
                .padding(.vertical, 12)

                Text("\(filteredShops.count) coffee shops")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 8)

                List(filteredShops, selection: $selectedShop) { shop in
                    ShopRow(shop: shop)
                        .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                        .onTapGesture { selectedShop = shop }
                }
                .listStyle(.plain)

                Text("Data: Mapbox Search API")
                    .font(.caption2)
                    .foregroundStyle(Color(.tertiaryLabel))
                    .padding(8)
            }
            .navigationTitle("SF Coffee")
            .navigationBarTitleDisplayMode(.inline)
        } detail: {
            Map(viewport: $viewport) {
                Puck2D(bearing: .heading)

                CircleAnnotationGroup(filteredShops) { shop in
                    CircleAnnotation(centerCoordinate: shop.coordinate)
                        .circleRadius(7)
                        .circleColor(StyleColor(UIColor(red: 0.44, green: 0.31, blue: 0.22, alpha: 1)))
                        .circleStrokeColor(StyleColor(.white))
                        .circleStrokeWidth(2)
                        .onTapGesture {
                            selectedShop = shop
                        }
                }

                if let selected = selectedShop {
                    MapViewAnnotation(coordinate: selected.coordinate) {
                        Text(selected.name)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color(red: 0.44, green: 0.31, blue: 0.22))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.white)
                            .clipShape(Capsule())
                            .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
                    }
                    .allowOverlap(true)
                    .variableAnchors([ViewAnnotationAnchorConfig(anchor: .bottom, offsetY: 10)])
                }
            }
            .mapStyle(MapStyle(uri: StyleURI(rawValue: "mapbox://styles/mattpodwysocki/cmo697ih2000i01qtce73dfza")!))
            .ignoresSafeArea()
            .onChange(of: selectedShop) { shop in
                guard let shop else { return }
                withViewportAnimation(.fly(duration: 0.8)) {
                    viewport = .camera(center: shop.coordinate, zoom: 16)
                }
            }
        }
    }
}

// ── Shop row ──────────────────────────────────────────────────────────────────

struct ShopRow: View {
    let shop: CoffeeShop

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .firstTextBaseline) {
                Text(shop.name)
                    .font(.system(size: 14, weight: .semibold))
                Spacer()
                Text(shop.neighborhood)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(Color(red: 0.44, green: 0.31, blue: 0.22))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color(red: 0.99, green: 0.94, blue: 0.91))
                    .clipShape(Capsule())
            }
            Text(shop.address)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
            if let hours = shop.hours {
                Text(hours)
                    .font(.system(size: 11))
                    .foregroundStyle(Color(.tertiaryLabel))
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 2)
    }
}
