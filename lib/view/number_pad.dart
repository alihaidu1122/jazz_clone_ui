import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/home_page.dart';

class GetStarterPadScreen extends StatefulWidget {
  const GetStarterPadScreen({super.key});

  @override
  _GetStarterPadScreenState createState() => _GetStarterPadScreenState();
}

class _GetStarterPadScreenState extends State<GetStarterPadScreen> {
  String enteredNumber = '';

  void _onNumberTap(String number) {
    if (enteredNumber.length < 11) {
      setState(() {
        enteredNumber += number;
      });
    }
  }

  void _onDelete() {
    if (enteredNumber.isNotEmpty) {
      setState(() {
        enteredNumber = enteredNumber.substring(0, enteredNumber.length - 1);
      });
    }
  }

  void _onContinue() {
    if (enteredNumber.length == 11) {
      // print("Proceeding with number: $enteredNumber");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid 11-digit number")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkblackColor,
        leading: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.arrow_back,
              color: primWhiteColor,
            )),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreenPage()),
                );
              },
              icon: const Icon(
                Icons.home_outlined,
                color: primWhiteColor,
                size: 30,
              )),
        ],
      ),
      backgroundColor: darkblackColor, // JazzCash dark theme
      body: Column(
        children: [
          const Spacer(),
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30)),
            child: Container(
              height: height * .85,
              decoration: const BoxDecoration(color: Colors.white),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: width * .2,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Get Started',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            'Enter your mobile number',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey),
                          )
                        ],
                      ),
                    ),
                  ),

                  Container(
                    width: width * 0.99,
                    height: width * .5,
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F3F3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              enteredNumber.isEmpty
                                  ? "03XX-XXXXXXX"
                                  : enteredNumber,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: enteredNumber.isEmpty
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  //  SizedBox(height: width*.5),

           
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.5,
                        ),
                        itemCount: 12,
                        itemBuilder: (context, index) {
                          if (index == 9) {
                            return const SizedBox.shrink(); // Empty space below the 9
                          } else if (index == 10) {
                            return _buildNumberButton("0");
                          } else if (index == 11) {
                            return _buildDeleteButton();
                          } else {
                            return _buildNumberButton((index + 1).toString());
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: width * .1,
                  ),

                  const SizedBox(height: 20),

                  InkWell(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreenPage()),
                    ),
                    child: Container(
                      width: width * .8,
                      height: width * .12,
                      decoration: BoxDecoration(
                          color: darkblackColor,
                          borderRadius: BorderRadius.circular(30)),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 22),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Next',
                              style: TextStyle(color: yellowColor),
                            ),
                            Icon(Icons.arrow_right_alt,
                                color: yellowColor, size: 20)
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// **Builds Number Buttons**
  Widget _buildNumberButton(String number) {
    return GestureDetector(
      onTap: () => _onNumberTap(number),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(
          number,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  /// **Delete Button**
  Widget _buildDeleteButton() {
    return GestureDetector(
      onTap: _onDelete,
      child: Container(
        decoration: const BoxDecoration(
          // color: Colors.red,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: const Icon(Icons.backspace_outlined, size: 30, color: darkblackColor),
      ),
    );
  }
}
