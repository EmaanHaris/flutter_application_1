import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/custom_form_field.dart';

void main() {
  runApp( MyApp());
}
 
class MyApp extends StatelessWidget {
const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FormScreen(),
    );
  }
}

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey=GlobalKey<FormState>();
  String? email,password,phone;
  bool isConnected=false; //for switch
  String? groupValue='one'; //for radio button
  String selectedValue='one';
  // TextEditingController? emailController;
  // TextEditingController? phoneController;
  // TextEditingController? passwordController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(title: Text('Form'),centerTitle: true,),
          body: buildUI()
    );
  }

  Widget buildUI(){
  return SafeArea(
      child: Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomFormField(hintText: 'Email',validator: (value){
              if (value == null || value.isEmpty) {
                return 'Email is required';
              }
              if (!value.contains('@') || !value.contains('.com')) {
                return 'Enter a valid email';
              }
              return null;
            },
            onSaved: (value){
              email=value;
            },),
            CustomFormField(hintText: 'Phone',validator: (value){
               if (value == null || value.isEmpty) {
                return 'Phone number is required';
              }
              if (!RegExp(r'^\d{11}$').hasMatch(value)) {
                return 'Enter an 11-digit phone number';
              }
              return null;
            },
            onSaved: (value){
              phone=value;
            }),
            CustomFormField(obscureText: true,hintText: 'Password',validator: (value){
              if (value == null || value.isEmpty) {
                return 'Password is required';
              }
              if (value.length < 8) {
                return 'Password must contain at least 8 characters';
              }
              return null;
            } ,
            onSaved: (value){
              password=value;
            }),
            /*Switch(value: isConnected, 
                   activeThumbColor: Colors.lime,
                   activeTrackColor: Colors.deepOrange,
                   thumbIcon: WidgetStatePropertyAll(Icon(Icons.check)),
                   onChanged: (value){
                    setState(() {   //rebuild widget to display updated state
                      isConnected=value;
                    });
                    
                   }),*/
           /*RadioMenuButton(value: 'one',
                            onChanged: (value){ 
                              setState(() {
                                 groupValue=value;
                              });
                            },
                            groupValue:groupValue ,
                            child: Text("One"),),
            RadioMenuButton(value: 'two',
                            onChanged: (value){ 
                              setState(() {
                                 groupValue=value;
                              });
                            },
                            groupValue:groupValue ,
                            child: Text("Two"),),
            RadioMenuButton(value: 'three',
                            onChanged: (value){ 
                              setState(() {
                                 groupValue=value;
                              });
                            },
                            groupValue:groupValue ,
                            child: Text("Three"),),*/                
           /* DropdownButton<String>(value: dropDownValue,
                                   icon: Icon(Icons.arrow_downward),
                                   style: TextStyle(color: Colors.black),
                                   underline: Container(
                                    height: 2, color: Colors.black,
                                   ),
                                   onChanged: (String? value) {
                                     setState(() {
                                       dropDownValue=value!;
                                     });
                                   },
                                   items: [
                                    DropdownMenuItem<String>(child:Text('One'),value: 'one', ),
                                    DropdownMenuItem<String>(child:Text('Two'),value: 'two', ),
                                    DropdownMenuItem<String>(child:Text('Three'),value: 'three', ),
                                    DropdownMenuItem<String>(child:Text('Four'),value: 'four', )
                                   ],
                                   ),*/

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              onPressed: (){
                if(_formKey.currentState!.validate()){
                   _formKey.currentState!.save();
                   _formKey.currentState!.reset();
                  print("user registered");
                  print("${email}...${phone}...${password}");
                }
                // String uemail=emailController.text.toString();
                // String uphone=phoneController!.text.toString();
                // String upassword=passwordController!.text.toString();
                // print("${uemail}...${uphone}...${upassword}");
              }, 
              child: const Text("Register",style: TextStyle(color: Colors.white),) )
          ],
        )
      ),
     )
    );
  }
}

