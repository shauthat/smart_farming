import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_farming/blocs/plant/plant_bloc.dart';
import 'package:smart_farming/blocs/soil_moisture/soil_moisture_bloc.dart';
import 'package:smart_farming/constants.dart';
import 'package:smart_farming/data/models/plant.dart';
import 'package:smart_farming/data/models/soil_moisture.dart';
import 'package:smart_farming/ui/app/bottom_loader.dart';

class PlantPage extends StatefulWidget {
  final Plant plant;
  const PlantPage({super.key, required this.plant});

  @override
  State<PlantPage> createState() => _PlantPageState();
}

class _PlantPageState extends State<PlantPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    final plantBloc = context.read<PlantBloc>();
    final soilMoistureBloc = context.read<SoilMoistureBloc>();

    plantBloc.state.maybeWhen(
      loaded: (plant) {
        if (plant.id != widget.plant.id) {
          soilMoistureBloc.state.maybeWhen(
            loaded: (plantId, soilMoistures, page, hasReachedMax) {
              if (plantId != widget.plant.id) {
                soilMoistureBloc.add(SoilMoistureEvent.viewSoilMoistureList(
                    plantId: widget.plant.id!, page: 1));
              }
            },
            orElse: () => soilMoistureBloc.add(
                SoilMoistureEvent.viewSoilMoistureList(
                    plantId: widget.plant.id!, page: 1)),
          );
        } else {
          soilMoistureBloc.state.maybeWhen(
            loaded: (plantId, soilMoistures, page, hasReachedMax) {
              if (plantId != widget.plant.id) {
                soilMoistureBloc.add(SoilMoistureEvent.viewSoilMoistureList(
                    plantId: widget.plant.id!, page: 1));
              }
            },
            orElse: () => soilMoistureBloc.add(
                SoilMoistureEvent.viewSoilMoistureList(
                    plantId: widget.plant.id!, page: 1)),
          );
        }
      },
      orElse: () {
        soilMoistureBloc.state.maybeWhen(
          loaded: (plantId, soilMoistures, page, hasReachedMax) {
            if (plantId != widget.plant.id) {
              soilMoistureBloc.add(SoilMoistureEvent.viewSoilMoistureList(
                  plantId: widget.plant.id!, page: 1));
            }
          },
          orElse: () => soilMoistureBloc.add(
              SoilMoistureEvent.viewSoilMoistureList(
                  plantId: widget.plant.id!, page: 1)),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<PlantBloc, PlantState>(
          builder: (context, state) {
            return Text(state.maybeWhen(
              loaded: (plant) =>
                  'Tanaman ${plant.id == widget.plant.id ? plant.location : widget.plant.location}',
              orElse: () => 'Tanaman ${widget.plant.location}',
            ));
          },
        ),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        backgroundColor: Colors.blue[200],
      ),
      backgroundColor: Colors.grey.shade100,
      body: RefreshIndicator(
        onRefresh: () async {
          context
              .read<PlantBloc>()
              .add(PlantEvent.viewPlant(plantId: widget.plant.id!));
          await Future.delayed(const Duration(seconds: 1));
        },
        child: Scrollbar(
          controller: _scrollController,
          trackVisibility: true,
          interactive: true,
          child: ListView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Stack(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.1,
                    color: Colors.blue[200],
                  ),
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: BlocConsumer<PlantBloc, PlantState>(
                      listener: (context, state) {
                        state.whenOrNull(
                          loading: () => context.read<SoilMoistureBloc>().add(
                              SoilMoistureEvent.viewPlant(
                                  plantId: widget.plant.id!)),
                          loaded: (plant) => context
                              .read<SoilMoistureBloc>()
                              .add(SoilMoistureEvent.viewPlantLoaded(
                                plantId: plant.id!,
                                soilMoistures: plant.soilMoistures ?? [],
                                page: 1,
                              )),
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
                                        context.read<PlantBloc>().add(
                                            PlantEvent.viewPlant(
                                                plantId: widget.plant.id!));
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
                      builder: (context, state) => state.maybeWhen(
                        initial: () => PlantInformation(plant: widget.plant),
                        loaded: (plant) => PlantInformation(
                            plant: plant.id == widget.plant.id
                                ? plant
                                : widget.plant),
                        orElse: () => const PlantInformationShimmer(),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  'Data Sensor',
                  style: GoogleFonts.lato(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 12, top: 0, right: 12, bottom: 12),
                child: BlocConsumer<SoilMoistureBloc, SoilMoistureState>(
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
                                    context.read<SoilMoistureBloc>().add(
                                        SoilMoistureEvent.viewSoilMoistureList(
                                            plantId: widget.plant.id!,
                                            page: 1));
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
                    initial: () => const SizedBox(),
                    loading: () => const SoilMoistureCardShimmer(
                      itemCount: 5,
                    ),
                    loaded: (plantId, soilMoistures, page, hasReachedMax) =>
                        soilMoistures.isNotEmpty
                            ? ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: hasReachedMax
                                    ? soilMoistures.length
                                    : soilMoistures.length + 1,
                                itemBuilder: (context, index) =>
                                    index >= soilMoistures.length
                                        ? const BottomLoader()
                                        : SoilMoistureCard(
                                            soilMoisture: soilMoistures[index],
                                          ),
                              )
                            : const Center(
                                child: Text('Tidak ada data sensor.')),
                    error: (error) => Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        child: Text(error.type ==
                                'DioExceptionType.connectionError'
                            ? 'Gagal terhubung ke server. Silakan periksa koneksi internet Anda.'
                            : error.message ?? 'Error'),
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
      context.read<SoilMoistureBloc>().add(
          SoilMoistureEvent.viewSoilMoistureList(plantId: widget.plant.id!));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }
}

class PlantImage extends StatelessWidget {
  final String url;
  const PlantImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        width: MediaQuery.of(context).size.width * 0.35,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return SizedBox(
            width: 160,
            height: 90,
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
                strokeWidth: 3,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => SizedBox(
          width: 165,
          height: 90,
          child: Center(
            child: Icon(
              Icons.error_outlined,
              size: 36,
              color: Colors.red[600],
            ),
          ),
        ),
      ),
    );
  }
}

class PlantInformation extends StatelessWidget {
  final Plant plant;
  const PlantInformation({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PlantImage(
          url: '$kSiteUrl/img/anggur.jpg',
        ),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plant.name ?? '-',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Text(
                  plant.location ?? '-',
                  style: const TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Text(
                  'Node: ${plant.node?.name ?? '-'}',
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
                Text(
                  'Urutan Sensor : ${plant.soilMoistureOrder}',
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SoilMoistureCard extends StatelessWidget {
  final SoilMoisture soilMoisture;
  const SoilMoistureCard({super.key, required this.soilMoisture});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        title: Text('Kelembapan Tanah : ${soilMoisture.moisture}%'),
        subtitle: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(
                Icons.access_time,
              ),
            ),
            Text(
              soilMoisture.createdAt != null
                  ? DateFormat('EEEE, d MMMM yyyy HH:mm:ss')
                      .format(soilMoisture.createdAt!.toLocal())
                  : '-',
            ),
          ],
        ),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}

class PlantInformationShimmer extends StatelessWidget {
  const PlantInformationShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 160,
              height: 90,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                ],
              ),
            )
          ],
        ));
  }
}

class SoilMoistureCardShimmer extends StatelessWidget {
  final int itemCount;
  const SoilMoistureCardShimmer({super.key, required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        children: List.generate(
          itemCount,
          (index) => Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            width: double.infinity,
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 8.0),
                  Container(
                    width: double.infinity,
                    height: 14,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
