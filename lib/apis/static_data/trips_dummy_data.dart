import 'package:lpr_driver/apis/app_response_2.dart';
import 'package:lpr_driver/lpr_driver.dart';

final Map<String, dynamic> _tripsDataListJson = {
  "success": true,
  "successCode": "ok",
  "message": "Routes list retrieved successfully.",
  "data": {
    "routes_count": 6,
    "route_record_ids": [
      165581,
      165582,
      165583,
      165584,
      165585,
      165586
    ],
    "routes": [
      {
        "route_record_id": 165581,
        "for_am_period": true,
        "timeframe": "am",
        "trip_date": "2025-07-01",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location A",
          "latitude": 21.2105792880469,
          "longitude": 72.89713491385538
        },
        "driver_eta_time": "07:05 AM",
        "driver_start_time": "07:05 AM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "123 Main St, New York, NY",
            "pickup_latitude": 21.214781,
            "pickup_longitude": 72.888742,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "345 Main St, New York, NY",
            "pickup_latitude": 21.224305,
            "pickup_longitude": 72.885547,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      },
      {
        "route_record_id": 165582,
        "for_am_period": false,
        "timeframe": "pm",
        "trip_date": "2025-07-01",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location B",
          "latitude": 21.234597399343752,
          "longitude": 72.90676434694377
        },
        "driver_eta_time": "14:05 PM",
        "driver_start_time": "14:05 PM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:25:00",
            "dropoff_address": "123 Main St, New York, NY",
            "dropoff_latitude": 21.214781,
            "dropoff_longitude": 72.888742
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:15:00",
            "dropoff_address": "345 Main St, New York, NY",
            "dropoff_latitude": 21.224305,
            "dropoff_longitude": 72.885547
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      },
      {
        "route_record_id": 165583,
        "for_am_period": true,
        "timeframe": "am",
        "trip_date": "2025-07-02",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location A",
          "latitude": 21.2105792880469,
          "longitude": 72.89713491385538
        },
        "driver_eta_time": "07:05 AM",
        "driver_start_time": "07:05 AM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "123 Main St, New York, NY",
            "pickup_latitude": 21.214781,
            "pickup_longitude": 72.888742,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "345 Main St, New York, NY",
            "pickup_latitude": 21.224305,
            "pickup_longitude": 72.885547,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      },
      {
        "route_record_id": 165584,
        "for_am_period": false,
        "timeframe": "pm",
        "trip_date": "2025-07-02",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location B",
          "latitude": 21.234597399343752,
          "longitude": 72.90676434694377
        },
        "driver_eta_time": "14:05 PM",
        "driver_start_time": "14:05 PM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:25:00",
            "dropoff_address": "123 Main St, New York, NY",
            "dropoff_latitude": 21.214781,
            "dropoff_longitude": 72.888742
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:15:00",
            "dropoff_address": "345 Main St, New York, NY",
            "dropoff_latitude": 21.224305,
            "dropoff_longitude": 72.885547
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      },
      {
        "route_record_id": 165585,
        "for_am_period": true,
        "timeframe": "am",
        "trip_date": "2025-07-03",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location A",
          "latitude": 21.2105792880469,
          "longitude": 72.89713491385538
        },
        "driver_eta_time": "07:05 AM",
        "driver_start_time": "07:05 AM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "123 Main St, New York, NY",
            "pickup_latitude": 21.214781,
            "pickup_longitude": 72.888742,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": true,
            "timeframe": "am",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "07:15:00",
            "pickup_address": "345 Main St, New York, NY",
            "pickup_latitude": 21.224305,
            "pickup_longitude": 72.885547,
            "dropoff_time": "07:35:00",
            "dropoff_address": "456 School Ave, New York, NY",
            "dropoff_latitude": 21.230403,
            "dropoff_longitude": 72.900882
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      },
      {
        "route_record_id": 165586,
        "for_am_period": false,
        "timeframe": "pm",
        "trip_date": "2025-07-03",
        "trip_status_id": 1,
        "trip_status": "Pending",
        "estimated_distance": 12.5,
        "estimated_duration_mins": 45,
        "driver_start_location": {
          "address": "Driver Starting Location B",
          "latitude": 21.234597399343752,
          "longitude": 72.90676434694377
        },
        "driver_eta_time": "14:05 PM",
        "driver_start_time": "14:05 PM",
        "driver_id": 1399,
        "driver_name": "first 1 last 1",
        "driver_phone": "1231231231",
        "vehicle_id": 1,
        "vehicle_license_number": "Dummy",
        "vehicle_type": "Regular",
        "vehicle_capacity": 3,
        "students_count": 2,
        "students_ids": [
          8426,
          8427
        ],
        "students": [
          {
            "student_id": 8426,
            "student_name": "student 1 last 1",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:25:00",
            "dropoff_address": "123 Main St, New York, NY",
            "dropoff_latitude": 21.214781,
            "dropoff_longitude": 72.888742
          },
          {
            "student_id": 8427,
            "student_name": "student 2 last 2",
            "gender_id": 1,
            "gender": "Male",
            "grade_id": 1,
            "grade": "Pre K2",
            "institution_id": 8,
            "institution_name": "Azalea Gardens Middle School",
            "client_order_id": 13298,
            "client_id": 6,
            "for_am_period": false,
            "timeframe": "pm",
            "for_group_trip": true,
            "student_trip_status_id": 1,
            "student_trip_status": "Planned",
            "payable_to_driver_amount": 90,
            "billable_to_client_amount": 100,
            "driver_tip_amount": 70,
            "total_payable_to_driver": 160,
            "special_instructions": "driver comments 000001",
            "add_ons_yes_no": [
              {
                "ride_add_on_id": 1,
                "ride_add_on_name": "Female Driver Only",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 2,
                "ride_add_on_name": "Ride Along",
                "add_on_checked": true
              },
              {
                "ride_add_on_id": 6,
                "ride_add_on_name": "Booster Seat",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 7,
                "ride_add_on_name": "Hard Partition",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 8,
                "ride_add_on_name": "Safety Vest",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 9,
                "ride_add_on_name": "Seat Belt Guard",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 10,
                "ride_add_on_name": "Male Driver Only",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 11,
                "ride_add_on_name": "Hand to Hand Transfer",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 12,
                "ride_add_on_name": "Parent or Guardian must be present",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 13,
                "ride_add_on_name": "Watch Student enter Building",
                "add_on_checked": false
              },
              {
                "ride_add_on_id": 14,
                "ride_add_on_name": "Child Lock",
                "add_on_checked": false
              }
            ],
            "pickup_time": "14:05:00",
            "pickup_address": "456 School Ave, New York, NY",
            "pickup_latitude": 21.230403,
            "pickup_longitude": 72.900882,
            "dropoff_time": "14:15:00",
            "dropoff_address": "345 Main St, New York, NY",
            "dropoff_latitude": 21.224305,
            "dropoff_longitude": 72.885547
          }
        ],
        "pending_count": 6,
        "no_show_count": 0,
        "success_count": 0
      }
    ]
  },
  "requestInformation": {
    "apiEndpoint": "/routes/listForDriver",
    "method": "POST",
    "timestamp": 1751457172,
    "requestData": {
      "load_type": "all",
      "timeframe": "all",
      "start_date": null,
      "end_date": null,
      "for_driver_id": 1399
    }
  }
};

final tripsDataList = appResponse2FromJson<MyTripsModelClass>(
  jsonEncode(_tripsDataListJson),
  converter: (e) => MyTripsModelClass.fromJson(e),
);
