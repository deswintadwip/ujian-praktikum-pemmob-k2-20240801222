import 'package:flutter/material.dart';
import '../app_state.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../models/saving_entry.dart';
import '../services/location_service.dart';
import '../widgets.dart';

class AddDepositPage extends StatefulWidget {
  final VoidCallback? onSaved;
  const AddDepositPage({super.key, this.onSaved});

  @override
  State<AddDepositPage> createState() => _AddDepositPageState();
}

class _AddDepositPageState extends State<AddDepositPage> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _amount = TextEditingController();
  // NIM Genap: NIM dicantumkan pada kolom catatan
  final _notes = TextEditingController(text: 'NIM $kNim - ');
  double? _lat, _lng;
  bool _gettingLoc = false, _saving = false;

  Future<void> _getLocation() async {
    setState(() => _gettingLoc = true);
    final (lat, lng) = await LocationService.getLocation();
    if (!mounted) return;
    setState(() {
      _lat = lat;
      _lng = lng;
      _gettingLoc = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.locationTaken)));
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final t = AppLocalizations.of(context)!;
    final appState = AppScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      if (_lat == null) await _getLocation();
      await appState.add(SavingEntry(
        id: 0,
        goalTitle: _title.text.trim(),
        depositAmount: int.parse(_amount.text.trim()),
        latitude: _lat ?? kCampusLat,
        longitude: _lng ?? kCampusLng,
        notes: _notes.text.trim(),
      ));
      messenger.showSnackBar(SnackBar(content: Text(t.saved)));
      _title.clear();
      _amount.clear();
      _notes.text = 'NIM $kNim - ';
      setState(() => _lat = _lng = null);
      widget.onSaved?.call();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: buildAppBar(context, t.addDeposit),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: InputDecoration(
                  labelText: t.goalTitle,
                  hintText: t.enterGoalTitle,
                  border: const OutlineInputBorder()),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? t.required : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amount,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: t.depositAmount,
                  hintText: t.enterAmount,
                  prefixText: 'Rp ',
                  border: const OutlineInputBorder()),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return t.required;
                final n = int.tryParse(v.trim());
                if (n == null || n <= 0) return t.invalidAmount;
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notes,
              maxLines: 2,
              decoration: InputDecoration(
                  labelText: t.notes, border: const OutlineInputBorder()),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? t.required : null,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _gettingLoc ? null : _getLocation,
              icon: _gettingLoc
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.my_location),
              label: Text(t.getLocation),
            ),
            if (_lat != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text('${t.location}: $_lat, $_lng',
                    textAlign: TextAlign.center),
              ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.save),
              label: Text(t.addDeposit),
            ),
          ],
        ),
      ),
    );
  }
}
