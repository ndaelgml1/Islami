import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami_c14/style/color_manager.dart';

import 'package:islami_c14/ui/home/tabs/radio_tab/view_model/radio_tab_states.dart';

import '../../view_model/radio_tab_view_model.dart';

class RecitersListWidget extends StatelessWidget {
  const RecitersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;

    return BlocBuilder<RadioTabViewModel, RadioTabStates>(
      buildWhen: (previous, current) =>
          current is RecitersLoadingState ||
          current is RecitersSuccessState ||
          current is RecitersFailureState,
      builder: (context, state) {
        if (state is RecitersLoadingState) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RecitersFailureState) {
          return Center(
            child: Text(
              state.error,
              style: const TextStyle(color: Colors.white),
            ),
          );
        } else if (state is RecitersSuccessState) {
          return ListView.separated(
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {},
                child: Container(
                  height: height * .14,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/radio_stop.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        state.reciters?[index].name ?? 'No Name Provided',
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
                            onPressed: () {},
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              size: 40,
                              color: ColorManager.blackColor,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<RadioTabViewModel>().toggleMute();
                            },
                            icon: const Icon(
                              Icons.volume_up_rounded,
                              size: 36,
                              color: ColorManager.blackColor,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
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
