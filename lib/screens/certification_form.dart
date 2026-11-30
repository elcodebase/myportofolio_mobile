import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/certification.dart';
import 'package:myportofolio_mobile/screens/certification_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/utils/format_date.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

/// Halaman formulir untuk menambah sertifikasi.
class CertificationFormPage extends StatefulWidget {
  const CertificationFormPage({super.key});

  @override
  State<CertificationFormPage> createState() => _CertificationFormPageState();
}

class _CertificationFormPageState extends State<CertificationFormPage> {
  var _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _issuerController = TextEditingController();
  final _credentialUrlController = TextEditingController();
  final _issuedAtController = TextEditingController();

  DateTime? _issuedAt;
  bool _isVerified = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _issuerController.dispose();
    _credentialUrlController.dispose();
    _issuedAtController.dispose();
    super.dispose();
  }

  /// Membuka pemilih tanggal dan mengembalikan tanggal yang dipilih (atau null).
  Future<DateTime?> _pickDate(DateTime? initial) {
    return showDatePicker(
      context: context,
      initialDate: initial ?? DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
  }

  String? _validateRequiredText(String? value, String label, int maxLength) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return '$label tidak boleh kosong!';
    }
    if (text.length > maxLength) {
      return '$label maksimal $maxLength karakter!';
    }
    return null;
  }

  String? _validateCredentialUrl(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return null; // opsional
    }
    final uri = Uri.tryParse(text);
    final valid =
        uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.contains('.');
    return valid ? null : 'Gunakan URL yang valid, contoh: https://ui.ac.id';
  }

  String? _validateIssuedAt(String? value) {
    if (_issuedAt == null) {
      return 'Tanggal terbit harus dipilih!';
    }
    return null;
  }

  void _resetForm() {
    _titleController.clear();
    _issuerController.clear();
    _credentialUrlController.clear();
    _issuedAtController.clear();
    setState(() {
      _formKey = GlobalKey<FormState>();
      _issuedAt = null;
      _isVerified = false;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (!await ensureLoggedIn(context)) return;
    if (!mounted) return;

    setState(() {
      _isSubmitting = true;
    });

    final auth = context.read<AuthState>();
    final newCertification = Certification(
      title: _titleController.text.trim(),
      issuer: _issuerController.text.trim(),
      credentialUrl: _credentialUrlController.text.trim(),
      issuedAt: _issuedAt!,
      isVerified: _isVerified,
    );

    try {
      final certification = await context.read<ApiClient>().createCertification(
        newCertification,
        token: auth.token!,
      );
      if (!mounted) return;
      _showSuccessDialog(certification);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 401) {
        _showSnackBar('Sesi berakhir, silakan login kembali.');
        await auth.logout();
        if (!mounted) return;
        await ensureLoggedIn(context);
      } else {
        _showSnackBar('Gagal menyimpan sertifikasi (${e.statusCode})');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showSuccessDialog(Certification certification) {
    final url = certification.credentialUrl;
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Sertifikasi berhasil ditambahkan!'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nama: ${certification.title}'),
                Text('Diterbitkan oleh: ${certification.issuer}'),
                Text('Tanggal terbit: ${formatDate(certification.issuedAt)}'),
                Text('URL kredensial: ${url.isEmpty ? '-' : url}'),
                Text(
                  'Terverifikasi: ${certification.isVerified ? 'Ya' : 'Tidak'}',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.pop(dialogContext);
                _resetForm();
              },
            ),
            TextButton(
              child: const Text('Lihat Daftar'),
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const CertificationListScreen(),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  InputDecoration _decoration(String label, {String? hint, Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      hintText: hint ?? label,
      suffixIcon: suffix,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Certification Form',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _titleController,
                  decoration: _decoration('Nama Sertifikasi'),
                  validator: (value) =>
                      _validateRequiredText(value, 'Nama sertifikasi', 255),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _issuerController,
                  decoration: _decoration('Diterbitkan Oleh'),
                  validator: (value) =>
                      _validateRequiredText(value, 'Penerbit', 255),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _issuedAtController,
                  readOnly: true,
                  decoration: _decoration(
                    'Tanggal Terbit',
                    suffix: const Icon(Icons.calendar_today),
                  ),
                  validator: _validateIssuedAt,
                  onTap: () async {
                    final picked = await _pickDate(_issuedAt);
                    if (picked != null) {
                      setState(() {
                        _issuedAt = picked;
                        _issuedAtController.text = formatDate(picked);
                      });
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _credentialUrlController,
                  keyboardType: TextInputType.url,
                  decoration: _decoration(
                    'URL Kredensial',
                    hint: 'URL (opsional)',
                  ),
                  validator: _validateCredentialUrl,
                ),
              ),
              CheckboxListTile(
                title: const Text('Sudah Terverifikasi?'),
                value: _isVerified,
                onChanged: (bool? newValue) {
                  setState(() {
                    _isVerified = newValue!;
                  });
                },
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(primary),
                    ),
                    onPressed: _isSubmitting ? null : _save,
                    child: const Text(
                      'Simpan',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
