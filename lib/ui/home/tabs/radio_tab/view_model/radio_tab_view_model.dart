import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:islami_c14/ui/home/tabs/radio_tab/models/radio_tab_data_source.dart';

import '../models/radio_response_model/radio_response_model.dart';
import '../models/reciters_response_model.dart/reciters_response_model.dart';
import 'radio_tab_states.dart';

class RadioTabViewModel extends Cubit<RadioTabStates> {
  RadioTabViewModel() : super(RadioTabInitialState()) {
    getRadios();
    getReciters();
  }

  final AudioPlayer player = AudioPlayer();

  int selectedIndex = 0;
  bool isPlay = false;
  String? currentUrl;
  bool isMute = false;

  void changeTab(int index) {
    selectedIndex = index;
    emit(ChangeTabState(index));
    if (selectedIndex == 0) {
      getRadios();
    } else {
      getReciters();
    }
  }

  Future<void> getRadios() async {
    emit(RadiosLoadingState());

    try {
      List<Radios>? radios = await RadioTabDataSource.getAvalibleRadios();
      emit(RadiosSuccessState(radios));
    } catch (error) {
      log('Error from fetchiong radios: $error');
      emit(RadiosFailureState(error.toString()));
    }
  }

  Future<void> playAudio(String url) async {
    try {
      if (isPlay && currentUrl == url) {
        await player.pause();
        isPlay = false;
        currentUrl = null;
      } else {
        await player.stop();
        await player.play(UrlSource(url));
        isPlay = true;
        currentUrl = url;
      }

      emit(RadiosChangePlayState());
    } catch (error) {
      log('Error from playing radios: $error');
      emit(RadiosFailureState(error.toString()));
    }
  }

  Future<void> toggleAudio(String url) async {
    await playAudio(url);
  }

  Future<void> toggleMute() async {
    try {
      if (isMute) {
        await player.setVolume(1);
        isMute = false;
      } else {
        await player.setVolume(0);
        isMute = true;
      }

      emit(RadioChangeVolumeState());
    } catch (error) {
      log('Error from mute radios: $error');
      emit(RadiosFailureState(error.toString()));
    }
  }

  Future<void> getReciters() async {
    emit(RecitersLoadingState());

    try {
      List<Reciters>? reciters = await RadioTabDataSource.getAvalibleRecites();
      emit(RecitersSuccessState(reciters));
    } catch (error) {
      log('Error from fetchiong radios: $error');
      emit(RecitersFailureState(error.toString()));
    }
  }
}
