import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:get/get.dart';
import 'package:voice_of_silence/core/resources/assets_manager.dart';
import 'package:voice_of_silence/core/resources/color_manager.dart';
import 'package:voice_of_silence/core/resources/styles.dart';
import 'dart:async';

import '../../controller/themeController.dart';
import '../../core/responsive/responsive_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Widget> items = [
    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image(
        image: AssetImage(ImageAssets.carousalSlider1),
        fit: BoxFit.cover,
      ),
    ),
    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image(
        image: AssetImage(ImageAssets.carousalSlider2),
        fit: BoxFit.cover,
      ),
    ),
    ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image(
        image: AssetImage(ImageAssets.carousalSlider3),
        fit: BoxFit.cover,
      ),
    ),
  ];

  BluetoothDevice? connectedDevice;
  int batteryLevel = 0;
  bool isConnected = false;
  bool isScanning = false;
  StreamSubscription? connectionSubscription;
  StreamSubscription? scanSubscription;

  @override
  void initState() {
    super.initState();
    _checkBluetoothAndConnect();
  }

  @override
  void dispose() {
    connectionSubscription?.cancel();
    scanSubscription?.cancel();
    super.dispose();
  }

  Future<void> _checkBluetoothAndConnect() async {
    var adapterState = await FlutterBluePlus.adapterState.first;
    if (adapterState != BluetoothAdapterState.on) {
      _showBluetoothOffDialog();
      return;
    }
    await _startScan();
  }

  Future<void> _startScan() async {
    if (isScanning) return;

    setState(() => isScanning = true);

    await FlutterBluePlus.stopScan();
    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));

    scanSubscription = FlutterBluePlus.scanResults.listen((results) {
      for (ScanResult result in results) {
        if (result.device.platformName.contains('HUAWEI') ||
            result.device.platformName.contains('Glove') ||
            result.device.platformName.contains('VOS')) {
          _connectToDevice(result.device);
          break;
        }
      }
    });
  }

  Future<void> _connectToDevice(BluetoothDevice device) async {
    await FlutterBluePlus.stopScan();
    setState(() => isScanning = false);

    await device.connect(timeout: const Duration(seconds: 15));

    setState(() {
      connectedDevice = device;
      isConnected = true;
    });

    connectionSubscription =
        device.connectionState.listen((BluetoothConnectionState state) {
          setState(() {
            isConnected = state == BluetoothConnectionState.connected;
          });

          if (state == BluetoothConnectionState.disconnected) {
            connectedDevice = null;
            batteryLevel = 0;
            _startScan();
          }
        });

    await _discoverServicesAndReadBattery(device);
  }

  Future<void> _discoverServicesAndReadBattery(
      BluetoothDevice device) async {
    List<BluetoothService> services = await device.discoverServices();

    for (BluetoothService service in services) {
      if (service.uuid.toString().toLowerCase() ==
          '0000180f-0000-1000-8000-00805f9b34fb') {
        for (BluetoothCharacteristic c in service.characteristics) {
          if (c.uuid.toString().toLowerCase() ==
              '00002a19-0000-1000-8000-00805f9b34fb') {
            var value = await c.read();
            if (value.isNotEmpty) {
              setState(() => batteryLevel = value[0]);
            }
          }
        }
      }
    }
  }

  Future<void> _disconnect() async {
    await connectedDevice?.disconnect();
    setState(() {
      connectedDevice = null;
      isConnected = false;
      batteryLevel = 0;
    });
  }

  void _showBluetoothOffDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Bluetooth is Off'.tr),
        content:
        Text('Please turn on Bluetooth to connect to Smart Glove'.tr),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _checkBluetoothAndConnect();
            },
            child: Text('Retry'.tr),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      body: ResponsiveContainer(
        padding: EdgeInsets.all(responsive.scale(20)),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Text(
                "Good Morning".tr,
                style: TextStyles.font15BlackRegular.copyWith(
                  fontSize: responsive.scaleFontSize(15),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Text(
                "Welcome back John!".tr,
                style: TextStyles.font20BlackBold.copyWith(
                  fontSize: responsive.scaleFontSize(20),
                  color: themeController.themeMode.value == ThemeMode.dark
                      ? ColorManager.white
                      : null,
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: responsive.scale(20))),

            SliverToBoxAdapter(
              child: CarouselSlider(
                items: items,
                options: CarouselOptions(
                  height: responsive.scale(200),
                  viewportFraction: responsive.isDesktop ? 0.5 : 0.8,
                  autoPlay: true,
                  enlargeCenterPage: true,
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: responsive.scale(20))),

            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: ColorManager.darkGreen),
                  borderRadius:
                  BorderRadius.circular(responsive.scale(20)),
                ),
                padding: EdgeInsets.all(responsive.scale(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Smart Glove Status".tr,
                      style: TextStyles.font20BlackBold.copyWith(
                        fontSize: responsive.scaleFontSize(20),
                        color: ColorManager.darkGreen,
                      ),
                    ),
              
                    SizedBox(height: responsive.scale(20)),
              
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Battery".tr,
                          style: TextStyle(
                            fontSize:
                            responsive.scaleFontSize(16),
                          ),
                        ),
                        Text(
                          "$batteryLevel%",
                          style: TextStyle(
                            fontSize:
                            responsive.scaleFontSize(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
              
                    SizedBox(height: responsive.scale(10)),
              
                    ClipRRect(
                      borderRadius:
                      BorderRadius.circular(responsive.scale(10)),
                      child: LinearProgressIndicator(
                        value: batteryLevel / 100,
                        minHeight: responsive.scale(12),
                        backgroundColor: Colors.grey.shade300,
                        valueColor:
                        AlwaysStoppedAnimation<Color>(
                          ColorManager.darkGreen,
                        ),
                      ),
                    ),
              
                    SizedBox(height: responsive.scale(12)),
              
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed:
                        isConnected ? _disconnect : _startScan,
                        icon: Icon(
                          isConnected
                              ? Icons.bluetooth_disabled
                              : Icons.refresh,
                          size: responsive.scaleIconSize(16),
                        ),
                        label: Text(
                          isConnected
                              ? 'Disconnect'.tr
                              : 'Reconnect'.tr,
                          style: TextStyle(
                            fontSize:
                            responsive.scaleFontSize(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: responsive.scale(20))),

            SliverToBoxAdapter(
              child: Text(
                "Resent Translations".tr,
                style: TextStyles.font15blackBold.copyWith(
                  fontSize: responsive.scaleFontSize(15),
                  color: themeController.themeMode.value ==
                      ThemeMode.dark
                      ? ColorManager.white
                      : null,
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: responsive.scale(10))),

            SliverList(
              delegate: SliverChildBuilderDelegate(
                  (_,index) => Card(
                    color:  themeController.themeMode.value == ThemeMode.dark ? ColorManager.white : null,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                        ColorManager.lightGrey,
                        child: Icon(
                          Icons.access_time,
                          size:
                          responsive.scaleIconSize(20),
                          color: ColorManager.darkGreen,
                        ),
                      ),
                      title: Text(
                        "Hello, how are you?",
                        style: TextStyles.font16greenSemiBold
                            .copyWith(
                          fontSize:
                          responsive.scaleFontSize(16),
                        ),
                      ),
                      subtitle: Text(
                        "مرحبا كيف حالك؟",
                        style: TextStyles.font16greenSemiBold
                            .copyWith(
                          fontSize:
                          responsive.scaleFontSize(16),
                        ),
                      ),
                      trailing: Icon(
                        Icons.play_arrow,
                        size:
                        responsive.scaleIconSize(22),
                        color: ColorManager.darkGreen,
                      ),
                    ),
                  ),
                childCount: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
