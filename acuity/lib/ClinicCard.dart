import "package:flutter/material.dart";

class ClinicCard extends StatefulWidget {
  const ClinicCard({
    super.key,
    required this.clinicName,
    required this.doctorAndAddress,
    required this.phone,
    required this.nextExamDue,
    required this.onBookTap,
    required this.onReorderTap,
    this.expandedContent,
  });

  final String clinicName;
  final String doctorAndAddress;
  final String phone;
  final String nextExamDue;
  final VoidCallback onBookTap;
  final VoidCallback onReorderTap;
  final Widget? expandedContent;

  @override
  State<ClinicCard> createState() => _ClinicCardState();
}

class _ClinicCardState extends State<ClinicCard> {
  bool _isExpanded = false;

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
                      widget.clinicName,
                      style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF141819),
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      widget.doctorAndAddress,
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
                          widget.phone,
                          style: TextStyle(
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
                Text(
                  "Next exam due",
                  style: TextStyle(
                  fontSize: 14.5,
                  color: Color(0xFF6B7275),
                  ),
                ),
                Text(
                  widget.nextExamDue,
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
                    onPressed: widget.onBookTap, // Add functionality later
                    icon: Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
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
                    onPressed: widget.onReorderTap, //Add fucntopnality
                    icon: Icon(Icons.inventory_2_rounded, size: 18),
                    label: Text(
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
            child: _isExpanded && widget.expandedContent != null
              ? Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: widget.expandedContent!,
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