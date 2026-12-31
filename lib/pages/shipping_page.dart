import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:foodapp/models/location.dart';
import 'package:foodapp/models/shipping.dart';
import 'package:foodapp/provider/shipping_provider.dart';
import 'package:foodapp/services/location_service.dart';

class ShippingPage extends StatefulWidget {
  const ShippingPage({super.key});

  @override
  State<ShippingPage> createState() => _ShippingPageState();
}

class _ShippingPageState extends State<ShippingPage> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();

  List<Province> provinces = [];
  List<District> districts = [];
  List<Municipality> municipalities = [];

  ShippingAddressType type = ShippingAddressType.home;
  Province? province;
  District? district;
  Municipality? municipality;
  int? ward;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await LocationService.provinces();
    final d = await LocationService.districts();
    final m = await LocationService.municipalities();
    if (!mounted) return;

    final old = context.read<ShippingProvider>().shipping;
    setState(() {
      provinces = p;
      districts = d;
      municipalities = m;

      if (old != null) {
        // fill the form with what was saved before
        type = old.type;
        _phone.text = old.phone;
        province = p.firstWhere((x) => x.id == old.province.id);
        district = d.firstWhere((x) => x.id == old.district.id);
        municipality = m.firstWhere((x) => x.id == old.municipality.id);
        ward = old.ward;
      }
    });
  }

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    context.read<ShippingProvider>().save(
      Shipping(
        type: type,
        phone: _phone.text.trim(),
        province: province!,
        district: district!,
        municipality: municipality!,
        ward: ward!,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shipping details')),
      body: provinces.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: 12,
                  children: [
                    SegmentedButton<ShippingAddressType>(
                      segments: [
                        for (final t in ShippingAddressType.values)
                          ButtonSegment(value: t, label: Text(t.name)),
                      ],
                      selected: {type},
                      onSelectionChanged: (s) => setState(() => type = s.first),
                    ),
                    TextFormField(
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(labelText: 'Phone'),
                      validator: (v) =>
                          RegExp(r'^9\d{9}$').hasMatch(v?.trim() ?? '')
                          ? null
                          : 'Enter a 10 digit mobile number',
                    ),
                    DropdownButtonFormField<Province>(
                      initialValue: province,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Province'),
                      items: [
                        for (final p in provinces)
                          DropdownMenuItem(value: p, child: Text(p.name)),
                      ],
                      onChanged: (v) => setState(() {
                        province = v;
                        district = null;
                        municipality = null;
                        ward = null;
                      }),
                      validator: (v) => v == null ? 'Select a province' : null,
                    ),
                    DropdownButtonFormField<District>(
                      key: ValueKey('district-${province?.id}'),
                      initialValue: district,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'District'),
                      items: [
                        for (final d in districts)
                          if (d.provinceId == province?.id)
                            DropdownMenuItem(value: d, child: Text(d.name)),
                      ],
                      onChanged: (v) => setState(() {
                        district = v;
                        municipality = null;
                        ward = null;
                      }),
                      validator: (v) => v == null ? 'Select a district' : null,
                    ),
                    DropdownButtonFormField<Municipality>(
                      key: ValueKey('municipality-${district?.id}'),
                      initialValue: municipality,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Municipality',
                      ),
                      items: [
                        for (final m in municipalities)
                          if (m.districtId == district?.id)
                            DropdownMenuItem(value: m, child: Text(m.name)),
                      ],
                      onChanged: (v) => setState(() {
                        municipality = v;
                        ward = null;
                      }),
                      validator: (v) =>
                          v == null ? 'Select a municipality' : null,
                    ),
                    DropdownButtonFormField<int>(
                      key: ValueKey('ward-${municipality?.id}'),
                      initialValue: ward,
                      decoration: const InputDecoration(labelText: 'Ward'),
                      items: [
                        for (
                          var i = 1;
                          i <= (municipality?.wardCount ?? 0);
                          i++
                        )
                          DropdownMenuItem(value: i, child: Text('$i')),
                      ],
                      onChanged: (v) => setState(() => ward = v),
                      validator: (v) => v == null ? 'Select a ward' : null,
                    ),
                    FilledButton(onPressed: _save, child: const Text('Save')),
                  ],
                ),
              ),
            ),
    );
  }
}
