// ignore_for_file: avoid_print
// import 'dart:io';

import 'package:network_info_plus/network_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:portscanner/constants.dart';
import 'package:network_tools/network_tools.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String output = '';
  String address = '';
  String address2 = '';
  String unknownNetwork = '';
  String output2 = '';
  String target = '';
  String output3 = '';
  int sp = 0;
  int ep = 0;

  String outputnew = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        toolbarHeight: 190,
        backgroundColor: kAppbarColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Column(
          children: <Widget>[
            Text(
              "PORT SCANNER",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  backgroundColor: Colors.black.withOpacity(0.5)),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Explore Networks, \nDiscover Connections.",
              textAlign: TextAlign.center,
              style: TextStyle(
                  letterSpacing: 5,
                  fontWeight: FontWeight.w800,
                  fontSize: 23,
                  backgroundColor: Colors.black.withOpacity(0.5)),
            )
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/home3.jpg'), fit: BoxFit.fill),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 30,
              ),
              Container(
                padding: const EdgeInsets.all(15),
                color: Colors.grey[100],
                child: Column(
                  children: [
                    const SizedBox(
                      height: 60,
                      child: Text(
                        "Find Devices on Your Network",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 23,
                          color: kTextColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height: 50,
                      child: TextField(
                        textAlign: TextAlign.start,
                        cursorColor: kTextColor,
                        decoration: InputDecoration(
                          hintText: "An IP address from target network",
                          hintStyle: TextStyle(
                            fontSize: 17,
                            color: kTextColor.withOpacity(0.6),
                          ),
                          filled: true,
                          fillColor: Colors.grey[300],
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                        onChanged: (value) {
                          address = value;
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            output = '';
                          });
                          final String subnet =
                              address.substring(0, address.lastIndexOf('.'));
                          final stream = HostScanner.getAllPingableDevices(
                              subnet,
                              firstHostId: 1,
                              lastHostId: 254, progressCallback: (progress) {
                            print('Progress for host discovery : $progress');
                          });
                          stream.listen((host) {
                            print('Found device: $host');
                            setState(() {
                              output = '$output \n Found Device: $host \n ';
                              // outputnew = output.substring(0, 20);
                            });
                          }, onDone: () {
                            print('Scan completed');
                            setState(() {
                              output = '$output \n Scan Complete \n';
                            });
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: kAppbarColor,
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.zero)),
                        child: const Text(
                          "Scan Your Network",
                          style: TextStyle(fontSize: 19, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Devices on your network",
                      style: TextStyle(
                          fontSize: 20,
                          color: kTextColor,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 300,
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        child: Scrollbar(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(output),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(15),
                color: Colors.grey[100],
                child: Column(
                  children: [
                    const Text(
                      "Find Devices on an Unknown Network",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 23,
                          color: kTextColor,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            output2 = '';
                          });
                          final address2 = await (NetworkInfo().getWifiIP());
                          setState(() {
                            unknownNetwork = address2.toString();
                          });
                          final String subnet = address2.toString().substring(
                              0, address2.toString().lastIndexOf('.'));
                          final stream = HostScanner.getAllPingableDevices(
                              subnet,
                              firstHostId: 1,
                              lastHostId: 254, progressCallback: (progress) {
                            print('Progress for host discovery : $progress');
                          });
                          stream.listen((host) {
                            print('Found device: $host');
                            setState(() {
                              // output2 =
                              //     '$output2 \n Network Address: $address2 \n Device: $host \n ';
                              // unknownNetwork =
                              //     '$unknownNetwork \n Network Address: $address2 \n';
                              output2 = '$output2 \n Device $host \n ';
                            });
                            // setState(() {
                            //   unknownNetwork =
                            //       '$unknownNetwork \n Network Address: $address2 \n';
                            // });
                          }, onDone: () {
                            print('Scan completed');
                            setState(() {
                              output2 = '$output2 \n Scan Complete \n';
                            });
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: kAppbarColor,
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.zero)),
                        child: const Text(
                          "Scan Unknown Network",
                          style: TextStyle(fontSize: 19, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        "Your IP Address",
                        style: TextStyle(
                            fontSize: 20,
                            color: kTextColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.grey[300]),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          unknownNetwork,
                          style: const TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Devices on network",
                      style: TextStyle(
                          fontSize: 20,
                          color: kTextColor,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: 300,
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        child: Scrollbar(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                output2,
                                style: const TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Container(
                padding: const EdgeInsets.all(15),
                color: Colors.grey[100],
                child: Column(
                  children: [
                    const Text(
                      "Find Open Ports on a Device",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 23,
                          color: kTextColor,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height: 50,
                      child: TextField(
                        textAlign: TextAlign.start,
                        cursorColor: kTextColor,
                        decoration: InputDecoration(
                          hintText: "IP address of the device",
                          hintStyle: TextStyle(
                            fontSize: 17,
                            color: kTextColor.withOpacity(0.6),
                          ),
                          filled: true,
                          fillColor: Colors.grey[300],
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                        onChanged: (value) {
                          target = value;
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: 50,
                      child: TextField(
                        textAlign: TextAlign.start,
                        cursorColor: kTextColor,
                        decoration: InputDecoration(
                          hintText: "Start port",
                          hintStyle: TextStyle(
                            fontSize: 17,
                            color: kTextColor.withOpacity(0.6),
                          ),
                          filled: true,
                          fillColor: Colors.grey[300],
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                        onChanged: (value) {
                          sp = int.parse(value);
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      height: 50,
                      child: TextField(
                        textAlign: TextAlign.start,
                        cursorColor: kTextColor,
                        decoration: InputDecoration(
                          hintText: "End port",
                          hintStyle: TextStyle(
                            fontSize: 17,
                            color: kTextColor.withOpacity(0.6),
                          ),
                          filled: true,
                          fillColor: Colors.grey[300],
                          border: const OutlineInputBorder(
                              borderSide: BorderSide.none),
                        ),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                        onChanged: (value) {
                          ep = int.parse(value);
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            output3 = '';
                          });

                          PortScanner.scanPortsForSingleDevice(target,
                              startPort: sp,
                              endPort: ep, progressCallback: (progress) {
                            print('Progress for port discovery : $progress');
                          }).listen((ActiveHost event) {
                            if (event.openPorts.isNotEmpty) {
                              print('Found open ports : ${event.openPorts}');
                              setState(() {
                                output3 =
                                    '$output3 \n Found Open Ports: ${event.openPorts} \n ';
                              });
                            }
                          }, onDone: () {
                            print('Scan completed');
                            setState(() {
                              output3 = '$output3  \n Scan Complete \n';
                            });
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: kAppbarColor,
                            shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.zero)),
                        child: const Text(
                          "Scan Device",
                          style: TextStyle(fontSize: 19, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Open ports on device",
                      style: TextStyle(
                          fontSize: 20,
                          color: kTextColor,
                          fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 300,
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        child: Scrollbar(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Text(
                                output3,
                                style: const TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              // Container(
              //   padding: const EdgeInsets.all(15),
              //   color: Colors.grey[100],
              //   child: Column(
              //     children: [
              //       const Text(
              //         "Check a Port Open on a Device",
              //         textAlign: TextAlign.center,
              //         style: TextStyle(
              //             fontSize: 23,
              //             color: kTextColor,
              //             fontWeight: FontWeight.w500),
              //       ),
              //       const SizedBox(
              //         height: 10,
              //       ),
              //       SizedBox(
              //         height: 50,
              //         child: TextField(
              //           textAlign: TextAlign.start,
              //           cursorColor: kTextColor,
              //           // controller: ipaddresscontroller,
              //           decoration: InputDecoration(
              //             hintText: "IP address of the device",
              //             hintStyle: TextStyle(
              //               fontSize: 17,
              //               color: kTextColor.withOpacity(0.6),
              //             ),
              //             filled: true,
              //             fillColor: Colors.grey[300],
              //             border: const OutlineInputBorder(
              //                 borderSide: BorderSide.none),
              //           ),
              //           style: const TextStyle(
              //             color: Colors.black,
              //             fontSize: 18,
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 15),
              //       SizedBox(
              //         height: 50,
              //         child: TextField(
              //           textAlign: TextAlign.start,
              //           cursorColor: kTextColor,
              //           // controller: ipaddresscontroller,
              //           decoration: InputDecoration(
              //             hintText: "Port",
              //             hintStyle: TextStyle(
              //               fontSize: 17,
              //               color: kTextColor.withOpacity(0.6),
              //             ),
              //             filled: true,
              //             fillColor: Colors.grey[300],
              //             border: const OutlineInputBorder(
              //                 borderSide: BorderSide.none),
              //           ),
              //           style: const TextStyle(
              //             color: Colors.black,
              //             fontSize: 18,
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 20),
              //       SizedBox(
              //         width: double.infinity,
              //         height: 45,
              //         child: ElevatedButton(
              //           onPressed: () async {
              //             bool isOpen =
              //                 (await PortScanner.isOpen('192.168.8.1', 80)) ==
              //                     null;
              //             print('$isOpen');
              //           },
              //           style: ElevatedButton.styleFrom(
              //               backgroundColor: kAppbarColor,
              //               shape: const RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.zero)),
              //           child: const Text(
              //             "Scan Device",
              //             style: TextStyle(fontSize: 19, color: Colors.white),
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 20),
              //       const Text(
              //         "Result",
              //         style: TextStyle(
              //             fontSize: 20,
              //             color: kTextColor,
              //             fontWeight: FontWeight.w500),
              //       ),
              //       const SizedBox(height: 10),
              //       Container(
              //         height: 50,
              //         decoration: BoxDecoration(color: Colors.grey[300]),
              //       ),
              //       const SizedBox(
              //         height: 10,
              //       ),
              //     ],
              //   ),
              // ),
              // const SizedBox(
              //   height: 30,
              // ),
              // Container(
              //   padding: const EdgeInsets.all(15),
              //   color: Colors.grey[100],
              //   child: Column(
              //     children: [
              //       const Text(
              //         "Check a List of Ports Open on a Device",
              //         textAlign: TextAlign.center,
              //         style: TextStyle(
              //             fontSize: 23,
              //             color: kTextColor,
              //             fontWeight: FontWeight.w500),
              //       ),
              //       const SizedBox(
              //         height: 20,
              //       ),
              //       SizedBox(
              //         height: 50,
              //         child: TextField(
              //           textAlign: TextAlign.start,
              //           cursorColor: kTextColor,
              //           // controller: ipaddresscontroller,
              //           decoration: InputDecoration(
              //             hintText: "IP address of the device",
              //             hintStyle: TextStyle(
              //               fontSize: 17,
              //               color: kTextColor.withOpacity(0.6),
              //             ),
              //             filled: true,
              //             fillColor: Colors.grey[300],
              //             border: const OutlineInputBorder(
              //                 borderSide: BorderSide.none),
              //           ),
              //           style: const TextStyle(
              //             color: Colors.black,
              //             fontSize: 18,
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 15),
              //       SizedBox(
              //         height: 50,
              //         child: TextField(
              //           textAlign: TextAlign.start,
              //           cursorColor: kTextColor,
              //           // controller: ipaddresscontroller,
              //           decoration: InputDecoration(
              //             hintText: "Port list",
              //             hintStyle: TextStyle(
              //               fontSize: 17,
              //               color: kTextColor.withOpacity(0.6),
              //             ),
              //             filled: true,
              //             fillColor: Colors.grey[300],
              //             border: const OutlineInputBorder(
              //                 borderSide: BorderSide.none),
              //           ),
              //           style: const TextStyle(
              //             color: Colors.black,
              //             fontSize: 18,
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 20),
              //       SizedBox(
              //         width: double.infinity,
              //         height: 45,
              //         child: ElevatedButton(
              //           onPressed: () {},
              //           style: ElevatedButton.styleFrom(
              //               backgroundColor: kAppbarColor,
              //               shape: const RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.zero)),
              //           child: const Text(
              //             "Scan Device",
              //             style: TextStyle(fontSize: 19, color: Colors.white),
              //           ),
              //         ),
              //       ),
              //       const SizedBox(height: 20),
              //       const Text(
              //         "Result",
              //         style: TextStyle(
              //             fontSize: 20,
              //             color: kTextColor,
              //             fontWeight: FontWeight.w500),
              //       ),
              //       const SizedBox(height: 10),
              //       Container(
              //         height: 50,
              //         decoration: BoxDecoration(color: Colors.grey[300]),
              //       ),
              //       const SizedBox(
              //         height: 10,
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
