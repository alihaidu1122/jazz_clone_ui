import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/home_page.dart';
import 'package:jazz_clone/view/number_pad.dart';
import 'package:jazz_clone/view/home_screen.dart';

class GetstartOrGuestScreen extends StatelessWidget {
  const GetstartOrGuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        height: height * .999,
        width: double.infinity,
        color: primWhiteColor,
        child: Column(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.only(bottomLeft: Radius.circular(30)),
              child: Column(
                children: [
                  Container(
                    height: height * .62, // Reduced height slightly
                    color: darkblackColor,
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: width * .1),
                              const Center(
                                child: Text(
                                  'Jazz Cash',
                                  style: TextStyle(
                                    color: primWhiteColor,
                                    letterSpacing: 2,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(height: width * .1),
                              SvgPicture.asset(
                                "assets/icons/safemoney.svg",
                                color: primWhiteColor,
                                width: width * .2,
                                height: width * .45, // Adjusted for better fit
                              ),
                              SizedBox(height: width * .1),
                              const Center(
                                child: Text(
                                  'Security',
                                  style: TextStyle(
                                    color: primWhiteColor,
                                    letterSpacing: 3,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Center(
                                child: Text(
                                  'Banking Security protecting you',
                                  style: TextStyle(
                                    color: primWhiteColor,
                                    letterSpacing: 2,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: width * .2,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                3,
                                (index) => Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  width: index == 1 ? 18 : 8,
                                  height: index == 1 ? 8 : 8,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color:
                                        index == 1 ? yellowColor : Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.1),
                            child: ClipPath(
                              clipper: MoreCircularTopClipper(),
                              child: Container(
                                height: width * .15,
                                width: double.infinity,
                                color: yellowColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: darkblackColor,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.only(topRight: Radius.circular(30)),
                child: Container(
                  height: height * .36,
                  width: double.infinity,
                  color: primWhiteColor,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 17.0, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Get Started',
                          style: TextStyle(
                              fontSize: 25, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: width * .03),
                        const Text(
                          'Enter your mobile number',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.grey),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  const GetStarterPadScreen(),
                            ),
                          ),
                          child: const Text(
                            "03XX-XXXXXXX",
                            style: TextStyle(
                              letterSpacing: 1,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: greywhiteColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: width * .07),
                        Container(
                          height: width * .15,
                          width: width * .6,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: darkblackColor, width: 2),
                          ),
                          child:  Center(
                            child: InkWell(
                                onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  const HomeScreenPage(),
                            )),
                              child: const Text(
                                'or Explore as a guest',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MoreCircularTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double curveHeight = size.height * 1.2; // Increase for more curvature

    path.moveTo(0, curveHeight);
    path.quadraticBezierTo(
        size.width / 2, -curveHeight / 2, size.width, curveHeight);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
