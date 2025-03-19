import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:jazz_clone/colors.dart';
import 'package:jazz_clone/view/my_account.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class HomeScreen extends StatelessWidget {
  List<String> titles = [
    "Money Transfer",
    "Utility Bill",
    "Load & Packages",
    "Banking & Finance",
  ];
  List<String> iconPaths = [
    "assets/icons/send.svg",
    "assets/icons/recipts.svg",
    "assets/icons/box.svg",
    "assets/icons/finance.svg"
  ];
  /////////////////
  List<String> titles1 = [
    "Debit Card",
    "Mobile Package",
    "Gov. Payments",
    "Insurance",
  ];

  List<String> iconPaths2 = [
    "assets/icons/send.svg",
    "assets/icons/box.svg",
    "assets/icons/gov.pay1.svg",
    "assets/icons/protect1.svg"
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: primWhiteColor,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300.0,
                floating: false,
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0, // No harsh shadow

                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  background: ClipRRect(
                    borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30)),
                    child: Container(
                      color: darkblackColor,
                      child: SafeArea(
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'JazzCash',
                                    style: TextStyle(
                                        fontSize: 23,
                                        color: primWhiteColor,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 3),
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.help_outline,
                                        size: 30,
                                        color: primWhiteColor,
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const MyAccountScreen()),
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.more_horiz_rounded,
                                          size: 30,
                                          color: primWhiteColor,
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                            const Divider(
                              thickness: .2,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 50,
                                                  width: 50,
                                                  decoration: BoxDecoration(
                                                    image:
                                                        const DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: AssetImage(
                                                        "assets/images/ali.jpg",
                                                      ),
                                                    ),
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: Colors.amber,
                                                        width: 2),
                                                    // color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                const Text(
                                                  'Shahid Ahmad',
                                                  style: TextStyle(
                                                    fontSize: 17,
                                                    color: primWhiteColor,
                                                    fontWeight: FontWeight.w300,
                                                    letterSpacing: 2,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Positioned(
                                          right: 8,
                                          top: 10,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: textColor,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: const Padding(
                                              padding: EdgeInsets.all(12.0),
                                              child: Icon(
                                                Icons.qr_code_scanner,
                                                color: primWhiteColor,
                                                size: 35,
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
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Container(
                                height: width * 0.2,
                                child: Stack(
                                  alignment: Alignment.centerRight,
                                  children: [
                                    Row(
                                      children: [
                                        const Text('Rs.',
                                            style: TextStyle(
                                                fontSize: 26,
                                                color: primWhiteColor,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 2)),
                                        const Text('570',
                                            style: TextStyle(
                                                fontSize: 30,
                                                color: primWhiteColor,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 2)),
                                        const Text('.00',
                                            style: TextStyle(
                                                fontSize: 20,
                                                color: primWhiteColor,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 2)),
                                        IconButton(
                                            onPressed: () {},
                                            icon: const Icon(
                                              Icons.repeat_outlined,
                                              color: Colors.amber,
                                            )),
                                      ],
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 5,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: textColor,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        height: width * .1,
                                        width: width * .22,
                                        child: const Center(
                                          child: Text(
                                            "Loan",
                                            style: TextStyle(
                                                letterSpacing: 1,
                                                fontSize: 17,
                                                color: Colors.amber),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(height: width * .04),
                            Row(
                              children: [
                                SizedBox(width: width * .05),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    height: width * .12,
                                    decoration: BoxDecoration(
                                        color: redButtonColor,
                                        borderRadius:
                                            BorderRadius.circular(50)),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.add,
                                            color: primWhiteColor, size: 24),
                                        Text(
                                          'Add money',
                                          style: TextStyle(
                                              letterSpacing: 1,
                                              color: greywhiteColor),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: width * .06),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    height: width * .12,
                                    decoration: BoxDecoration(
                                        color: Colors.grey,
                                        borderRadius:
                                            BorderRadius.circular(50)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.payment,
                                            color: primWhiteColor, size: 22),
                                        SizedBox(width: width * .01),
                                        const Text(
                                          'Add money',
                                          style: TextStyle(
                                              letterSpacing: 1,
                                              color: primWhiteColor),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: width * .05),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  color: darkblackColor,
                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.only(topRight: Radius.circular(30)),
                    child: Container(
                      color: primWhiteColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "My JazzCash",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 2),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 4),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color.fromARGB(
                                          255, 205, 202, 202)),
                                  child: const Row(
                                    children: [
                                      Icon(
                                        Icons.edit,
                                        size: 12,
                                      ),
                                      Text(
                                        'Edit',
                                        style: TextStyle(fontSize: 12),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            // SizedBox(height: 10),

                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxHeight:
                                    400, // **Limit the height to avoid overflow**
                              ),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: .6,
                                ),
                                itemCount: 4,
                                itemBuilder: (context, index) {
                                  return Container(
                                    // color: Colors.amber,
                                    child: Column(
                                      // mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(17),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                              width: .2,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.white
                                                    .withOpacity(0.8),
                                                blurRadius: 10,
                                                spreadRadius: 5,
                                                offset: const Offset(3, 3),
                                              ),
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.2),
                                                blurRadius: 6,
                                                spreadRadius: 2,
                                                offset: const Offset(0,
                                                    4), // Shift down slightly
                                              ),
                                            ],
                                          ),
                                          child: SvgPicture.asset(
                                            iconPaths[
                                                index], // Load dynamically
                                            width: 40,
                                            height: 40,
                                            color: Colors
                                                .black, // Optional: Change color if needed
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          titles[index],
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Top Picks For You",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxHeight: 400,
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4, // Four items per row
                            crossAxisSpacing: 12, // Horizontal spacing
                            mainAxisSpacing: 12, // Vertical spacing
                            childAspectRatio: .6, // Maintains square proportion
                          ),
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            return Container(
                              // color: Colors.amber,
                              child: Column(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(17),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                        width: .2,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withOpacity(0.8),
                                          blurRadius: 10,
                                          spreadRadius: 5,
                                          offset: const Offset(3, 3),
                                        ),
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.2),
                                          blurRadius: 6,
                                          spreadRadius: 2,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: SvgPicture.asset(
                                      iconPaths2[index],
                                      width: 40,
                                      height: 40,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    titles1[index],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        height: width * .2,
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.06,
            minChildSize: 0.06, 
            maxChildSize: 0.85,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5)],
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (context) => SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.9,
                                child: buildGridView(),
                              ),
                            );
                          },
                          child: const Icon(Icons.swipe_up)),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: buildGridView(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildGridView() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: .6,
      ),
      itemCount: iconPaths2.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300, width: .2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.8),
                    blurRadius: 10,
                    spreadRadius: 5,
                    offset: const Offset(3, 3),
                  ),
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 6,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SvgPicture.asset(
                iconPaths2[index],
                width: 40,
                height: 40,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              titles1[index],
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        );
      },
    );
  }
}
