import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeScreen extends StatefulWidget{
  const DateTimeScreen({super.key});

  @override
  State<DateTimeScreen> createState()=> _StateDateTime();
}

class _StateDateTime extends State<DateTimeScreen> {
  @override
  Widget build(BuildContext build) {
    return Scaffold(
      appBar: customAppBar("Dailogs example"),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 10,
          children: [
            Container(
                margin: EdgeInsets.only(left: 25, top: 50),
                alignment: Alignment.bottomLeft,
                child: Text("Date Picker",style: TextStyle(fontSize: 24),)
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.indigo.shade900),
                foregroundColor: WidgetStatePropertyAll(Colors.white)
              ),
              onPressed:() async {
                DateTime? pickerDate=await showDatePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                  initialDate: DateTime.now(),

                    initialEntryMode: DatePickerEntryMode.input, //show input instead of calender
                  helpText: "Select Birthday"//show calender
                );
              } ,
              child: Text("Pick Date as Calender", style: TextStyle(fontSize: 22),),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.indigo.shade900),
                foregroundColor: WidgetStatePropertyAll(Colors.white)
              ),
              onPressed:() async {
                DateTime? pickerDate=await showDatePicker(
                  context: context,
                  firstDate: DateTime(2019),
                  lastDate: DateTime.now(),
                  initialDate: DateTime(2019,1,15),


                  initialEntryMode: DatePickerEntryMode.calendar,
                  helpText: "Select Joining Date",
                  cancelText: "Exit",
                  confirmText: "Confirm",
                  locale: Locale('en', 'US'),

                  //validation
                  errorFormatText: "Enter valid date",
                  errorInvalidText: "Form Started in 2019",
                  fieldLabelText: "Date",
                  fieldHintText: "mm/dd/yyyy",

                  selectableDayPredicate: (DateTime date){
                    return date.weekday!=DateTime.sunday;
                  },

                  builder: (context, child) {
                    return Theme(
                      data: ThemeData(
                        colorScheme: ColorScheme.light(
                          primary: Colors.blue,
                          onPrimary: Colors.white,
                          onSurface: Colors.black,
                        ),
                      ),
                      child: child!,
                    );
                  },
                );
              } ,
              child: Text("Pick Date as Input", style: TextStyle(fontSize: 22),),
            ),
            Container(
              height: 100,
              margin: EdgeInsets.only(left: 25),
              alignment: Alignment.bottomLeft,
              child: Text("Time Picker",style: TextStyle(fontSize: 24),)
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.indigo.shade900),
                foregroundColor: WidgetStatePropertyAll(Colors.white)
              ),
              onPressed: ()async{
                TimeOfDay? time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                  helpText: 'Pick a Time',
                  confirmText: 'CONFIRM',
                  cancelText: 'CANCEL',
                  initialEntryMode: TimePickerEntryMode.inputOnly,
                  hourLabelText: 'Hour',
                  minuteLabelText: 'Minute',
                );

              },
              child: Text("Pick Time as Input", style: TextStyle(fontSize: 22),),
            ),
          ],
        ),
      ),
    );
  }
}