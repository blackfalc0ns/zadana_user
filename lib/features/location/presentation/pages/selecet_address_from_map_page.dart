import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:multivendorsapp/core/router/navigation_guide.dart';
import 'package:multivendorsapp/core/widgets/map_with_marker.dart';
import 'package:multivendorsapp/core/widgets/address_list_sheet.dart';
import 'package:multivendorsapp/core/widgets/location_error_widget.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import 'package:multivendorsapp/features/shared/data/model/location_item.dart';
import '../cubits/location_cubit.dart';
import '../cubits/location_state.dart';
import '../../data/datasources/location_datasource.dart';
import '../../data/repositories/location_repository.dart';
import '../../data/models/location_search_result.dart';

/// Location selection page with Cubit architecture
class SelectAddressFromMapPage extends StatelessWidget {
  const SelectAddressFromMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocationCubit(
        repository: LocationRepositoryImpl(
          dataSource: LocationDataSourceImpl(),
        ),
      ),
      child: const SelectAddressFromMapView(),
    );
  }
}

class SelectAddressFromMapView extends StatefulWidget {
  const SelectAddressFromMapView({super.key});

  @override
  State<SelectAddressFromMapView> createState() =>
      _SelectAddressFromMapViewState();
}

class _SelectAddressFromMapViewState extends State<SelectAddressFromMapView> {
  // Map controller
  MapController? _mapController;

  // Mısır (Egypt) koordinatları - Kahire
  final ll.LatLng _initialPosition = const ll.LatLng(30.0444, 31.2357);

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LocationCubit, LocationState>(
        builder: (context, state) {
          return Column(
            children: [
              // Map with marker
              Expanded(
                child: Stack(
                  children: [
                    MapWithMarker(
                      mapController: _mapController,
                      initialPosition: _initialPosition,
                      onPositionChanged: (camera, hasGesture) {
                        // Update coordinates when map moves
                        context.read<LocationCubit>().updateCoordinates(camera.center);
                      },
                    ),
                    
                    // Error widget overlay
                    if (state.errorMessage != null)
                      Positioned(
                        top: 16,
                        left: 16,
                        right: 16,
                        child: LocationErrorWidget(
                          title: 'Location Error',
                          description: state.errorMessage!,
                          onRetry: () {
                            final centerLocation = _mapController?.camera.center;
                            if (centerLocation != null) {
                              context.read<LocationCubit>().selectLocation(
                                centerLocation.latitude,
                                centerLocation.longitude,
                              );
                            }
                          },
                          onDismiss: () => context.read<LocationCubit>().clearError(),
                        ),
                      ),
                  ],
                ),
              ),
              
              // Bottom address list sheet
              AddressListSheet(
                locations: state.searchResults.map((result) {
                  final isSelected = state.selectedAddress != null && 
                      state.selectedCoordinates != null &&
                      (state.selectedCoordinates!.latitude - result.coordinates.latitude).abs() < 0.001 &&
                      (state.selectedCoordinates!.longitude - result.coordinates.longitude).abs() < 0.001;
                  
                  return LocationItem(
                    id: result.id,
                    title: result.name,
                    subtitle: result.address,
                    status: isSelected ? LocationStatus.selected : LocationStatus.available,
                    onTap: () async {
                      // Move map to selected location
                      _mapController?.move(result.coordinates, 15.0);
                      
                      // Select location
                      await context.read<LocationCubit>().selectLocation(
                        result.coordinates.latitude,
                        result.coordinates.longitude,
                      );

                      if (context.mounted) {
                        GoRouter.of(context).go(AppRoutes.navigation);
                      }
                    },
                  );
                }).toList(),
                isLoading: state.isLoading,
                onRefresh: () {
                  // Refresh current search if there's a query
                  // This could be enhanced to store the last search query
                },
                onSearch: (query) {
                  context.read<LocationCubit>().searchLocations(query);
                },
                buttonText: state.selectedAddress != null ? 'Bunu seç' : AppLocalizations.of(context)!.map_page_select_button,
                onButtonPressed: () async {
                  final centerLocation = _mapController?.camera.center;
                  if (centerLocation != null) {
                    await context.read<LocationCubit>().selectLocation(
                      centerLocation.latitude,
                      centerLocation.longitude,
                    );
                  }
                },
                onBackPressed: () {
                  // Clear search and unfocus
                  context.read<LocationCubit>().clearSearchResults();
                  FocusScope.of(context).unfocus();
                },
              ),
              
            ],
          );
        },
      ),
    );
  }
}
