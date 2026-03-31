import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/public/public_cubit.dart';
import '../../../cubit/public/public_state.dart';
import '../../../public/shared/strings.dart';
import '../../widget/app_form_widget.dart';

class StatusDropDownListWidget extends StatelessWidget {
  const StatusDropDownListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PublicCubit, PublicState>(
      listener: (context, state) {},
      builder: (context, statePublic) {
        final cubit = context.read<PublicCubit>();
        return AppFormWidget(
          hint: Strings.type,
          items: cubit.state.statusList.map((e) => e?.statusName).toList(),
          closeKeyBoard: true,
          onTap: () => cubit.getStatus(),
          newValue: (val) {
            final item = cubit.state.statusList.firstWhere(
              (e) => e?.statusName == val,
            );
            cubit.updateData(statusSelect: item);
          },
        );
      },
    );
  }
}
