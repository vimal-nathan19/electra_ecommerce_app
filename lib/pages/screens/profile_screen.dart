import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF9FAFB),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 80),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage("lib/assets/images/man 1.jpg"),
                ),
                SizedBox(height: 10),
                Text("Vimal Nathan", style: TextStyle(fontSize: 25)),
                Text(
                  "Edit",
                  style: TextStyle(fontSize: 20, color: Color(0xffb1b9c2)),
                ),
              ],
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: accountDetails(
              data: Icon(Icons.person),
              data1: Text("Profile Info"),
              data2: IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_drop_down_sharp),
              ),
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: accountDetails(
              data: Icon(Icons.checklist),
              data1: Text("My Orders"),
              data2: IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_drop_down_sharp),
              ),
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: accountDetails(
              data: Icon(Icons.payment),
              data1: Text("Payment Methods"),
              data2: IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_drop_down_sharp),
              ),
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: accountDetails(
              data: Icon(Icons.settings),
              data1: Text("Settings"),
              data2: IconButton(
                onPressed: () {},
                icon: Icon(Icons.arrow_drop_down_sharp),
              ),
            ),
          ),
        ],
      ),
    );
  }

  ListTile accountDetails({required data, required data1, required data2}) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      leading: data,
      title: data1,
      trailing: data2,
      tileColor: Color(0xfffdfdfd),
    );
  }
}

// ExpansionTile accountDetails({required data}) {
//   return ExpansionTile(
//     leading: data["icon1"],
//     title: data["text"],
//     backgroundColor: Color(0xfffdfdfd),
//     children: [
//       ListTile(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//         trailing: data["icon2"],
//       )
//     ],
//   );
// }
