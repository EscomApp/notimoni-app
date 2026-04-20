import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:notimoni/core/theme/app_colors.dart';
import 'package:notimoni/features/auth/presentation/bloc/auth_bloc.dart';

class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [],
        ),
        InkWell(
          onTap : (){
            context.read<AuthBloc>().add(const AuthLogoutRequested());
          },
          child: Align(
             alignment: AlignmentDirectional(0, 1),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.action.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                 child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(Iconsax.logout, color: Colors.white),
                      SizedBox(width: 10,),
                      Text(
                        "Déconnexion",
                        style:TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900
                        )
                        )
                    ]
                  )
                 )
              )
            )
          ),
        )
      ]
    );
  }
}