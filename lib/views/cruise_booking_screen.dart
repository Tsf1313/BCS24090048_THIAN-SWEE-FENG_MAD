import 'package:flutter/material.dart';
import '../viewmodels/cruise_booking_viewmodel.dart';
import 'widgets/header_image_widget.dart';
import 'widgets/title_section_widget.dart';
import 'widgets/action_bar_widget.dart';
import 'widgets/description_widget.dart';
import 'widgets/booking_controls_widget.dart';

class CruiseBookingScreen extends StatelessWidget {
  final CruiseBookingViewModel viewModel;

  const CruiseBookingScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Sibu River Cruise & Heritage'),
            centerTitle: true,
          ),
          body: OrientationBuilder(
            builder: (context, orientation) {
              return orientation == Orientation.portrait
                  ? _buildPortraitLayout(context)
                  : _buildLandscapeLayout(context);
            },
          ),
        );
      },
    );
  }

  // Portrait Mode: Single Column ListView
  Widget _buildPortraitLayout(BuildContext context) {
    return ListView(
      children: [
        HeaderImageWidget(imagePath: viewModel.destination.imagePath),
        TitleSectionWidget(
          title: viewModel.destination.title,
          location: viewModel.destination.location,
          starCount: viewModel.destination.starCount,
          onStarPressed: () => viewModel.incrementStarCount(),
        ),
        const ActionBarWidget(),
        DescriptionWidget(description: viewModel.destination.description),
        BookingControlsWidget(viewModel: viewModel),
      ],
    );
  }

  // Landscape Mode: Side-by-Side Split View
  Widget _buildLandscapeLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            child: Column(
              children: [
                HeaderImageWidget(imagePath: viewModel.destination.imagePath),
                DescriptionWidget(description: viewModel.destination.description),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: ListView(
            children: [
              TitleSectionWidget(
                title: viewModel.destination.title,
                location: viewModel.destination.location,
                starCount: viewModel.destination.starCount,
                onStarPressed: () => viewModel.incrementStarCount(),
              ),
              const ActionBarWidget(),
              BookingControlsWidget(viewModel: viewModel),
            ],
          ),
        ),
      ],
    );
  }
}