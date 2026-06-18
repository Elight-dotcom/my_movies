import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_movies/presentation/bloc/auth/auth_bloc.dart';
import 'package:my_movies/presentation/bloc/auth/auth_event.dart';
import 'package:my_movies/presentation/bloc/auth/auth_state.dart';
import 'package:my_movies/presentation/utils/colors.dart';
import 'package:my_movies/presentation/utils/typography.dart';

class MAppBar extends StatelessWidget {
  final String title;
  const MAppBar({super.key, required this.title});

  void _showProfileBottomSheet(BuildContext context, Authenticated state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) {
        return Container(
          decoration: const BoxDecoration(
            color: MColors.background,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            border: Border(top: BorderSide(color: Colors.white10)),
          ),
          padding: const EdgeInsets.all(24.0),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: MColors.loadingColor,
                  backgroundImage: NetworkImage(state.userProfile.avatarUrl),
                ),
                const SizedBox(height: 16),
                Text(
                  state.userProfile.name.isNotEmpty
                      ? state.userProfile.name
                      : 'TMDB User',
                  style: MTypography.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '@${state.userProfile.username}',
                  style: MTypography.caption,
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(bottomSheetContext);
                    context.read<AuthBloc>().add(LogoutEvent());
                  },
                  icon: const Icon(Icons.logout_rounded, color: Colors.black87),
                  label: const Text('LOG OUT'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MColors.accent,
                    foregroundColor: Colors.black87,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool canPop = Navigator.canPop(context);

    return SliverAppBar(
      title: Text(title.toUpperCase(), style: MTypography.titleLarge),
      backgroundColor: MColors.background,
      centerTitle: true,
      elevation: 0,
      floating: true,
      pinned: false,
      leading: canPop
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              color: MColors.text,
              onPressed: () => Navigator.maybePop(context),
            )
          : null,
      actions: [
        if (!canPop)
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is Authenticated) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: GestureDetector(
                    onTap: () => _showProfileBottomSheet(context, state),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: MColors.loadingColor,
                      backgroundImage: NetworkImage(
                        state.userProfile.avatarUrl,
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
      ],
    );
  }
}
