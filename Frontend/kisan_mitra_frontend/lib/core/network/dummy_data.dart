import 'package:kisan_mitra_frontend/features/farms/models/farm_model.dart';
import 'package:kisan_mitra_frontend/features/marketplace/models/market_item_model.dart';
import 'package:kisan_mitra_frontend/features/community/models/post_model.dart';
import 'package:kisan_mitra_frontend/core/models/weather_model.dart';

class DummyData {
  static final WeatherModel weather = WeatherModel(
    location: 'Meerut, UP · 09:47 pm',
    temp: '28',
    description: 'Partly Cloudy',
    humidity: '54%',
    wind: '12 km/h',
    visibility: '8 km',
    summaryTitle: 'Today\'s Kisan Summary',
    summaryDesc: '✅ Good for Spray · ✅ Irrigation window 7-9 AM · ⚠️ Humidity will increase in evening — spray in morning',
    alertMsg: 'Rain expected on Sunday — avoid spraying, delay harvest',
    forecast: [
      WeatherForecast(day: 'Fri', temp: '28°', iconCode: 'cloud-sun'),
      WeatherForecast(day: 'Sat', temp: '31°', iconCode: 'cloud'),
      WeatherForecast(day: 'Sun', temp: '22°', iconCode: 'cloud-showers-heavy', isAlert: true),
      WeatherForecast(day: 'Mon', temp: '26°', iconCode: 'cloud-sun'),
      WeatherForecast(day: 'Tue', temp: '29°', iconCode: 'sun'),
    ],
  );

  static final FarmModel farm = FarmModel(
    id: 'farm-1',
    name: 'Ghar Wali',
    subText: 'Farming · 4.2 Acres',
    crop: 'Wheat',
    score: 92,
  );

  static final MarketItemModel marketItem = MarketItemModel(
    id: 'rotavator',
    name: 'Rotavator 5ft',
    meta: 'Fieldking · Delivery',
    price: 'Rs. 42,000',
    rating: '★★★★★',
    reviews: 18,
    badgeText: 'New',
    isNew: true,
  );

  static final PostModel post = PostModel(
    id: 'post-1',
    author: 'Ramesh Kumar',
    authorInitials: 'R',
    timeLocation: '2h ago · Haryana',
    content: 'What are these black spots on my tomato plant leaves? Spreading very fast since yesterday rain.',
    imageUrl: 'https://images.unsplash.com/photo-1587334208035-c4669fcf78c2?auto=format&fit=crop&q=80&w=500',
    expertReply: 'This looks exactly like Early Blight. Treat with Chlorothalonil or Copper Fungicide as soon as possible.',
    likes: 14,
    comments: 3,
  );
}
