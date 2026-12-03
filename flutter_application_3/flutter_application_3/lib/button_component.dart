import 'package:flutter/material.dart';

class  CustomButton extends StatelessWidget
{

   final String  name;
   final Color color;
   final VoidCallback onPressed;
   final IconData? icon;
   final BorderRadius borderRadius ;
   final Color  textcolor;


   const CustomButton({super.key,
    required this.name,
    required this.color,
    required this.onPressed,
    required this.icon,
    required this.borderRadius,
    required this.textcolor});


  @override
   Widget build(BuildContext context)
   {
      ///final size =MediaQuery.of(context).size;
     return ElevatedButton(
      onPressed: onPressed,
      style:ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity,50),
        shape: RoundedRectangleBorder(
           borderRadius: borderRadius
        )
        
      ) ,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if(icon != null)...
            {
              Icon(icon,
              color: Colors.white,
              size: 25,
              ),
              SizedBox(width: 10,)
            },
            Text(name,textAlign:TextAlign.center,    style:TextStyle(  color:textcolor, fontSize: 18),)
          ],
        ),

      );
   }
   
}