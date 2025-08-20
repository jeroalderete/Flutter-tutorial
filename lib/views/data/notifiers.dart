// we need to create ValueNotifier - hold the data
// we need to create ValueListenableBuilder - listen to the data if changes it change, dont need the setstate

import 'package:flutter/material.dart';

// el value de valuenotifier esta ligado al cambio en onDestinationSelected en navbar widget
ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier<bool> isDarkModeNotifier = ValueNotifier(true);
