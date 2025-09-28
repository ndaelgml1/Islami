import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islami_c14/style/color_manager.dart';
import 'package:islami_c14/ui/home/tabs/radio_tab/view/widgets/radio_list_widget.dart';

import '../view_model/radio_tab_states.dart';
import '../view_model/radio_tab_view_model.dart';
import 'widgets/reciters_list_widget.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/imeges/radio_back.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          spacing: 16,
          children: [
            Image.asset('assets/imeges/islami.png', width: width * .8),
            BlocBuilder<RadioTabViewModel, RadioTabStates>(
              buildWhen: (previous, current) => current is ChangeTabState,
              builder: (context, state) {
                return AnimatedToggleSwitch<int>.size(
                  current: context.watch<RadioTabViewModel>().selectedIndex,
                  values: const [0, 1],
                  iconOpacity: 0.2,
                  indicatorSize: const Size(double.infinity, 40),
                  customIconBuilder: (context, local, global) {
                    String text = local.value == 0 ? 'Radio' : 'Reciters';
                    Color? color = Color.lerp(
                      Colors.white,
                      ColorManager.blackColor,
                      local.animationValue,
                    );
                    return Text(
                      text,
                      style: TextStyle(
                        color: color,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                  styleBuilder: (i) => ToggleStyle(
                    indicatorColor: ColorManager.primary,
                    backgroundColor:
                        ColorManager.blackColor.withValues(alpha: .7),
                    borderRadius: BorderRadius.circular(12),
                    borderColor: Colors.transparent,
                  ),
                  onChanged: (index) {
                    context.read<RadioTabViewModel>().changeTab(index);
                  },
                );
              },
            ),
            context.watch<RadioTabViewModel>().selectedIndex == 0
                ? const Expanded(child: RadioListWidget())
                : const Expanded(child: RecitersListWidget()),
          ],
        ),
      ),
    );
  }
}
