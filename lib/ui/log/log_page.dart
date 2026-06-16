import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_farming/blocs/log/log_bloc.dart';
import 'package:smart_farming/data/models/log.dart';
import 'package:smart_farming/ui/app/bottom_loader.dart';
import 'package:smart_farming/ui/app/placeholders.dart';

class LogPage extends StatefulWidget {
  const LogPage({super.key});

  @override
  State<LogPage> createState() => _LogPageState();
}

class _LogPageState extends State<LogPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    context.read<LogBloc>().state.whenOrNull(
        initial: () =>
            context.read<LogBloc>().add(const LogEvent.viewLogList(page: 1)));
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<LogBloc>().add(const LogEvent.viewLogList(page: 1));
        await Future.delayed(const Duration(seconds: 1));
      },
      child: BlocConsumer<LogBloc, LogState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (error) => showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => Dialog(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(error.type ==
                                'DioExceptionType.connectionError'
                            ? 'Gagal terhubung ke server. Silakan periksa koneksi internet Anda.'
                            : error.message ?? 'Error'),
                      ),
                      const SizedBox(height: 15),
                      TextButton(
                        onPressed: () {
                          context
                              .read<LogBloc>()
                              .add(const LogEvent.viewLogList(page: 1));
                          Navigator.pop(context);
                        },
                        child: const Text('Refresh'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
        builder: (context, state) => state.when(
          initial: () => ListView(),
          loading: () => const LogShimmer(),
          loaded: (logs, page, hasReachedMax) => Scrollbar(
            controller: _scrollController,
            trackVisibility: true,
            interactive: true,
            child: ListView.builder(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: hasReachedMax ? logs.length : logs.length + 1,
              itemBuilder: (context, index) => index >= logs.length
                  ? const BottomLoader()
                  : LogCard(log: logs[index]),
            ),
          ),
          error: (error) => Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Text(error.type == 'DioExceptionType.connectionError'
                  ? 'Gagal terhubung ke server. Silakan periksa koneksi internet Anda.'
                  : error.message ?? 'Error'),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<LogBloc>().add(const LogEvent.viewLogList());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }
}

class LogCard extends StatelessWidget {
  final Log log;
  const LogCard({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.blue[100]?.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: log.node?.connectedSensor == 'dht'
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (log.airTemperature != null)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: SvgPicture.asset(
                          'assets/svg/temperature.svg',
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Text(
                        'Suhu: ${log.airTemperature?.temperature}°C',
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.75,
                        ),
                      ),
                    ],
                  ),
                if (log.humidity != null)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: SvgPicture.asset(
                          'assets/svg/humidity.svg',
                          width: 24,
                          height: 24,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Text(
                        'Kelembapan Udara: ${log.humidity?.humidity}%',
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.75,
                        ),
                      ),
                    ],
                  ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Icon(
                        Icons.access_time,
                        color: Colors.indigoAccent[700],
                        size: 24,
                      ),
                    ),
                    Text(
                      log.createdAt != null
                          ? DateFormat('EEEE, d MMMM yyyy HH:mm:ss')
                              .format(log.createdAt!.toLocal())
                          : '-',
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.75,
                      ),
                    ),
                  ],
                ),
              ],
            )
          : log.node?.connectedSensor == 'soil-moisture'
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ...List.generate(
                    log.soilMoistures?.length ?? 0,
                    (index) => Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: SvgPicture.asset(
                            'assets/svg/soil-moisture.svg',
                            width: 24,
                            height: 24,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Text(
                          'Kelembapan Tanah ${log.soilMoistures![index].plant?.location}: ${log.soilMoistures?[index].moisture}%',
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.75,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Icon(
                          Icons.access_time,
                          color: Colors.indigoAccent[700],
                          size: 24,
                        ),
                      ),
                      Text(
                        log.createdAt != null
                            ? DateFormat('EEEE, d MMMM yyyy HH:mm:ss')
                                .format(log.createdAt!.toLocal())
                            : '-',
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.75,
                        ),
                      ),
                    ],
                  ),
                ])
              : const SizedBox(),
    );
  }
}

class LogShimmer extends StatelessWidget {
  const LogShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: const SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              BannerPlaceholder(
                margin: EdgeInsets.all(0),
              ),
              SizedBox(height: 12),
              BannerPlaceholder(
                margin: EdgeInsets.all(0),
              ),
              SizedBox(height: 12),
              BannerPlaceholder(
                margin: EdgeInsets.all(0),
              ),
              SizedBox(height: 12),
              BannerPlaceholder(
                margin: EdgeInsets.all(0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
