import 'package:flutter/material.dart'; // 👈 مهم
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_route_observer.dart';

/// BlocProvider معدل يسجّل/يلغي تسجيل الـ Cubit تلقائيًا
class RouteAwareBlocProvider<T extends Cubit<Object>> extends BlocProvider<T> {
  RouteAwareBlocProvider({
    super.key,
    required T Function(BuildContext context) create,
    super.child,
  }) : super(
         create: (context) {
           final cubit = create(context);

           if (cubit is RouteAwareCubit) {
             AppRouteObserver.instance.registerCubit(cubit as RouteAwareCubit);

             // شيل التسجيل لما الكيوبت يتقفل
             cubit.stream.listen(
               (_) {},
               onDone: () {
                 AppRouteObserver.instance.unregisterCubit(
                   cubit as RouteAwareCubit,
                 );
               },
             );
           }

           return cubit;
         },
       );
}
