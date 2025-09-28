import 'package:bdcoetask1/signup.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {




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
              padding: EdgeInsets.only(left: 35,top: 260),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Login', style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),),
                  SizedBox(
                    height: 7,
                  ),
                  Row(
                    children: [
                      Text('Don\'t have a account?',style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.grey[600]
                        
                      ),),
                      TextButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context)=> const Signup(),),
                        );
                      },
                        child: const Text('Sign up',style: TextStyle(
                            color: Colors.purple,

                            fontWeight: FontWeight.bold
                        ),),
                      )
                      

                    ],
                  ),

                  SizedBox(height: 25,),
                  Container(
                      constraints: const BoxConstraints(maxWidth: 300),
                    padding: EdgeInsets.symmetric(vertical: 3,horizontal: 20),
                    height: 53,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey,width: 1.5),
                    ),
                    child: Row(
                      children: [
                        Text("+1",style: TextStyle(color: Colors.black,fontSize: 20),),
                        SizedBox(width: 7,),
                        SizedBox(
                          height: 30,
                          child: VerticalDivider(
                            thickness: 1,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Expanded(
                          child:  TextField(
                            decoration: InputDecoration(
                                hint:
                                Text("Phone Number",style:TextStyle(
                                    color: Colors.black54,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold ),
                                ),
                                border: InputBorder.none
                            ),
                            keyboardType: TextInputType.text,
                          ),
                        ),

                      ], ),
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
                              prefixIcon: const Icon(Icons.lock_outline,color: Colors.grey,),
                              suffixIcon: TextButton(onPressed: (){

                              }, child: Text('Forgot?',style: TextStyle(
                                color: Colors.purple,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              ),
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
                    height: 50,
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
                            Text('Login ',style: TextStyle(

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
                  ),
                  SizedBox(height: 100,),
                  Container(
                    margin: EdgeInsets.only(left: 65),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [



                        Icon(FontAwesomeIcons.apple,
                          color: Colors.black,
                          size: 30,
                        ),
                        SizedBox(
                          width: 25,
                        ),
                        Icon(Icons.facebook,
                          size: 30,
                          color: Colors.blueAccent,
                        ),
                        SizedBox(
                          width: 25,
                        ),
                        Image.asset("assets/google-logo-9808.png",height: 25,),
                        SizedBox(
                          width: 25,
                        ),
                        Icon(FontAwesomeIcons.twitter,size: 27,color: Colors.blueAccent,)


                      ],
                    ),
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
