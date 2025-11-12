import "package:admin_dashboard/widget/_orderBox.dart";
import "package:flutter/material.dart";
import "package:supabase_flutter/supabase_flutter.dart";

import 'dart:js_interop';
import 'package:web/web.dart' as web;
import "package:flutter/foundation.dart" show kIsWeb;

class AdminPanel extends StatefulWidget{

  @override
  State<AdminPanel> createState()=> _adminpanel();
}

class _adminpanel extends State<AdminPanel>{
    bool? onOff;
   
    String appPowerOff="";
    Color? textOn;
    String? lastPlayedOrderId;
    int lastMaxOrderId=0;
    static const WidgetStateProperty<Icon> IconButton = WidgetStateProperty<Icon>.fromMap(
        <WidgetStatesConstraint, Icon>{
        WidgetState.selected: Icon(Icons.check),
        WidgetState.any: Icon(Icons.close),
        },
    );

    
    void checkNewOrder(List orders) async {
        if (orders.isEmpty) return;

        // 1️⃣ Get latest order_id in list
        final currentMaxOrderId = orders
            .map((e) => e['order_id'] as int)
            .reduce((a, b) => a > b ? a : b);

        // 2️⃣ Only play sound if a NEW (higher) order_id appears
        if (currentMaxOrderId > lastMaxOrderId) {
            playNotificationSound();
            
            lastMaxOrderId = currentMaxOrderId; // update last seen
        } else if(currentMaxOrderId<lastMaxOrderId){
            return;
           
        }
    }
    Stream<List<Map<String,dynamic>>> orderDB() async*{
        
        final client = Supabase.instance.client;

        // Stream real-time changes from "Order" table
        final orderStream = client
            .from('Order')
            .stream(primaryKey: ['order_id'])
            .execute();
        orderStream.listen((data){
          checkNewOrder(data);
           
        });
       
        await for (final orders in orderStream) {
            
            final getUser = await client.from('User').select();
            final getSideDishesAndOrder = await client
                .from('OrderAndSideDishes')
                .select('order_id,SideDishes(name,count)');

            final List<Map<String, dynamic>> fullOrders = [];
           

            for (var order in orders) {
                final user = getUser.firstWhere(
                    (u) => u['user_id'] == order['user_id'],
                    orElse: () => {},
                );
                final sideAndOrder=getSideDishesAndOrder.where(
                    (b)=>b["order_id"]==order["order_id"]
                    
                ).toList();
                
                fullOrders.add({
                    'order_id': order['order_id'],
                    'user': user,
                    "count":order["count"],
                    "name":order["name"],
                    "sideDishes":List.generate(sideAndOrder.length,(index)=>sideAndOrder[index]["SideDishes"]),
                    "dateAndtime":order["order_date"]

                });
                
               
            }

           
            yield fullOrders;
        }
        
        
    }
  Future<void> playNotificationSound() async {
    if (kIsWeb) {
      // Get correct base URL for GitHub Pages
      //final baseUrl = Uri.base.origin + Uri.base.path;
      final audioUrl = '${Uri.base.path}assets/assets/sounds/notifiSound.mp3';


      // Create HTMLAudioElement and set source
      final audio = web.HTMLAudioElement();
      audio.src = audioUrl;
      audio.play();
    }
  }
    String getFoodImage(String name) {
        switch (name) {
            case "Qızardılmış Toyuq":
                return "assets/food/menu4.jpg";
            case "Lavaş Döner":
                return "assets/food/menu3.jpg";
            case "Limuzin Döner":
                return "assets/food/menu1.jpg";
            case "Yarım Tendir Döner":
                return "assets/food/menu6.png";
            case "Tendir Döner":
                return "assets/food/menu5.jpg";
            case "Qoşa Lavaş Döner":
                return "assets/food/menu7.png";
            case "Normal Döner":
                return "assets/food/menu2.jpg";
            default:
                return "assets/food/default.jpg";
        }
    }
    Future<void> loadSwitchState() async {
        try {
            final response = await Supabase.instance.client
                .from('MobileControll')
                .select('controll')
                .eq('system_id', 1)
                .single();

            bool dbValue = response['controll'] ?? false;

            setState(() {
                onOff = dbValue;
                appPowerOff = onOff! ? "Manqal Döner Bağlıdır": "Manqal Döner Açıqdır";
                textOn = onOff! ? Colors.deepPurple : Colors.black54;
            });
        } catch (e) {
            print("Error loading controll: $e");
            setState(() => onOff = false);
        }
    }
   Future<bool>  mobileControll(bool value) async{
        await Supabase.instance.client
         .from("MobileControll")
         .upsert({
            "system_id":1,
            "controll":value
         })
         .select("controll");

        final getBool=await Supabase.instance.client
          .from("MobileControll")
          .select("controll")
          .eq("system_id", 1)
          .single();
            
        return getBool["controll"];
        
    }

   ScrollController scrollcontroller=ScrollController();
   
   void initState(){
    super.initState();
    loadSwitchState();
   }

   
  @override
  Widget build(BuildContext context){
   if(onOff==null){
     return Center( child: CircularProgressIndicator(),);
   }
    return Scaffold(
      appBar: AppBar(
        title: Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Flex(
              direction: Axis.horizontal,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  width: 55,
                  height: 55,
                  image: AssetImage("assets/logo/logo.png"),
                ),
                Text(
                  "Manqal Döner Admin Paneli",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black45
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.all(10),
              child: Flex(
                direction: Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.end,
                
                spacing: 15,
                children: [
                  Text(
                    appPowerOff,
                    style: TextStyle(
                      color: textOn,
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),
                  ),
                  Switch(
                    value: onOff!, 
                    onChanged: (value) async {
                        // run async function OUTSIDE setState
                        bool result = await mobileControll(value);
                        // then update UI with new state
                        setState(() {
                            onOff = result;
                            if (onOff!) {
                                //final baseUrl = Uri.base.origin + Uri.base.path;
                                final audioUrl = '${Uri.base.path}assets/assets/sounds/delete.mp3';
                                final audio = web.HTMLAudioElement();
                                audio.src=audioUrl;
                                audio.play();
                                appPowerOff = "Manqal Döner Bağlıdır";
                                textOn = Colors.deepPurple;
                            } else {
                                appPowerOff = "Manqal Döner Açıqdır";
                                textOn = Colors.black54;
                            }
                        });
                    },
                  ),
                ],
              ),
            )
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body:StreamBuilder(
        stream: orderDB(),
        builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final orders = snapshot.data!;
          
             WidgetsBinding.instance.addPostFrameCallback((_){
                if(scrollcontroller.hasClients){
                    scrollcontroller.animateTo(
                        0.0,
                        duration: const Duration(milliseconds: 500),
                        curve:Curves.linear
                    );
                }
                
            });

            return ListView.builder(
                itemCount: orders.length,
                controller: scrollcontroller,
               
                itemBuilder: (context, index) {
                  final getOrder=orders[orders.length-1-index];
                  final user=getOrder["user"];
                  final sidedishes= getOrder["sideDishes"] as List;
                  final resultSideDishes=sidedishes.map((item)=>"( ${item["name"]} sayi  ${item["count"]} )").join();
                  
                 
                    return ListTile(
                        title:  Padding(
                            padding: EdgeInsets.all(10),
                            child: OrderBox(
                                name: getOrder["name"],
                                count: getOrder["count"].toString(),
                                username: user["Username"] ,
                                tel: user["Tel"],
                                address: user["Address"],
                                sideDishes:  resultSideDishes,
                                image:getFoodImage(getOrder["name"]),
                                id: getOrder["order_id"].toString(),
                                time: getOrder["dateAndtime"],
                            ),
                                
                            
                        ),
                    );
                 

                },
            );
            
          
        },
      )
    );
  }

}