import 'package:counter_provider/countcontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(color: Colors.black),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter App",
              style: TextStyle(
                color: const Color.fromARGB(255, 143, 135, 135),
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 50),

            Text(
              context.watch<Countcontroller>().c.count.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: (){

                    context.read<Countcontroller>().increment();
                  },
                  label: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 30,
                    weight: 30,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 9, 139, 14),
                    foregroundColor: const Color.fromARGB(255, 141, 237, 130),
                    shape: const CircleBorder(),
                    padding: EdgeInsets.all(24),
                  ),
                ),
                const SizedBox(width: 18),

                ElevatedButton.icon(
                  onPressed: () {
                                        context.read<Countcontroller>().decrement();

                  },
                  label: Icon(
                    Icons.minimize_outlined,
                    color: Colors.white,
                    size: 30,
                    weight: 30,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 223, 15, 0),
                    foregroundColor: const Color.fromARGB(255, 227, 68, 68),
                    shape: const CircleBorder(),
                    padding: EdgeInsets.all(24),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),

            ElevatedButton(
              onPressed: (){
                                    context.read<Countcontroller>().reset();

              },
              child: Text(
                "Reset",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 29, 28, 28),
                foregroundColor: const Color.fromARGB(255, 88, 86, 86),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
