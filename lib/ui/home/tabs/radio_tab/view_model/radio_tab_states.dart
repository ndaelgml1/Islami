import '../models/radio_response_model/radio_response_model.dart';
import '../models/reciters_response_model.dart/reciters_response_model.dart';

abstract class RadioTabStates {}

class RadioTabInitialState extends RadioTabStates {}

class ChangeTabState extends RadioTabStates {
  final int index;
  ChangeTabState(this.index);
}

class RadiosLoadingState extends RadioTabStates {}

class RadiosSuccessState extends RadioTabStates {
  final List<Radios>? radios;

  RadiosSuccessState(this.radios);
}

class RadiosFailureState extends RadioTabStates {
  final String error;

  RadiosFailureState(this.error);
}

class RadiosChangePlayState extends RadioTabStates {}

class RadioChangeVolumeState extends RadioTabStates {}

class RecitersSuccessState extends RadioTabStates {
  final List<Reciters>? reciters;

  RecitersSuccessState(this.reciters);
}

class RecitersLoadingState extends RadioTabStates {}

class RecitersFailureState extends RadioTabStates {
  final String error;

  RecitersFailureState(this.error);
}
