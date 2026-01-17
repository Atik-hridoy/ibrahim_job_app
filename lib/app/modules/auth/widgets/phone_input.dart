import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:country_code_picker/country_code_picker.dart';
import '../controllers/auth_controller.dart';

class PhoneInput extends GetView<AuthController> {
  const PhoneInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Phone Number',
          style: TextStyle(
            color: Color(0xFF354152),
            fontSize: 16,
            fontFamily: 'Arial',
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 7.99),
        Row(
          children: [
            Container(
              width: 86,
              height: 48,
              decoration: ShapeDecoration(
                color: Color(0xFFF9FAFB),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1.22,
                    color: Color(0xFFE5E7EB),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: CountryCodePicker(
                onChanged: (country) {
                  if (country.dialCode != null) {
                    controller.updateCountryCode(
                      country.dialCode!,
                      country.flagUri ?? '🇺🇸',
                    );
                  }
                },
                initialSelection: 'US',
                favorite: const ['+1', 'US', '+880', 'BD'],
                showCountryOnly: false,
                showOnlyCountryWhenClosed: false,
                alignLeft: false,
                padding: EdgeInsets.zero,
                textStyle: const TextStyle(
                  color: Color(0xFF101727),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w400,
                ),
                dialogTextStyle: const TextStyle(
                  fontSize: 16,
                  fontFamily: 'Arial',
                ),
                searchDecoration: const InputDecoration(
                  hintText: 'Search country',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 11.99),
            Expanded(
              child: Container(
                height: 48,
                decoration: ShapeDecoration(
                  color: Color(0xFFF9FAFB),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1.22,
                      color: Color(0xFFE5E7EB),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child: TextField(
                    controller: controller.phoneController,
                    keyboardType: TextInputType.phone,
                    style: const TextStyle(
                      color: Color(0xFF101727),
                      fontSize: 16,
                      fontFamily: 'Arial',
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: const InputDecoration(
                      hintText: '(555) 000-0000',
                      hintStyle: TextStyle(
                        color: Color(0x7F111726),
                        fontSize: 16,
                        fontFamily: 'Arial',
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      isDense: true,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
