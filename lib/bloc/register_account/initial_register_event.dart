part of 'initial_register_bloc.dart';

@immutable
abstract class InitialRegisterEvent extends Equatable {
  const InitialRegisterEvent();
  @override
  List<Object> get props => [];
}

class UploadImageEvent extends InitialRegisterEvent {
  final File imagePath;

  UploadImageEvent({required this.imagePath});

  @override
  List<Object> get props => [imagePath];
}

class UploadMultipleImageEvent extends InitialRegisterEvent {
  final File imagePath;

  const UploadMultipleImageEvent({required this.imagePath});

  @override
  List<Object> get props => [imagePath];
}

class RegisterAccountEvent extends InitialRegisterEvent {
  String name;
  String profile_pic;
  String user_type;
  String email;
  dynamic profession_type;
  String pincode;
  String city;
  dynamic known_languages;
  List<String> workImages;
  dynamic gender;
  dynamic bio;
  dynamic experienced_years;
  dynamic charges;
  dynamic charge_type;
  String userLatitude;
  String userLongitude;
  dynamic age;
  dynamic cityId;
  dynamic chargeTypeId;
  bool negotiable;
  String? qualification;
  dynamic profCategoryId;
  dynamic localityId;

  RegisterAccountEvent(
      {required this.name,
      required this.gender,
      required this.bio,
      required this.charge_type,
      required this.charges,
      required this.city,
      required this.email,
      required this.experienced_years,
      required this.known_languages,
      required this.pincode,
      required this.profession_type,
      required this.profile_pic,
      required this.user_type,
      required this.userLatitude,
      required this.userLongitude,
      required this.age,
      required this.workImages,
      required this.localityId,
        required this.cityId,
        required this.profCategoryId,
        required this.chargeTypeId,
        this.negotiable = false,
        this.qualification,
      });

  @override
  List<Object> get props => [
        name,
        gender,
        bio,
        charge_type,
        charges,
        city,
        email,
        experienced_years,
        known_languages,
        pincode,
        profession_type,
        profile_pic,
        user_type,
        userLongitude,
        userLongitude,
        workImages,
        age,cityId,localityId,profCategoryId,chargeTypeId,negotiable,qualification ?? ''
      ];
}

class FetchCityEvent extends InitialRegisterEvent {
  const FetchCityEvent();
  @override
  List<Object> get props => [];
}

class FetchChargeFeesEvent extends InitialRegisterEvent {
  const FetchChargeFeesEvent();
  @override
  List<Object> get props => [];
}

class FetchWorkKnownLanguageProfileEvent extends InitialRegisterEvent {
  const FetchWorkKnownLanguageProfileEvent();
  @override
  List<Object> get props => [];
}

class FetchPinListEvent extends InitialRegisterEvent {
  String cityId;
  FetchPinListEvent({required this.cityId});
  @override
  List<Object> get props => [cityId];
}

class FetchLocalitiesListEvent extends InitialRegisterEvent {
  String cityId;
  FetchLocalitiesListEvent({required this.cityId});
  @override
  List<Object> get props => [cityId];
}