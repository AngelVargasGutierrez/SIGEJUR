import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/stats_card.dart';
import 'expedientes_screen.dart';
import 'trabajadores_screen.dart';
import 'documentos_screen.dart';
import 'resoluciones_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  bool _isGerente = false;

  @override
  void initState() {
    super.initState();
    _checkUserRole();
  }

  Future<void> _checkUserRole() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    bool isGerente = await authProvider.isGerente();
    setState(() {
      _isGerente = isGerente;
    });
  }

  final List<Widget> _screens = [
    const DashboardHome(),
    const ExpedientesScreen(),
    const ResolucionesScreen(),
    const DocumentosScreen(),
    const TrabajadoresScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sistema de Asesoría Jurídica',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // TODO: Implementar notificaciones
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            onSelected: (value) {
              if (value == 'logout') {
                _showLogoutDialog();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    const Icon(Icons.person),
                    const SizedBox(width: 8),
                    Text('Perfil'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    const Icon(Icons.logout),
                    const SizedBox(width: 8),
                    Text('Cerrar Sesión'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF1E3A8A),
        unselectedItemColor: Colors.grey,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Expedientes',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Resoluciones',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.upload_file),
            label: 'Documentos',
          ),
          if (_isGerente)
            const BottomNavigationBarItem(
              icon: Icon(Icons.people),
              label: 'Trabajadores',
            ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Está seguro que desea cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Provider.of<AuthProvider>(context, listen: false).signOut();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E3A8A),
              foregroundColor: Colors.white,
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Saludo
          Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return Text(
                'Bienvenido, ${authProvider.userData?.nombre ?? 'Usuario'}',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E3A8A),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            'Panel de Control - Asesoría Jurídica',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),

          // Estadísticas principales
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.2,
            children: [
              StatsCard(
                title: 'Expedientes Pendientes',
                value: '12',
                icon: Icons.pending,
                color: Colors.orange,
                onTap: () {
                  // Navegar a expedientes pendientes
                },
              ),
              StatsCard(
                title: 'Resoluciones Completadas',
                value: '45',
                icon: Icons.check_circle,
                color: Colors.green,
                onTap: () {
                  // Navegar a resoluciones
                },
              ),
              StatsCard(
                title: 'Documentos Enviados',
                value: '28',
                icon: Icons.send,
                color: Colors.blue,
                onTap: () {
                  // Navegar a documentos
                },
              ),
              StatsCard(
                title: 'En Revisión',
                value: '8',
                icon: Icons.visibility,
                color: Colors.purple,
                onTap: () {
                  // Navegar a expedientes en revisión
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Acciones rápidas
          Text(
            'Acciones Rápidas',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              DashboardCard(
                title: 'Nuevo Expediente',
                subtitle: 'Crear expediente',
                icon: Icons.folder_open,
                color: const Color(0xFF1E3A8A),
                onTap: () {
                  // Navegar a crear expediente
                },
              ),
              DashboardCard(
                title: 'Responder',
                subtitle: 'Resoluciones pendientes',
                icon: Icons.edit,
                color: Colors.green,
                onTap: () {
                  // Navegar a responder resoluciones
                },
              ),
              DashboardCard(
                title: 'Asignar',
                subtitle: 'Asignar expedientes',
                icon: Icons.assignment,
                color: Colors.orange,
                onTap: () {
                  // Navegar a asignar expedientes
                },
              ),
              DashboardCard(
                title: 'Reportes',
                subtitle: 'Ver estadísticas',
                icon: Icons.analytics,
                color: Colors.purple,
                onTap: () {
                  // Navegar a reportes
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Actividad reciente
          Text(
            'Actividad Reciente',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue[100],
                    child: Icon(
                      index % 2 == 0 ? Icons.folder : Icons.description,
                      color: const Color(0xFF1E3A8A),
                    ),
                  ),
                  title: Text(
                    index % 2 == 0 
                        ? 'Expediente ${index + 1} actualizado'
                        : 'Resolución ${index + 1} completada',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    'Hace ${index + 1} hora${index == 0 ? '' : 's'}',
                    style: GoogleFonts.poppins(color: Colors.grey[600]),
                  ),
                  trailing: Icon(
                    index % 2 == 0 ? Icons.update : Icons.check_circle,
                    color: index % 2 == 0 ? Colors.orange : Colors.green,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
