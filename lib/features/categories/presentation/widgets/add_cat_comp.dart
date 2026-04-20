import 'package:flutter/material.dart';
import 'package:notimoni/core/theme/app_colors.dart';

class AddCatComp extends StatefulWidget {
  const AddCatComp({super.key});

  @override
  State<AddCatComp> createState() => _AddCatCompState();
}

class _AddCatCompState extends State<AddCatComp> {
  final _catController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.all(5),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color:AppColors.action,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
           padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 5, 0, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      SizedBox(
                        width: 60,
                        child: Divider(
                          thickness: 3,
                          color: Colors.lightBlueAccent,
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 30),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                             Text(
                              'Créer une catégorie',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20
                              ),
                             )
                          ]
                        )
                      ),
                      SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        child: TextField(
                          controller: _catController,
                          // obscureText: obscureText,
                          // keyboardType: keyboardType,
                          decoration: InputDecoration(
                            // prefixIcon: Icon(icon, size: 20, color: const Color(0xFF8D9299)),
                            hintText: 'Libelle de la catégorie',
                            hintStyle: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                            contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(1000),
                              borderSide: const BorderSide(color: AppColors.action),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(1000),
                              borderSide: const BorderSide(color: AppColors.action),
                            ),
                            // contentPadding: const EdgeInsets.only(top: 16),
                            filled: true,
                            fillColor: Colors.white30
                          ),
                        )
                      )
                    ]
                  )
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(1000),
                                
                              ),
                            ),
                    child: 
                    // loading
                    //             ? const SizedBox(
                    //                 width: 22,
                    //                 height: 22,
                    //                 child: CircularProgressIndicator(
                    //                   strokeWidth: 2.4,
                    //                   color: Colors.white,
                    //                 ),
                    //               )
                    //             : 
                                const Text(
                                    'Valider',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                      color:AppColors.action
                                    ),
                                  ),
                  ),
                ),
                
              ]
            )
        )
      )
    );
  }
}