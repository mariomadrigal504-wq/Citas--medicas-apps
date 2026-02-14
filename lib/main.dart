import 'package:flutter/material.dart';

void main() {
  runApp(const CitasMedicasApp());
}

class CitasMedicasApp extends StatelessWidget {
  const CitasMedicasApp({Key? key}) : super(key: key);


  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Citas Médicas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}


// Pantalla principal

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({Key? key}) : super(key: key);


  Widget build(BuildContext context) {
    // Se usa Column para organizar los elementos principales verticalmente
    // porque representa la jerarquía de información de la pantalla
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Citas Médicas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Column(
        children: [
         
          // seccion de: Próxima Cita 
          // Se usa Container con Expanded para darle un espacio fijo
          // y destacar visualmente la próxima cita del usuario
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.blue.shade50,
              padding: const EdgeInsets.all(20),
              // Column para organizar título y tarjeta de cita verticalmente
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Próxima Cita',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 15),
                  // Container para la tarjeta de la próxima cita
                  // con decoración y sombras para lo estetico
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      // Column para organizar la información de la cita
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Row para ícono y especialidad en línea horizontal
                          Row(
                            children: [
                              Icon(Icons.medical_services, 
                                   color: Colors.blue.shade700, size: 28),
                              const SizedBox(width: 10),
                              const Text(
                                'Cardiología',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Dr. Juan Pérez',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          const SizedBox(height: 8),
                          // Row para mostrar fecha y hora en línea horizontal
                          Row(
                            children: [
                              Icon(Icons.calendar_today, 
                                   color: Colors.grey.shade600, size: 18),
                              const SizedBox(width: 8),
                              const Text(
                                '15 de Marzo, 2024',
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.access_time, 
                                   color: Colors.grey.shade600, size: 18),
                              const SizedBox(width: 8),
                              const Text(
                                '10:30 AM',
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

   
          // seccion de: Menú de Opciones
          // Expanded para que ocupe el espacio restante de la pantalla
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(20),
              // GridView para organizar las opciones en una cuadrícula 2x2
              // porque permite acceso rápido y visual a las funciones principales
              child: GridView.count(
                crossAxisCount: 2, // aqui es donde van las dos columnas 
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  // Tarjeta: Historial decitas
                  _OpcionCard(
                    icono: Icons.history,
                    titulo: 'Historial de Citas',
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PantallaHistorial(),
                        ),
                      );
                    },
                  ),
                  // Tarjeta: Agendar nueva cita
                  _OpcionCard(
                    icono: Icons.add_circle,
                    titulo: 'Agendar Nueva Cita',
                    color: Colors.orange,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Función: Agendar Nueva Cita'),
                        ),
                      );
                    },
                  ),
                  // Tarjeta: Notificaciones
                  _OpcionCard(
                    icono: Icons.notifications,
                    titulo: 'Notificaciones',
                    color: Colors.red,
                    badge: '3', // Badge para mostrar las notificaciones pendientes en el sistema
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Función: Notificaciones'),
                        ),
                      );
                    },
                  ),
                  // Tarjeta: Mi Perfil
                  _OpcionCard(
                    icono: Icons.person,
                    titulo: 'Mi Perfil',
                    color: Colors.purple,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Función: Mi Perfil'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// Widgets personalizados: Tarjeta de Opción

class _OpcionCard extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final Color color;
  final String? badge;
  final VoidCallback onTap;

  const _OpcionCard({
    Key? key,
    required this.icono,
    required this.titulo,
    required this.color,
    this.badge,
    required this.onTap,
  }) : super(key: key);

  
    Widget build(BuildContext context) {
    // Stack para superponer el badge sobre la tarjeta
    return Stack(
      children: [
        // InkWell para hacer la tarjeta clickeable con el efecto rippple
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            // Column para organizar ícono y texto verticalmente
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icono, size: 50, color: color),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    titulo,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Badge de notificación si en caso hubieran
        if (badge != null)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                badge!,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Pantalla: Historial de citas

class PantallaHistorial extends StatelessWidget {
  const PantallaHistorial({Key? key}) : super(key: key);


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de Citas'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      // ListView para mostrar una lista scrolleable de citas pasadas
      // porque permite visualizar múltiples items de forma vertical
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CitaHistorialCard(
            especialidad: 'Oftalmología',
            doctor: 'Dra. María López',
            fecha: '10 de Febrero, 2024',
            hora: '9:00 AM',
            estado: 'Completada',
            colorEstado: Colors.green,
          ),
          const SizedBox(height: 12),
          _CitaHistorialCard(
            especialidad: 'Odontología',
            doctor: 'Dr. Carlos Ruiz',
            fecha: '28 de Enero, 2024',
            hora: '2:30 PM',
            estado: 'Completada',
            colorEstado: Colors.green,
          ),
          const SizedBox(height: 12),
          _CitaHistorialCard(
            especialidad: 'Medicina General',
            doctor: 'Dr. Ana Torres',
            fecha: '15 de Enero, 2024',
            hora: '11:00 AM',
            estado: 'Cancelada',
            colorEstado: Colors.red,
          ),
        ],
      ),
    );
  }
}


// Widget: Tarjeta de cita en historial

class _CitaHistorialCard extends StatelessWidget {
  final String especialidad;
  final String doctor;
  final String fecha;
  final String hora;
  final String estado;
  final Color colorEstado;

  const _CitaHistorialCard({
    Key? key,
    required this.especialidad,
    required this.doctor,
    required this.fecha,
    required this.hora,
    required this.estado,
    required this.colorEstado,
  }) : super(key: key);


  Widget build(BuildContext context) {
    // Container para la tarjeta individual de cita
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      // Column para organizar la información verticalmente
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row para título y estado en línea horizontal
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                especialidad,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Container para el  estado
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colorEstado.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  estado,
                  style: TextStyle(
                    color: colorEstado,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            doctor,
            style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
          ),
          const SizedBox(height: 8),
          // Row para fecha y la hora
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text(fecha, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 16),
              Icon(Icons.access_time, size: 16, color: Colors.grey.shade600),
              const SizedBox(width: 6),
              Text(hora, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}