import 'package:flutter/material.dart';

void main() {
  runApp(const ThemeDemoApp());
}

class ThemeDemoApp extends StatefulWidget {
  const ThemeDemoApp({super.key});

  @override
  State<ThemeDemoApp> createState() => _ThemeDemoAppState();
}

class _ThemeDemoAppState extends State<ThemeDemoApp> {
  // Variable to manage the current theme mode
  // Initial value is light mode
  ThemeMode _themeMode = ThemeMode.light;

  // Method to toggle the theme
  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo App',
      
      // Custom Light Theme
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          primary: Colors.blueGrey,
          secondary: Colors.blueGrey.shade200,
          background: Colors.grey.shade200,
        ),
        scaffoldBackgroundColor: Colors.grey.shade200,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
          displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      
      // Custom Dark Theme
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: Colors.blueGrey.shade800,
          secondary: Colors.blueGrey.shade600,
          background: Colors.grey.shade900,
        ),
        scaffoldBackgroundColor: Colors.grey.shade900,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey.shade800,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.white70),
          displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      
      // Connect state to app
      themeMode: _themeMode,
      
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
          centerTitle: true,
          elevation: 4,
          shadowColor: Colors.black26,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title Text
                Text(
                  'Mobile App Development',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Theme Switching Demo',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 40),
                
                // Task 1 & 3: AnimatedContainer with 500ms duration
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500), // Task 3
                  width: 300,
                  height: 200,
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    // Task 1: Color changes based on theme
                    color: _themeMode == ThemeMode.dark 
                        ? Colors.white // Dark mode: white container
                        : Colors.grey.shade400, // Light mode: grey container
                    borderRadius: BorderRadius.circular(100), // Circular shape
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Mobile App Development\nTesting',
                    style: TextStyle(
                      fontSize: 18,
                      color: _themeMode == ThemeMode.dark 
                          ? Colors.black87 // Dark mode: black text on white
                          : Colors.black87, // Light mode: black text on grey
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // Theme Control Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Task 4: Dynamic Icons based on theme
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _themeMode == ThemeMode.dark
                                  ? Icons.nightlight_round // Moon for dark
                                  : Icons.wb_sunny, // Sun for light
                              size: 30,
                              color: _themeMode == ThemeMode.dark
                                  ? Colors.amber.shade300
                                  : Colors.amber.shade700,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _themeMode == ThemeMode.dark
                                  ? 'Dark Mode Active'
                                  : 'Light Mode Active',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Task 2: Switch Widget for theme toggling
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Light',
                              style: TextStyle(fontSize: 16),
                            ),
                            const SizedBox(width: 10),
                            
                            // Switch widget with state management
                            Switch(
                              value: _themeMode == ThemeMode.dark,
                              onChanged: _toggleTheme,
                              activeColor: Colors.blueGrey,
                              activeTrackColor: Colors.blueGrey.shade300,
                              inactiveTrackColor: Colors.grey.shade400,
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Dark',
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 10),
                        
                        // Alternative: Buttons (as in original template)
                        Text(
                          'Or use buttons:',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () => _toggleTheme(false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blueGrey,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Light Theme'),
                            ),
                            const SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: () => _toggleTheme(true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade800,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Dark Theme'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Additional information
                Text(
                  'Current Theme: ${_themeMode == ThemeMode.dark ? 'Dark' : 'Light'}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Animation: 500ms smooth transition',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Footer with additional info
        bottomNavigationBar: BottomAppBar(
          height: 50,
          color: Theme.of(context).appBarTheme.backgroundColor,
          child: Center(
            child: Text(
              'In-Class Activity 02: Theme Demo',
              style: TextStyle(
                color: Theme.of(context).appBarTheme.foregroundColor,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

