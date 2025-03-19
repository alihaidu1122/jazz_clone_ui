import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/home_page.dart';

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({super.key});

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {
  var isTransactionSoundEnabled = true;
  var isBiometricEnabled = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkblackColor,
      appBar: AppBar(
        backgroundColor: darkblackColor,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back,
              color: primWhiteColor,
            )),
        title: const Center(
          child: Text(
            "My Account",
            style: TextStyle(
                color: primWhiteColor,
                fontSize: 17,
                fontWeight: FontWeight.bold,
                letterSpacing: 1),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            image: const DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(
                                "assets/images/ali.jpg",
                              ),
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.amber, width: 2),
                            // color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Shahid Ahmad',
                              style: TextStyle(
                                fontSize: 15,
                                color: primWhiteColor,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 2,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'view my profile',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: yellowColor,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_right_alt,
                                  color: yellowColor,
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      "Security",
                      style: TextStyle(color: greywhiteColor),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.password, color: yellowColor),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Change MPIN",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: primWhiteColor),
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // Aligns text & switch
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.fingerprint_outlined, color: yellowColor),
                        SizedBox(width: 10),
                        Text(
                          "Biometric Permission",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: primWhiteColor),
                        ),
                      ],
                    ),
                    Switch(
                      value: isBiometricEnabled, 
                      onChanged: (bool value) {
                        setState(() {
                          isBiometricEnabled = value;
                        });
                      },
                      activeColor: yellowColor, 
                      inactiveThumbColor: greenColor, 
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      "Preference",
                      style: TextStyle(color: greywhiteColor),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween, // Align items properly
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.volume_up, color: yellowColor),
                        SizedBox(width: 10),
                        Text(
                          "Transaction Sound",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: primWhiteColor),
                        ),
                      ],
                    ),
                    Switch(
                      value: isTransactionSoundEnabled, // Boolean value
                      onChanged: (bool value) {
                        setState(() {
                          isTransactionSoundEnabled = value;
                        });
                      },
                      activeColor: greenColor, // Switch color when ON
                      inactiveThumbColor: greenColor, // Switch color when OFF
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      "Support & Legal",
                      style: TextStyle(color: greywhiteColor),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.help_outline, color: yellowColor),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Help & Support",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: primWhiteColor),
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.description, color: yellowColor),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Terms & Conditions",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: primWhiteColor),
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Row(
                  children: [
                    Icon(Icons.power_settings_new_outlined,
                        color: primaryColor),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Logout",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: primaryColor),
                    ),
                  ],
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                child: Text(
                  "App version 9.0.5",
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: greywhiteColor),
                ),
              ),
              const Divider(
                thickness: 0.2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
