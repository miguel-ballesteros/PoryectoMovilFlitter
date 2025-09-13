import 'package:flutter/material.dart';
import '../../../widgets/appbar.dart';
import '../../data/notifier.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  String _getLanguageName(String code) {
    switch (code) {
      case 'es':
        return 'Español';
      case 'en':
        return 'Inglés';
      case 'fr':
        return 'Francés';
      default:
        return 'Desconocido';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Configuración del sistema',
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text(
              'Cuenta',
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onBackground.withOpacity(0.6),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingTile(
              context,
              icon: Icons.email,
              title: 'Cambiar Email',
              subtitle: 'Actualiza tu dirección de correo electrónico',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    final _formKey = GlobalKey<FormState>();
                    final TextEditingController _emailController =
                        TextEditingController();

                    return AlertDialog(
                      title: const Text('Editar Email'),
                      content: Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Correo Electrónico',
                            hintText: 'ejemplo@correo.com',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Por favor ingresa un correo';
                            }
                            final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                            if (!emailRegex.hasMatch(value)) {
                              return 'Correo inválido';
                            }
                            return null;
                          },
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancelar'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Correo editado correctamente'),
                                ),
                              );
                            }
                          },
                          child: const Text('Guardar'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 10),
            _buildSettingTile(
              context,
              icon: Icons.lock,
              title: 'Cambiar Contraseña',
              subtitle: 'Establece una nueva contraseña segura',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    final _formKey = GlobalKey<FormState>();
                    final TextEditingController _passwordController =
                        TextEditingController();

                    return AlertDialog(
                      title: const Text('Editar contraseña'),
                      content: Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Contraseña',
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Por favor ingrese su contraseña';
                            }

                            final passwordRegex = RegExp(
                                r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W).{8,16}$');
                            if (!passwordRegex.hasMatch(value)) {
                              return 'La contraseña debe tener entre 8 y 16 caracteres, incluir al menos un dígito, una minúscula, una mayúscula y un carácter especial';
                            }
                            return null;
                          },
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancelar'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.pop(context); // cerrar modal

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Su contraseña fue correctamente editada'),
                                ),
                              );
                            }
                          },
                          child: const Text('Guardar'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            Text(
              'Apariencia',
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onBackground.withOpacity(0.6),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingTile(
              context,
              icon: Icons.palette,
              title: 'Tema de la App',
              subtitle: 'Personaliza colores y aspecto',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return ValueListenableBuilder<bool>(
                      valueListenable: isUsingDarkTheme,
                      builder: (context, isDark, _) {
                        return AlertDialog(
                          title: const Text('Selecciona el tema'),
                          content: Row(
                            children: [
                              const Text('Modo oscuro'),
                              const Spacer(),
                              Switch(
                                value: isDark,
                                onChanged: (value) {
                                  isUsingDarkTheme.value = value;
                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(value
                                          ? 'Tema oscuro activado'
                                          : 'Tema claro activado'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cerrar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 10),
            _buildSettingTile(
              context,
              icon: Icons.language,
              title: 'Idioma',
              subtitle: 'Selecciona el idioma de la aplicación',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    String? _selectedLanguage;

                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          title: const Text('Seleccionar Idioma'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              RadioListTile<String>(
                                title: const Text('Español'),
                                value: 'es',
                                groupValue: _selectedLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLanguage = value;
                                  });
                                },
                              ),
                              RadioListTile<String>(
                                title: const Text('Inglés'),
                                value: 'en',
                                groupValue: _selectedLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLanguage = value;
                                  });
                                },
                              ),
                              RadioListTile<String>(
                                title: const Text('Francés'),
                                value: 'fr',
                                groupValue: _selectedLanguage,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLanguage = value;
                                  });
                                },
                              ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cancelar'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if (_selectedLanguage != null) {
                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Idioma cambiado a ${_getLanguageName(_selectedLanguage!)}'),
                                    ),
                                  );
                                }
                              },
                              child: const Text('Guardar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: colorScheme.surfaceVariant ?? colorScheme.surface.withOpacity(0.1),
      child: ListTile(
        leading: Icon(icon, color: colorScheme.primary),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: colorScheme.onSurface.withOpacity(0.7)),
        ),
        trailing: Icon(Icons.arrow_forward_ios,
            size: 16, color: colorScheme.onSurface.withOpacity(0.7)),
        onTap: onTap,
      ),
    );
  }
}
