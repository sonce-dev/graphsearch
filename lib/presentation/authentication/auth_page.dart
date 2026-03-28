import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:graph_search/presentation/index/index_page.dart';
import 'package:lucide_icons/lucide_icons.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  Map userData = {};
  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Regjistrohuni ketu'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 30.0),
              child: Center(
                child: Container(
                  width: 120,
                  height: 120,
                  // decoration: BoxDecoration(
                  //     color: Colors.deepPurple,
                  //     borderRadius: BorderRadius.circular(40),
                  //     border: Border.all(color: Colors.blueGrey)),
                  child: const Icon(
                    LucideIcons.trees,
                    size: 100,
                    color: Colors.purple,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Form(
                    key: _formkey,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                      Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: TextFormField(
                              validator: MultiValidator([
                                RequiredValidator(errorText: 'Enter email address'),
                                EmailValidator(errorText: 'Please correct email field'),
                              ]).call,
                              decoration: const InputDecoration(
                                  hintText: 'Email',
                                  labelText: 'Email',
                                  prefixIcon: Icon(
                                    Icons.email,
                                    //color: Colors.green,
                                  ),
                                  errorStyle: TextStyle(fontSize: 18.0),
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.red),
                                      borderRadius: BorderRadius.all(Radius.circular(9.0)))))),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: TextFormField(
                          obscureText: true,
                          validator: MultiValidator([
                            RequiredValidator(errorText: 'Please enter Password'),
                            MinLengthValidator(8, errorText: 'Password must be atlist 8 digit'),
                            PatternValidator(r'(?=.*?[#!@$%^&*-])',
                                errorText: 'Password must be at least one special character')
                          ]).call,
                          decoration: const InputDecoration(
                            hintText: 'Password',
                            labelText: 'Password',
                            prefixIcon: Icon(
                              Icons.key,
                              color: Colors.green,
                            ),
                            errorStyle: TextStyle(fontSize: 18.0),
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.red),
                                borderRadius: BorderRadius.all(Radius.circular(9.0))),
                          ),
                        ),
                      ),
                      // Container(
                      //   margin: const EdgeInsets.fromLTRB(180, 0, 0, 0),
                      //   child: const Text('Forget Password!'),
                      // ),
                      Padding(
                        padding: const EdgeInsets.all(28.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 50,
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: const MaterialStatePropertyAll(Colors.purple),
                              shape: MaterialStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                            onPressed: () {
                              if (_formkey.currentState!.validate()) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const IndexPage()),
                                );
                              }
                            },
                            child: const Text(
                              'Login',
                              style: TextStyle(color: Colors.white, fontSize: 22),
                            ),
                          ),
                        ),
                      ),
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(0, 30, 0, 0),
                          child: Center(
                            child: Text(
                              'Ose Regjistrohuni ketu',
                              style: TextStyle(fontSize: 18, color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(0, 20, 0, 0),
                            child: Row(
                              children: [
                                SizedBox(height: 40, width: 40, child: Icon(LucideIcons.instagram)),
                                SizedBox(height: 70, width: 70, child: Icon(Icons.social_distance)),
                                SizedBox(height: 40, width: 40, child: Icon(LucideIcons.twitter)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.only(top: 50),
                          child: const Text(
                            'SIGN UP!',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.lightBlue,
                            ),
                          ),
                        ),
                      )
                    ]),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
