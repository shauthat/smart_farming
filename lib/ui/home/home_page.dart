import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_farming/blocs/dashboard/dashboard_bloc.dart';
import 'package:smart_farming/ui/auth/login_page.dart';
import 'package:smart_farming/ui/home/plant/plant_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final PageController _pageViewController = PageController();
  TabController? _tabController;

  @override
  void initState() {
    super.initState();

    context.read<DashboardBloc>().state.whenOrNull(
        initial: () => context
            .read<DashboardBloc>()
            .add(const DashboardEvent.viewDashboard()));
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentDateTime = DateTime.now();
    final isDayTime = currentDateTime.hour >= 6 && currentDateTime.hour < 18;
    final currentLottieDateTimeAsset =
        isDayTime ? 'assets/lottie/noon.json' : 'assets/lottie/night.json';
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DashboardBloc>().add(const DashboardEvent.viewDashboard());
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue[400],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('EEEE, d MMMM yyyy').format(currentDateTime),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      BlocBuilder<DashboardBloc, DashboardState>(
                        builder: (context, state) {
                          return Text(
                            '${state.maybeWhen(
                              loaded: (dashboard) =>
                                  dashboard.airTemperature?.temperature ?? '-',
                              orElse: () => 0,
                            )}°C',
                            style: GoogleFonts.inter(
                              fontSize: 50,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                      BlocBuilder<DashboardBloc, DashboardState>(
                        builder: (context, state) {
                          return Text(
                            'Humidity ${state.maybeWhen(
                              loaded: (dashboard) =>
                                  dashboard.humidity?.humidity ?? '-',
                              orElse: () => 0,
                            )}%',
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  Lottie.asset(
                    currentLottieDateTimeAsset,
                    width: 150,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          Text(
            "Tanaman",
            style: GoogleFonts.lato(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocConsumer<DashboardBloc, DashboardState>(
            listener: (context, state) {
              state.whenOrNull(
                error: (error) => error.statusCode == 401
                    ? Navigator.pushReplacement(context, MaterialPageRoute(
                        builder: (context) {
                          return const LoginPage();
                        },
                      ))
                    : showDialog(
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
                                    context.read<DashboardBloc>().add(
                                        const DashboardEvent.viewDashboard());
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
            builder: (context, state) {
              return state.when(
                initial: () => const SizedBox(),
                loading: () => const PlantCardShimmer(),
                loaded: (dashboard) {
                  if (dashboard.plants != null &&
                      dashboard.plants!.isNotEmpty) {
                    final int pageCount = (dashboard.plants!.length / 4).ceil();

                    if (_tabController == null ||
                        _tabController?.length != pageCount) {
                      _tabController?.dispose();

                      _tabController = TabController(
                        length: pageCount,
                        vsync: this,
                        initialIndex: 0,
                      );
                    } else if (_tabController?.length == pageCount) {
                      _tabController?.animateTo(0);
                    }

                    return Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.width - 24,
                          child: PageView.builder(
                            controller: _pageViewController,
                            onPageChanged: (index) {
                              _tabController?.animateTo(index);
                            },
                            itemCount: pageCount,
                            itemBuilder: (context, index) {
                              final startIndex = index * 4;
                              final endIndex = (startIndex + 4)
                                  .clamp(0, dashboard.plants!.length);
                              final plantPage = dashboard.plants!
                                  .sublist(startIndex, endIndex);

                              return GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                ),
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: plantPage.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => PlantPage(
                                              plant: plantPage[index],
                                            ),
                                          ));
                                    },
                                    borderRadius: BorderRadius.circular(12),
                                    child: Card(
                                      color: Colors.white,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          LayoutBuilder(
                                            builder: (context, constraints) {
                                              final size = constraints.maxWidth;
                                              return Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  CircleAvatar(
                                                    backgroundColor:
                                                        Colors.blue[100],
                                                    radius: size * 0.33,
                                                  ),
                                                  SvgPicture.asset(
                                                    'assets/svg/plant.svg',
                                                    width: size * 0.55,
                                                    height: size * 0.55,
                                                    fit: BoxFit.contain,
                                                  ),
                                                  if (plantPage[index]
                                                          .latestSoilMoisture !=
                                                      null)
                                                    Positioned(
                                                      top: size * 0.435,
                                                      child: Text(
                                                        plantPage[index]
                                                                    .latestSoilMoisture
                                                                    ?.moisture !=
                                                                null
                                                            ? '${plantPage[index].latestSoilMoisture!.moisture}%'
                                                            : '--%',
                                                        style:
                                                            GoogleFonts.inter(
                                                          fontSize:
                                                              size * 0.065,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    )
                                                ],
                                              );
                                            },
                                          ),
                                          const SizedBox(height: 6),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            child: Text(
                                              plantPage[index].name ?? '-',
                                              textAlign: TextAlign.center,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.inter(
                                                fontSize: 18,
                                              ),
                                            ),
                                          ),
                                          if (plantPage[index].location !=
                                                  null &&
                                              plantPage[index]
                                                  .location!
                                                  .trim()
                                                  .isNotEmpty)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    '(',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                  Flexible(
                                                    child: Text(
                                                      '${plantPage[index].location}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                  Text(
                                                    ')',
                                                    style: GoogleFonts.inter(
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        TabPageSelector(
                          controller: _tabController,
                          selectedColor: Colors.blue,
                        ),
                      ],
                    );
                  } else {
                    return const Padding(
                      padding: EdgeInsets.all(12),
                      child: Center(child: Text('Tidak ada data tanaman.')),
                    );
                  }
                },
                error: (error) => Padding(
                  padding: const EdgeInsets.all(12),
                  child: Center(
                    child: Text(error.type == 'DioExceptionType.connectionError'
                        ? 'Gagal terhubung ke server. Silakan periksa koneksi internet Anda.'
                        : error.message ?? 'Error'),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class PlantCardShimmer extends StatelessWidget {
  const PlantCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 4,
      itemBuilder: (context, index) => Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.amber,
          ),
        ),
      ),
    );
  }
}
