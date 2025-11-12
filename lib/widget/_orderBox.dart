import "package:flutter/material.dart";


class OrderBox extends StatelessWidget{
  String name="";
  String orderCount="";
  String username="";
  String tel="";
  String address="";
  String sideDishes="";
  String count="";
  String image="";
  String id="";
  String time="";
  OrderBox({
    this.name="",
    this.orderCount="",
    this.username="",
    this.tel="",
    this.address="",
    this.sideDishes="",
    this.count="",
    this.image="",
    this.id="",
    this.time=""
  });


  Widget build(BuildContext context){
    final size= MediaQuery.of(context).size;
    return  Card(
        elevation: 2,
        color: Colors.amber.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(25)
        ),
        child: Container(
          height: 300,
          width:size.width-100 ,
          child: Row(       
            children: [
              ClipRRect(
                borderRadius:BorderRadiusGeometry.horizontal(left: Radius.circular(25)),
                child: Image(
                  width: 350,
                  height: 350,
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
              
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  margin: EdgeInsets.only(left: 40,top: 20), 
                 
                  child:  Flex(
                    direction: Axis.vertical,
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      RichText(
  
                        text: TextSpan(
                          
                          text:"Sifariş adı: " ,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: " $name  ",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                                
                              )
                            ),
                            TextSpan(
                              text: "   Sayı: $count "
                            ),
                            TextSpan(
                              text: "  $orderCount",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                              )
                            )
                          ]
                        ),
                      ),
                      RichText(
                        
                        text: TextSpan(
                          text: "Adı: ",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: " $username",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                              )
                            )
                          ]
                        ),
                        
                      ),
                       RichText(
                        
                        text: TextSpan(
                          text: "Telfon: ",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            WidgetSpan(
                              child: Icon(Icons.call,color: Colors.lightBlue,size: 25,)
                            ),
                            TextSpan(
                              text: " $tel",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                              )
                            ),
                           
                          ]
                        ),
                        
                      ),
                       RichText(
                        
                        text: TextSpan(
                          text: "Ünvan: ",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            WidgetSpan(
                              child: Icon(Icons.location_on,color: Colors.lightBlue,size: 25,)
                            ),
                            TextSpan(
                              text: " $address",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                              )
                            )
                          ]
                        ),
                        
                      ),
                      RichText(
                        
                        text: TextSpan(
                          text: "Əlavələr: ",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: " $sideDishes",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              )
                            )
                          ]
                        ),
                        
                      ),
                      RichText(
                        
                        text: TextSpan(
                          text: "Tarix: ",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: " $time",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              )
                            )
                          ]
                        ),
                        
                      ),
                      
                    ],
                  ),
                )
              ),
              //clear button
              Column(
                
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    margin: EdgeInsets.all(10),
                    child:  FloatingActionButton(
                      backgroundColor: Colors.amber.shade100,
                      hoverElevation: 0,
                      focusElevation: 0,
                      elevation: 0,
                      isExtended: true,
                        child:Icon(
                          Icons.remove_circle,
                          color: Colors.red,
                        ),
                        onPressed: (){},
                      )
                      
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 100),
                    child: Card(  
                      elevation: 1,
                      color: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5)
                      ),
                      child:InkWell(
                        onTap: (){},

                        borderRadius: BorderRadius.circular(5),
                        child: Container(
                          width: 135,
                          height: 40,
                          
                          alignment: Alignment.center,
                          child: Text( "Yeni Sifariş",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.black54
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ) ,
                      )
 
                    ),
                  ),
                  
                
                 Container(
                    height: 40,
                    margin: EdgeInsets.all(10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "No: $id",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.red.shade400,
                      ),
                    ),
                  )

                ],
              )
            ],

          ),
        ),
      
    );
  }
}