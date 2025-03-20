import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CalendarState createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  DateTime _selectedDate = DateTime.now(); // Date sélectionnée
  DateTime _focusedDate = DateTime.now(); // Date actuelle affichée

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          // Calendrier avec une hauteur réduite
          // ignore: inference_failure_on_instance_creation
          TableCalendar(
            firstDay: DateTime.now(),
            lastDay: DateTime(DateTime.now().year + 1),
            focusedDay: _focusedDate,
            selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDate = selectedDay; // Mettre à jour la date sélectionnée
                _focusedDate = focusedDay;  // Mettre à jour la date affichée
              });
            },
            rowHeight: 25, // Hauteur de chaque ligne (par défaut : 52.0)
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              outsideDaysVisible: false,
              cellMargin: EdgeInsets.all(4), // Marges autour des cellules
            ),
            headerStyle: const HeaderStyle(
              formatButtonVisible: false, // Supprime le bouton de format
              titleCentered: true, // Centre le titre
              titleTextStyle: TextStyle(fontSize: 16), // Réduit la taille du texte
            ),
          ),
          // Affichage de la date sélectionnée
          // Text(
          //   'Date sélectionnée : ${_selectedDate.toLocal()}'.split(' ')[0],
          //   style: TextStyle(fontSize: 18),
          // ),
          // Bouton pour confirmer
          // ElevatedButton(
          //   onPressed: () {
          //     // Action après confirmation
          //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          //       content: Text(
          //           'Rendez-vous fixé pour le ${_selectedDate.toLocal()}'.split(' ')[0]),
          //     ));
          //   },
          //   child: Text('Confirmer la date'),
          // ),
        ],
      );
  
  }
}
