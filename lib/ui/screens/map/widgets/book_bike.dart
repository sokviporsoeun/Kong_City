import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/bike/bike.dart';
import '../../../theme/theme.dart';
import '../view_model.dart/map_view_model.dart';
import '../view_model.dart/station_item_data.dart';
import 'booking_detail.dart';

class BookBike extends StatelessWidget {
  final StationItemData station;
  const BookBike({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    MapViewModel mapViewModel = context.watch<MapViewModel>();

    void onSelectBike(Bike bike) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider<MapViewModel>.value(
            value: mapViewModel,
            child: BookingDetail(station: station, bike: bike),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.priBackground,
        title: Row(
          children: [
            Expanded(
              child: Text(
                "Book Bike",
                textAlign: TextAlign.center,
                style: AppTextStyles.title.copyWith(
                  color: AppColors.label,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CircleAvatar(
              backgroundImage: AssetImage('assets/images/image.png'),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select A Bike",
                style: AppTextStyles.title.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.label,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Choose a bike slot to begin booking",
                style: AppTextStyles.body.copyWith(
                  color: AppColors.subText,
                ),
              ),
              const SizedBox(height: 25),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: station.bikes.length,
                itemBuilder: (context, index) {
                  Bike bike = station.bikes[index];
                  return GestureDetector(
                    onTap: () => onSelectBike(bike),
                    child: Container(
                      margin: EdgeInsets.only(bottom: 15),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.priBackground,
                        border: Border.all(
                          color: AppColors.disabled,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.pedal_bike,
                                color: AppColors.label,
                                size: 40,
                              ),
                              const SizedBox(width: 15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Slot #${bike.id}",
                                    style: AppTextStyles.body.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.label,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Complete Station A",
                                    style: AppTextStyles.body.copyWith(
                                      color: AppColors.subText,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.label,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
