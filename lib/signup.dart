import 'package:bdcoetask1/Login.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  Boxes(placeholder){
    return Container(
      constraints: BoxConstraints(maxWidth: 300),
      child: TextFormField(
        decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(color: Colors.grey[600],
                fontSize: 17,
                fontWeight: FontWeight.bold,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            )
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      SingleChildScrollView(
      child:  Stack(
        children: [
          Container(
            child: Image.asset(
              'assets/Background.jpg'
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(35, 50, 20, 20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(onPressed: () {Navigator.pop(context);},
                  icon:
                  Icon(Icons.arrow_back_ios),
                ),
                SizedBox(height: 190,),

                Text('Create Account', style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),),
                SizedBox(
                  height: 7,
                ),
                Row(
                  children: [
                    Text('Already have a account? ',style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.grey[600]
                    ),),
                    SizedBox(
                      width: 3,
                    ),
                    TextButton(onPressed: (){
                      Navigator.pop(context);
                    },

                      child: Text('Sign in',style: TextStyle(
                          color: Colors.purple,

                          fontWeight: FontWeight.bold
                      ),),
                    )

                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Boxes('Name'),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Boxes('Email or Phone')
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  children: [
                    Container(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            hintStyle: TextStyle(color: Colors.grey[600],
                              fontSize: 17,
                              fontWeight: FontWeight.bold,

                            ),


                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: Colors.purple,
                                width: 1.5,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(vertical: 16,horizontal: 20),
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                          ),

                        )
                    )
                  ],

                ),
                SizedBox(
                  height: 40,
                ),
                Align(
                  alignment: Alignment.centerRight,
                    child: Container(


                      height: 50,
                      width: 150,
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(right: 50,),
                      decoration: BoxDecoration(
                        color: Colors.purple,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Sign Up ',style: TextStyle(

                            fontSize: 17,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),),

                          Icon(
                            Icons.login,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    )
                )

              ],
            ),
          ),

          
        ],
      ),
    ),
    );
  }
}
