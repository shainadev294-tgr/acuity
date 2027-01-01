import "package:flutter/material.dart";
import "package:url_launcher/url_launcher.dart";
import "package:shared_preferences/shared_preferences.dart";


class ClinicCard extends StatefulWidget {
  const ClinicCard({super.key});
    
  @override
  State<ClinicCard> createState() => _ClinicCardState();
}

class _ClinicCardState extends State<ClinicCard> {
  bool _isExpanded = false;

  String _clinicName = "Add your clinic";
  String _doctorAndAddress = "Tap 'Edit clinic details' below";
  String _phone = "";
  String _nextExamDue = "Not set";
  String _bookingUrl = "";
  String _reorderUrl = "";

  @override
  void initState() {
    super.initState();
    _loadClinicData();
  }

  Future<void> _loadClinicData() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      final savedName = prefs.getString("clinic_name") ?? "";
      final savedDoc = prefs.getString("clinic_doctor_address") ?? "";
      final savedExam = prefs.getString("clinic_next_exam") ?? "";

      _clinicName = savedName.isEmpty ? "Add your clinic" : savedName;
      _doctorAndAddress = 
        savedDoc.isEmpty ? "Tap 'Edit clinic details' below" : savedDoc;
      _phone = prefs.getString("clinic_phone") ?? "";
      _nextExamDue = savedExam.isEmpty ? "Not set" : savedExam;
      _bookingUrl = prefs.getString("clinic_booking_url") ?? "";
      _reorderUrl = prefs.getString("clinic_reorder_url") ?? "";
    });
  }

  Future<void> _openUrl(String rawUrl, String label) async {
    if (rawUrl.trim().isEmpty) {
      _showEditClinicSheet();
      return;
    }

    final normalized = 
      rawUrl.startsWith("https://") || rawUrl.startsWith("http://")
        ? rawUrl.trim()
        : "https://${rawUrl.trim()}";
    
    final uri = Uri.tryParse(normalized);
    if (uri == null || !await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Could not open $label link.")),);
    }
  }

  Future<void> _showEditClinicSheet() async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF6F5F0),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ), 
      builder: (sheetContext) {
        return _EditClinicSheet(
          initialName: _clinicName == "Add your clinic" ? "" : _clinicName,
          initialDoctorAndAddress: _doctorAndAddress == "Tap 'Edit clinic details' below" ? "" : _doctorAndAddress,
          initialPhone: _phone,
          initialExamDue: _nextExamDue == "Not set" ? "" : _nextExamDue,
          initialBookingUrl: _bookingUrl,
          initialReorderUrl: _reorderUrl,
        );
      },
    );
    if (saved == true) {
      await _loadClinicData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFFFFDF7),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Color(0xFFEBE8E0), width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Color(0xFFEDF2F3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.home_work_rounded,
                  color: Color(0xFF2E6C76),
                  size: 26,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _clinicName,
                      style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF141819),
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      _doctorAndAddress,
                      style: TextStyle(
                        fontSize: 14.5,
                        color: Color(0xFF6B7275),
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 14, color: Color(0xFF6B7275)),
                        SizedBox(width: 6),
                        Text(
                          _phone.isEmpty ? "No phone saved" : _phone,
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: Color(0xFF6B7275),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 18),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Color(0xFFF4F2EC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Color(0xFFEBE8E0), width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Next exam due",
                  style: TextStyle(
                  fontSize: 14.5,
                  color: Color(0xFF6B7275),
                  ),
                ),
                Text(
                  _nextExamDue,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF141819),
                  ),
                )
              ],
            ),
          ),

          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () => _openUrl(_bookingUrl, "booking"),
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: const Text(
                      "Book",
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2E6C76),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 12),
               Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () => _openUrl(_reorderUrl, "reorder"),
                    icon: const Icon(Icons.inventory_2_rounded, size: 18),
                    label: const Text(
                      "Reorder",
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Color(0xFFFFFDF7),
                      foregroundColor: Color(0xFFB55A3A),
                      side: BorderSide(color: Color(0xFFB55A3A), width: 1.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            child: _isExpanded 
              ? Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: _ExpandedClinicContent(
                    onEditTap: _showEditClinicSheet,
                  ),
                )
              : const SizedBox.shrink(),
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEBE8E0)),
          const SizedBox(height: 14),

          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _isExpanded ? "Hide My Clinic Card" : "Open My Clinic Card",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E6C76),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.25 : 0, 
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.chevron_right, color: Color(0xFF2E6C76)),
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

class _ExpandedClinicContent extends StatelessWidget {
  const _ExpandedClinicContent({required this.onEditTap});

  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Latest Prescription",
          style: TextStyle(
            fontSize: 15, 
            fontWeight: FontWeight.w700,
            color: Color(0xFF141819),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "OD (Right): -2.00  |  OS (Left): -1.75", // Placeholder values
          style: TextStyle(
            fontSize: 14.5,
            color: Color(0xFF6B7275),
          ),
        ),
        const SizedBox(height: 10),
        TextButton.icon(
          onPressed: onEditTap,
          icon: const Icon(Icons.edit_outlined, size: 18), 
          label: const Text("Edit clinic details"),
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF2E6C76),
            padding: EdgeInsets.zero,
          ),
        ),  
      ],
    );
  }
}

class _EditClinicSheet extends StatefulWidget {
  const _EditClinicSheet({
    required this.initialName,
    required this.initialDoctorAndAddress,
    required this.initialPhone,
    required this.initialExamDue,
    required this.initialBookingUrl,
    required this.initialReorderUrl,
  });

  final String initialName;
  final String initialDoctorAndAddress;
  final String initialPhone;
  final String initialExamDue;
  final String initialBookingUrl;
  final String initialReorderUrl;

  @override
  State<_EditClinicSheet> createState() => _EditClinicSheetState();
}

class _EditClinicSheetState extends State<_EditClinicSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _docCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _examCtrl;
  late final TextEditingController _bookCtrl;
  late final TextEditingController _reorderCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialName);
    _docCtrl = TextEditingController(text: widget.initialDoctorAndAddress);
    _phoneCtrl = TextEditingController(text: widget.initialPhone);
    _examCtrl = TextEditingController(text: widget.initialExamDue);
    _bookCtrl = TextEditingController(text: widget.initialBookingUrl);
    _reorderCtrl = TextEditingController(text: widget.initialReorderUrl);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _docCtrl.dispose();
    _phoneCtrl.dispose();
    _examCtrl.dispose();
    _bookCtrl.dispose();
    _reorderCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20, 
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            const Text(
              "Edit Clinic Details",
              style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w700),
            ),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: "Clinic name"),
            ),
            TextField(
              controller: _docCtrl,
              decoration: const InputDecoration(labelText: "Doctor & Address"),
            ),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: "Phone number"),
            ),
            TextField(
              controller: _examCtrl,
              decoration: const InputDecoration(labelText: "Next exam due (e.g. 18 Sep 2027)"),
            ),
            TextField(
              controller: _bookCtrl,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(labelText: "Booking page URL"),
            ),
            TextField(
              controller: _reorderCtrl,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(labelText: "Reorder / portal URL"),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E6C76),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setString("clinic_name", _nameCtrl.text.trim());
                await prefs.setString("clinic_doctor_address", _docCtrl.text.trim());
                await prefs.setString("clinic_phone", _phoneCtrl.text.trim());
                await prefs.setString("clinic_next_exam", _examCtrl.text.trim(),);
                await prefs.setString("clinic_booking_url", _bookCtrl.text.trim());
                await prefs.setString("clinic_reorder_url", _reorderCtrl.text.trim(),);
                if (context.mounted) Navigator.pop(context, true);
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}