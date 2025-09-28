import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami_c14/style/color_manager.dart';

import '../../models/radio_response_model/radio_response_model.dart';
import '../../view_model/radio_tab_states.dart';
import '../../view_model/radio_tab_view_model.dart';

class RadioListWidget extends StatelessWidget {
  const RadioListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;

    return BlocBuilder<RadioTabViewModel, RadioTabStates>(
      buildWhen: (previous, current) =>
          current is RadiosLoadingState ||
          current is RadiosSuccessState ||
          current is RadiosFailureState,
      builder: (context, state) {
        if (state is RadiosLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RadiosFailureState) {
          return Center(
            child: Text(
              state.error,
              style: const TextStyle(color: Colors.white),
            ),
          );
        } else if (state is RadiosSuccessState) {
          return ListView.separated(
            itemBuilder: (context, index) {
              final Radios radio = state.radios![index];
              final RadioTabViewModel viewModel =
                  context.watch<RadioTabViewModel>();
              final bool isPlay =
                  viewModel.isPlay && viewModel.currentUrl == radio.url;
              final bool isMute =
                  viewModel.isMute && viewModel.currentUrl == radio.url;
              return Container(
                height: height * .14,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ColorManager.primary,
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage('assets/imeges/radio_stop.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      radio.name ?? 'No Name Provided',
                      style: const TextStyle(
                        color: ColorManager.blackColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const SizedBox(width: 56),
                        IconButton(
                          onPressed: () {
                            context
                                .read<RadioTabViewModel>()
                                .toggleAudio(radio.url ?? '');
                          },
                          icon: Icon(
                            isPlay ? Icons.pause : Icons.play_arrow_rounded,
                            size: 40,
                            color: ColorManager.blackColor,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            context.read<RadioTabViewModel>().toggleMute();
                          },
                          icon: Icon(
                            isMute
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            size: 36,
                            color: ColorManager.blackColor,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 16);
            },
            itemCount: 10,
          );
        } else {
          return const Center(
            child: Text(
              'No radios provided',
              style: TextStyle(color: Colors.white),
            ),
          );
        }
      },
    );
  }
}
