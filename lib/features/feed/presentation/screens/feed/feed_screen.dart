import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_feed_app/features/feed/presentation/screens/feed/widgets/feed_content.dart';
import '../../../../../core/di/injection_container.dart';
import '../../bloc/feed_bloc.dart';
import '../../common/feed_constants.dart';
import '../../common/widgets/empty_widget.dart';
import '../../common/widgets/error_widget.dart' as custom;
import '../../common/widgets/shimmer_loading_widget.dart';
import '../../bloc/feed_event.dart';
import '../../bloc/feed_state.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FeedBloc>()..add(const LoadFeedsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(FeedStrings.appTitle),
          elevation: 0,
        ),
        body: BlocConsumer<FeedBloc, FeedState>(
          listener: (context, state) {
            if (state is FeedLoadedState && state.refreshError != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.refreshError!),
                  behavior: SnackBarBehavior.floating,
                  action: SnackBarAction(
                    label: FeedStrings.retry,
                    onPressed: () {
                      context.read<FeedBloc>().add(const RefreshFeedsEvent());
                    },
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is FeedLoadingState || state is FeedInitialState) {
              return const ShimmerLoadingWidget();
            } else if (state is FeedEmptyState) {
              return EmptyWidget(
                onRefresh: () {
                  context.read<FeedBloc>().add(const LoadFeedsEvent());
                },
              );
            } else if (state is FeedLoadedState) {
              return FeedContent(state: state);
            } else if (state is FeedErrorState) {
              return custom.ErrorWidget(
                message: state.message,
                onRetry: () {
                  context.read<FeedBloc>().add(const LoadFeedsEvent());
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
