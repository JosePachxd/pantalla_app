import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

    
  @override
  Widget build(BuildContext context) {

      //Usamos el Scaffold para mostrar toda la APP
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control de citas'),
      ),
      //decidi usar un stack para superponer objetos
      body: Stack(
        children: [
          //organizo en un column los recuadros
          Column(
            children: [
              //en este container muestro cuando es la proxima cita
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(12)
                ),
                child: Column(
                  //esta columna muestra un texto con la proxima cita, simulando una especie de barra de notificacion.
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Proxima Cita',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    
                    SizedBox(
                      height: 8,
                    ),
                    Text(
                      'Dr. Lionel Messi',
                      style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Text('15 / Febrero / 2026 - 2:30 PM')
                  ],
                ),
              ),
              /*Aca uso un expanded para el espacio que queda restando y 
              uso el gridview para organizar de forma ordenada las acciones principales*/
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(80),
                  crossAxisSpacing: 30,
                  mainAxisSpacing: 30,

                  children: [
                    //Utilizo los containers para crear los "Botones" que utiliza el usuario para acceder a las funciones.
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: TextButton(
                          onPressed: (){}, 
                          child: Text('Historial de Citas', 
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: TextButton(
                          onPressed: (){}, 
                          child: Text('Agendar Cita', 
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.deepOrange[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: TextButton(
                          onPressed: (){}, 
                          child: Text('Notificaciones', 
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: TextButton(
                          onPressed: (){}, 
                          child: Text('Perfil', 
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
              ),
            ],
          ),
          //Este positioned lo uso solo para mostrar el icono de notificacion en la parte de arriba 
          Positioned(
            right: 30,
            top: 40,
            child: FloatingActionButton(
              onPressed: (){}, 
              child: const Icon(
                Icons.notifications
              ),
            ),
          ),
        ],
      ),
    );
  }
}