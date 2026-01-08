import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../core/location/location_service.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../di/injection.dart';
import '../../data/models/city_locations.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/event/weather_event.dart';
import '../bloc/state/weather_state.dart';
import '../widgets/weather_card.dart';

class WeatherPage extends HookWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherBloc = context.read<WeatherBloc>();
    final locationService = sl<LocationService>();
    final selectedCity = useState<CityLocation?>(null);

    useEffect(() {
      _loadWeatherFromGps(weatherBloc, locationService);
      return null;
    }, const []);

    // Theme handling
    final themeMode = context.watch<ThemeCubit>().state;
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          Switch(
            value: isDark,
            onChanged: (value) => context.read<ThemeCubit>().toggleTheme(value),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// LOCATION SELECTION CARD
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    /// Use Current Location
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.my_location),
                        label: const Text('Use Current Location'),
                        onPressed: () =>
                            _loadWeatherFromGps(weatherBloc, locationService),
                      ),
                    ),

                    const SizedBox(height: 12),
                    const Text(
                      'OR',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    /// City Dropdown
                    DropdownButtonFormField<CityLocation>(
                      decoration: const InputDecoration(
                        labelText: 'Select City',
                        border: OutlineInputBorder(),
                      ),
                      items: cities
                          .map(
                            (city) => DropdownMenuItem(
                              value: city,
                              child: Text(city.name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        selectedCity.value = value;

                        if (value != null) {
                          weatherBloc.add(
                            WeatherEvent.fetch(value.lat, value.lon),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// WEATHER RESULT
            Expanded(
              child: BlocSelector<WeatherBloc, WeatherState, WeatherState>(
                selector: (state) => state,
                builder: (_, state) => state.when(
                  initial: () => const Center(
                    child: Text('Select a location to see weather'),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  loaded: (weather) => WeatherCard(weather: weather),
                  error: (msg) => Center(child: Text(msg)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Fetch weather using GPS
  Future<void> _loadWeatherFromGps(
    WeatherBloc bloc,
    LocationService locationService,
  ) async {
    try {
      final position = await locationService.getCurrentLocation();

      bloc.add(WeatherEvent.fetch(position.latitude, position.longitude));
    } catch (_) {
      print('');
    }
  }
}
