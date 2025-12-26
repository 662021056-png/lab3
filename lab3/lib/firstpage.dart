import 'package:flutter/material.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  final _formkey = GlobalKey<FormState>();
  final _nameController =TextEditingController();
  final _lastnameController =TextEditingController();
  final _PhoneControler =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("จังไรแมน-056"),),
      body: Form(
        key: _formkey,
        child:Column
        (children: [
          Text("ชื่อ"),

          TextFormField(
            controller: _nameController,
            validator: (value) {
              if(value!.trim().isEmpty){
              return "กรุณากรอกชื่อ";
              }
              
            },
            decoration: InputDecoration(border:OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide(color: Colors.red),
            ),
            labelText: "ชื่อ" 
            ),
           
          ),
          TextFormField(
            controller: _lastnameController,
          validator: (value) {
              if(value!.trim().isEmpty){
             return "กรุณากรอกนามสกุล";
              }
              
            },
            decoration: InputDecoration(border:OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide(color: const Color.fromARGB(255, 244, 177, 54)),
            ),
            labelText: "นามสกุล" 
            ),
           
          ),
          TextFormField(
            controller: _PhoneControler,
          validator: (value) {
              if(value!.trim().isEmpty){
                return "กรุณากรอกเบอร์โทรศัพท์";
              }
              
            },
            decoration: InputDecoration(border:OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide(color: const Color.fromARGB(255, 206, 54, 244)),
            ),
            labelText: "เบอร์โทรศัพท์" 
            ),
          keyboardType: TextInputType.phone,
        
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            if(_formkey.currentState!.validate()){
              print("ชื่อ  : ${_nameController.text}");
              print("นามสกุล  : ${_lastnameController.text}");
              print("เบอร์โทร  : ${_PhoneControler.text}");
            }
          }, child: Text("submit"))
          ],
          ) 
        
      ),
    );
  }
}