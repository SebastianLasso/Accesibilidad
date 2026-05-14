import 'package:flutter/material.dart';
import '../widgets/accessible_button.dart';
import '../utils/accessibility_utils.dart';

class AccessibleFormScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final double globalFontSize;
  final Function(double) onFontSizeChanged;

  const AccessibleFormScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.globalFontSize,
    required this.onFontSizeChanged,
  });

  @override
  State<AccessibleFormScreen> createState() => _AccessibleFormScreenState();
}

class _AccessibleFormScreenState extends State<AccessibleFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();

    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();

    super.dispose();
  }

  Future<void> _submitForm() async {
    try {
      if (_formKey.currentState!.validate()) {
        setState(() => _isLoading = true);

        await Future.delayed(const Duration(seconds: 2));

        if (mounted) {
          setState(() => _isLoading = false);

          AccessibilityUtils.showAccessibleSnackBar(
            context,
            'Formulario enviado correctamente',
          );
        }
      }
    } catch (e) {
      AccessibilityUtils.showAccessibleSnackBar(
        context,
        'Ocurrió un error al enviar',
      );
    }
  }

  void _increaseFontSize() {
    double newSize = widget.globalFontSize + 2;

    if (newSize > 24) {
      newSize = 24;
    }

    widget.onFontSizeChanged(newSize);
  }

  void _decreaseFontSize() {
    double newSize = widget.globalFontSize - 2;

    if (newSize < 14) {
      newSize = 14;
    }

    widget.onFontSizeChanged(newSize);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario Accesible'),

        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,

            tooltip: 'Cambiar tema',

            icon: Icon(widget.isDarkMode ? Icons.dark_mode : Icons.light_mode),
          ),

          IconButton(
            onPressed: _increaseFontSize,

            icon: const Icon(Icons.zoom_in),

            tooltip: 'Aumentar tamaño de texto',
          ),

          IconButton(
            onPressed: _decreaseFontSize,

            icon: const Icon(Icons.zoom_out),

            tooltip: 'Disminuir tamaño de texto',
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              Text(
                'Complete sus datos',

                style: TextStyle(
                  fontSize: widget.globalFontSize + 8,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              // NOMBRE
              TextFormField(
                controller: _nameController,

                focusNode: _nameFocus,

                textInputAction: TextInputAction.next,

                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_emailFocus);
                },

                decoration: InputDecoration(
                  labelText: 'Nombre Completo',

                  hintText: 'Ingrese su nombre',

                  prefixIcon: const Icon(Icons.person),
                ),

                style: TextStyle(fontSize: widget.globalFontSize),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese su nombre';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // EMAIL
              TextFormField(
                controller: _emailController,

                focusNode: _emailFocus,

                keyboardType: TextInputType.emailAddress,

                textInputAction: TextInputAction.next,

                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_phoneFocus);
                },

                decoration: InputDecoration(
                  labelText: 'Correo Electrónico',

                  hintText: 'ejemplo@correo.com',

                  prefixIcon: const Icon(Icons.email),
                ),

                style: TextStyle(fontSize: widget.globalFontSize),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese su email';
                  }

                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Ingrese un email válido';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // TELEFONO
              TextFormField(
                controller: _phoneController,

                focusNode: _phoneFocus,

                keyboardType: TextInputType.phone,

                textInputAction: TextInputAction.done,

                decoration: InputDecoration(
                  labelText: 'Teléfono',

                  hintText: '+1234567890',

                  prefixIcon: const Icon(Icons.phone),
                ),

                style: TextStyle(fontSize: widget.globalFontSize),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese su teléfono';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 32),

              AccessibleButton(
                onPressed: _isLoading ? null : _submitForm,

                text: _isLoading ? 'Enviando...' : 'Enviar Formulario',

                icon: _isLoading ? Icons.hourglass_top : Icons.send,

                fontSize: widget.globalFontSize,
              ),

              const SizedBox(height: 24),

              Card(
                color: AccessibilityUtils.adaptiveCardColor(context),

                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        'Características Accesibles',

                        style: TextStyle(
                          fontSize: widget.globalFontSize,

                          fontWeight: FontWeight.bold,

                          color: theme.colorScheme.primary,
                        ),
                      ),

                      const SizedBox(height: 10),

                      _buildFeatureItem('✓ Modo oscuro y claro'),

                      _buildFeatureItem('✓ Navegación por teclado'),

                      _buildFeatureItem('✓ Focus visible accesible'),

                      _buildFeatureItem('✓ Tamaño de texto ajustable'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        tooltip: 'Limpiar formulario',

        backgroundColor: theme.colorScheme.primary,

        onPressed: () {
          _nameController.clear();
          _emailController.clear();
          _phoneController.clear();

          AccessibilityUtils.showAccessibleSnackBar(
            context,
            'Formulario limpiado',
          );
        },

        child: const Icon(Icons.cleaning_services),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Text(text, style: TextStyle(fontSize: widget.globalFontSize - 2)),
    );
  }
}
