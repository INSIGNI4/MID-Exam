import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';


void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

  final List<Map<String, String>> imgList = [

    {
      'url' : 'https://tse2.mm.bing.net/th/id/OIP.kxPc890Pl-WTikIot05WBQHaFj?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'MISSION : GRC is creating a culture for successful, socially responsible, morally upright skilled workers, and highly competent individual, through value based education. ',
    },
    {
      'url' : 'https://tse2.mm.bing.net/th/id/OIP.aimSEcHy5gG_fyQElVC28gHaKe?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'VISION : A global community of excellent individuals with values',
    },
    {
      'url' : 'https://tse3.mm.bing.net/th/id/OIP.NaMUr9wQY69VhvCfcv6iDAHaC0?r=0&rs=1&pid=ImgDetMain&o=7&rm=3',
      'description' : 'College of Computer Studies',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text('',
            style: TextStyle(
              fontSize: 28,
              color: Colors.red,
            ),),
            leading: Builder(builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
            ),
          ),

          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Image.network(
                    'https://th.bing.com/th/id/R.1f99f673ee45e3d0c115c49f859294e6?rik=nf2%2bMwdMeBHVow&riu=http%3a%2f%2fglobalreciprocalcollegeswebsite.weebly.com%2fuploads%2f4%2f4%2f9%2f7%2f44975003%2f3514826.jpg&ehk=nW4elIS%2fngL1JS2IE4bd7z1vG%2b%2bmjjbGJ976YEJlSDQ%3d&risl=&pid=ImgRaw&r=0',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTracer) => Text(
                      'missing logo',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 24,
                      ),
                    ),

                  ),
                ),

                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('HOME'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('SETTINGS'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('ABOUT'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
                child: Text(
                  'Welcome to GRC',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),

              Padding(padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: CarouselSlider(
                  options: CarouselOptions(
                    height: 300.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  items: imgList.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              item['url']!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context,error,stackTracer) => const Icon(Icons.error),
                            ),
                          ),

                          Container(
                            color: Colors.redAccent.withOpacity(0.11),
                            padding: const EdgeInsets.all(8.0),
                            margin: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              item['description']!,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,

                              ),
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,

                            ),
                          ),
                        ],
                      ),

                    );
                  }).toList(),
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
                child: Text('Touching Hearts, Renewing Minds, Transforming Lives',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,


                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
                  child: Center(
                    child: Image.network(
                      'https://th.bing.com/th/id/R.1f99f673ee45e3d0c115c49f859294e6?rik=nf2%2bMwdMeBHVow&riu=http%3a%2f%2fglobalreciprocalcollegeswebsite.weebly.com%2fuploads%2f4%2f4%2f9%2f7%2f44975003%2f3514826.jpg&ehk=nW4elIS%2fngL1JS2IE4bd7z1vG%2b%2bmjjbGJ976YEJlSDQ%3d&risl=&pid=ImgRaw&r=0',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTracer) => Text(
                        'missing logo',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 24,
                        ),
                      ),

                    ),
                  )
              ),

            ],

          ),
        )
    );
  }

}