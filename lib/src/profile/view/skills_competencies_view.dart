import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/profile/profile_cubit.dart';
import '../../../cubit/profile/profile_state.dart';
import '../../../public/shared/publice_fun.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../widget/pub_text_style.dart';
import '../widget/skills_widget.dart';

class SkillsCompetenciesView extends StatefulWidget {
  const SkillsCompetenciesView({super.key});

  @override
  State<SkillsCompetenciesView> createState() => _SkillsCompetenciesViewState();
}

class _SkillsCompetenciesViewState extends State<SkillsCompetenciesView> {
  @override
  void initState() {
    context.read<ProfileCubit>().getSkills();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return Column(
          spacing: space15,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PubTextStyle(Strings.skillsCompetencies, style: AppText.bodyL),
            Wrap(
              spacing: space15,
              runSpacing: space15,
              children: state.skillsList
                  .map(
                    (e) => SkillsWidget(
                      text: e?.skillName ?? '',
                      color: PubFun.getRandomColor().withOpacity(.4),
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}
