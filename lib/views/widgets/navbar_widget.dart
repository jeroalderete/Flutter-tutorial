import 'package:flutter/material.dart';
import 'package:flutter_project/views/data/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      // llamamos a selectedPageNotifier creado en notifiers.dart
      valueListenable: selectedPageNotifier,
      // ejecutamos la funcion context value child en el builder
      // en value del builder utilizamos selectedPage
      builder: (context, selectedPage, child) {
        // devolvemos el navigationbar
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
            NavigationDestination(icon: Icon(Icons.phone), label: 'Contacto'),
          ],
          // utilizamos el selectedPage del argumento de la funcion
          selectedIndex: selectedPage,
          onDestinationSelected: (int value) {
            // cambiamos la pagina dependiendo del valor selectedPageNotifier
            // .value cambia el valor que esta dentro del notifier
            // lo igualamos al value del argumento onDestinationSelected
            selectedPageNotifier.value = value;
          },
        );
      },
    );
  }
}
