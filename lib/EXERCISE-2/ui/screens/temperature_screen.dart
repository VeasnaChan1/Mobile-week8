import 'package:flutter/material.dart';


class TemperatureScreen extends StatefulWidget {
  TemperatureScreen({super.key});

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  String temperature='';

  void convert(String value){
    //(input * 9 / 5) + 32;
    double? celcius = double.tryParse(value);
    // convert the input(string) into double
    double farenheit= (celcius!*9/5)+32;
    setState(() {
      temperature=farenheit.toStringAsFixed(2);
    });
  }

  final InputDecoration inputDecoration = InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 1.0),
      borderRadius: BorderRadius.circular(12),
    ),
    hintText: 'Enter a temperature',
    hintStyle: const TextStyle(color: Colors.white),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Container(
            decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff16C062),
                Color(0xff00BCDC),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.thermostat_outlined,
                    size: 120,
                    color: Colors.white,
                  ),
                  const Center(
                    child: Text(
                      "Converter",
                      style: TextStyle(color: Colors.white, fontSize: 45),
                    ),
                  ),
                  const SizedBox(height: 50),
                  const Text("Temperature in Degrees:"),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: convert,
                    decoration: inputDecoration,
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 30),
                  const Text("Temperature in Fahrenheit:"),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(temperature),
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
