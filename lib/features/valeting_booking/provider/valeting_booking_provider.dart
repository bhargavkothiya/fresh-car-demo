import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fresh/features/valeting_booking/add_car_page/presentation/data/car_model.dart';
import 'package:fresh/features/valeting_booking/booking_summery_page/presentation/pages/booking_summery_page.dart';

class ValetingBookingProvider extends ChangeNotifier {
  int? _editingCarIndex;

  int? get editingCarIndex => _editingCarIndex;

  bool _isAddedCarDropDownOpen = false;

  bool get isAddedCarDropDownOpen => _isAddedCarDropDownOpen;

  bool _isApplySameService = false;

  get isApplySameService => _isApplySameService;

  late bool _obSecureText = false;

  bool get obSecureText => _obSecureText;
  String _carModel = "";

  String? get carModel => _carModel;

  String _carRegNumber = "";

  String? get carRegiNumber => _carRegNumber;

  bool _isDropDownOpen = false;

  bool get isDropDownOpen => _isDropDownOpen;

  CarModel? _currentCar;

  CarModel? get currentCar => _currentCar;
  CarModel? _currentBookingCar;

  CarModel? get currentBookingCar => _currentBookingCar;

  String? _serviceType;

  String? get serviceType => _serviceType;

  int _packageIndex = 0;

  int get packageIndex => _packageIndex;

  String _postCode = '';

  String? get postCode => _postCode;
  int? _categoryIndex;

  int? get categoryIndex => _categoryIndex;

  final List<CarModel> _carsList = [];

  List<CarModel> get carsList => _carsList;

  String? serviceLabel;

  String? _categoryName;

  String? get categoryName => _categoryName;

  void setEditingCarIndex(int? index) {
    _editingCarIndex = index;
    notifyListeners();
  }

  void setCategoryName() {
    _categoryName =
        (_categoryIndex! >= 0 && _categoryIndex! < _categoryNames.length)
            ? _categoryNames[_categoryIndex!]
            : '';
  }

  void setServiceLabel() {
    serviceLabel =
        (_serviceIndex >= 0 && _serviceIndex < _serviceNames.length)
            ? _serviceNames[_serviceIndex]
            : '';
  }

  final List<String> _serviceNames = ['Valeting', 'Detailing'];
  final List<String> _categoryNames = ['Interior & Exterior', 'Interior', 'Exterior'];
  final List<int> _exteriorExtraService = [];

  final List<String> _interiorServiceNames = [
    'Safety Check',
    'Dog Hair Removal',
    'Cat Hair Removal',
  ];
  final List<String> _exteriorServiceNames = ['A', 'B', 'C'];

  List<int> get exteriorExtraService => _exteriorExtraService;

  void setAddedCarDropDownVal() {
    _isAddedCarDropDownOpen = !_isAddedCarDropDownOpen;
    notifyListeners();
  }

  void setApplySameService(bool val) {
    _isApplySameService = val;
    notifyListeners();
  }

  void deleteCar(index) {
    if (carsList.length > 1) {
      carsList.removeAt(index);
    }
    notifyListeners();
  }

  void addCar() {
    if (_currentBookingCar != null) {
      _carsList.add(_currentBookingCar!);
    }
    notifyListeners();
  }

  setCurrentBookingCar(CarModel car) {
    _currentBookingCar = CarModel(
      carModel: car.carModel,
      regNumber: car.regNumber,
      carExtraService: car.carExtraService,
      carService: car.carService,
      categoryName: car.categoryName,
      carTotal: null,
    );
  }

  setCurrentCar() {
    _currentCar = CarModel(
      carModel: _carModel,
      regNumber: _carRegNumber,
      carExtraService: selectedExtraServiceList,
      carService: serviceLabel,
      categoryName: categoryName,
    );
  }

  void setPostCode(String val) {
    _postCode = val;
    notifyListeners();
  }

  void toggleObSecureText(bool isTrue) {
    _obSecureText = !_obSecureText;
    notifyListeners();
  }

  void setCarRegNumber(String val) {
    _carRegNumber = val;
    notifyListeners();
  }

  void toggleExteriorExtraService(int index) {
    if (_exteriorExtraService.contains(index)) {
      _exteriorExtraService.remove(index);
    } else {
      _exteriorExtraService.add(index);
    }
    notifyListeners();
  }

  List<String> get selectedExtraServiceList => [
    ...selectedInteriorServiceNames,
    ...selectedExteriorServiceNames,
  ];

  List<String> get selectedInteriorServiceNames =>
      _interiorExtraService.map((i) {
        return _interiorServiceNames[i];
      }).toList();

  List<String> get selectedExteriorServiceNames =>
      _exteriorExtraService.map((i) {
        return _exteriorServiceNames[i];
      }).toList();

  final List<int> _interiorExtraService = [];

  List<int> get interiorExtraService => _interiorExtraService;

  void toggleInteriorExtraService(int index) {
    if (_interiorExtraService.contains(index)) {
      _interiorExtraService.remove(index); // remove if already selected
    } else {
      _interiorExtraService.add(index); // add if not selected
    }
    notifyListeners();
  }

  void setCarModel(val) {
    _carModel = val;
    notifyListeners();
  }

  void setPackageTypeIndex(val) {
    _packageIndex = val;
    notifyListeners();
  }

  double _carBottomSheetExtent = 0.08;

  double get carBottomSheetExtent => _carBottomSheetExtent;

  void collapseBottomSheet(DraggableScrollableController controller) {
    controller.animateTo(0.05, duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
    _carBottomSheetExtent = 0.08;
    notifyListeners();
  }

  void setCarBottomSheetSize(value) {
    _carBottomSheetExtent = value;
    notifyListeners();
  }

  int _serviceIndex = 0;

  int? get serviceIndex => _serviceIndex;

  void setServiceIndex(int val) {
    _serviceIndex = val;
    setServiceLabel();
    notifyListeners();
  }

  void setCategoryIndex(int val) {
    _categoryIndex = val;
    notifyListeners();
  }

  void setDropDownVal() {
    _isDropDownOpen = !_isDropDownOpen;
    notifyListeners();
  }

  final List<String> originalCarList = [
    "Swift",
    "Toyota",
    "Nano",
    "BMW",
    "Skoda",
    "Verna",
    "Thar",
    "Alto",
    "Altroz",
    "Kia",
    "Innova",
    "Creta",
    "Venue",
    "Baleno",
    "Ciaz",
    "Ertiga",
    "Brezza",
    "Fortuner",
    "Harrier",
    "Safari",
    "XUV300",
    "XUV500",
    "XUV700",
    "Scorpio",
    "Scorpio-N",
    "Magnite",
    "Kwid",
    "Duster",
    "Tiago",
    "Tigor",
    "Punch",
    "Nexon",
    "Zest",
    "Amaze",
    "City",
    "Jazz",
    "WR-V",
    "Compass",
    "Hector",
    "Gloster",
    "Ignis",
    "S-Presso",
    "XL6",
    "Jimny",
    "Marazzo",
    "Triber",
    "Eeco",
    "Celerio",
    "Bolero",
    "Kushaq",
  ];

  List carList = [
    "Swift",
    "Toyota",
    "Nano",
    "BMW",
    "Skoda",
    "Verna",
    "Thar",
    "Alto",
    "Altroz",
    "Kia",
    "Innova",
    "Creta",
    "Venue",
    "Baleno",
    "Ciaz",
    "Ertiga",
    "Brezza",
    "Fortuner",
    "Harrier",
    "Safari",
    "XUV300",
    "XUV500",
    "XUV700",
    "Scorpio",
    "Scorpio-N",
    "Magnite",
    "Kwid",
    "Duster",
    "Tiago",
    "Tigor",
    "Punch",
    "Nexon",
    "Zest",
    "Amaze",
    "City",
    "Jazz",
    "WR-V",
    "Compass",
    "Hector",
    "Gloster",
    "Ignis",
    "S-Presso",
    "XL6",
    "Jimny",
    "Marazzo",
    "Triber",
    "Eeco",
    "Celerio",
    "Bolero",
    "Kushaq",
  ];
  Timer? _debounce;

  void searchCars(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 50), () {
      if (value.length < 3 || value.trim().isEmpty) {
        carList = originalCarList;
      } else {
        carList =
            originalCarList.where((car) {
              return car.toLowerCase().contains(value.toLowerCase());
            }).toList();
        _isDropDownOpen = true;
      }
      notifyListeners();
    });
  }

  void navigateToSummeryPage(context) {
    if (_currentCar != null) {
      setCurrentBookingCar(_currentCar!);
      bool alreadyExists = _carsList.any(
        (car) =>
            car.carModel == _currentBookingCar?.carModel &&
            car.regNumber == _currentBookingCar?.regNumber,
      );

      if (alreadyExists) {
        final index = _carsList.indexWhere(
          (car) =>
              car.carModel == _currentBookingCar?.carModel &&
              car.regNumber == _currentBookingCar?.regNumber,
        );

        if (index != -1) {
          _carsList[index] = CarModel(
            carModel: _carModel,
            regNumber: _carRegNumber,
            carExtraService: selectedExtraServiceList,
            carService: serviceLabel,
            categoryName: categoryName,
            carTotal: null,
          );
          notifyListeners();
        }
      } else {
        addCar();
      }
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => BookingSummeryPage()));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
