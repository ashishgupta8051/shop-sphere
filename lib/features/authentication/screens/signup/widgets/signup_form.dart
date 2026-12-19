import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fraud_sdk_flutter/fraud_sdk_flutter.dart';
import 'package:fraud_sdk_flutter/model/options.dart';
import 'package:fraud_sdk_flutter/model/update_options.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({
    super.key,
    this.phoneController,
  });

  final TextEditingController? phoneController;

  @override
  Widget build(BuildContext context) {
    return Form(
        child: Column(
          children: [
            /// First Name & Last Name
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    expands: false,
                    decoration: const InputDecoration(
                        labelText: STexts.firstName,
                        prefixIcon: Icon(Iconsax.user)),
                  ),
                ),
                const SizedBox(
                  width: SSizes.spaceBtwInputFields,
                ),
                Expanded(
                  child: TextFormField(
                    expands: false,
                    decoration: const InputDecoration(
                        labelText: STexts.lastName,
                        prefixIcon: Icon(Iconsax.user)),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: SSizes.spaceBtwInputFields,
            ),

            /// Username
            TextFormField(
              decoration: const InputDecoration(
                  labelText: STexts.username,
                  prefixIcon: Icon(Iconsax.user_edit)),
            ),

            /// Email
            const SizedBox(
              height: SSizes.spaceBtwInputFields,
            ),
            TextFormField(
              decoration: const InputDecoration(
                  labelText: STexts.email,
                  prefixIcon: Icon(Iconsax.direct)),
            ),

            /// Phone
            const SizedBox(
              height: SSizes.spaceBtwInputFields,
            ),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              // Use a numeric keyboard
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                // Accept digits only
              ],
              decoration: const InputDecoration(
                  labelText: STexts.phoneNo,
                  prefixIcon: Icon(Iconsax.call)),
            ),

            ///Password
            const SizedBox(
              height: SSizes.spaceBtwInputFields,
            ),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                  labelText: STexts.password,
                  suffixIcon: Icon(Iconsax.eye_slash),
                  prefixIcon: Icon(Iconsax.password_check)),
            ),

          ],
        ));
  }

  Future<void> updateOptions(UpdateOptions options) async {
    await Sign3Intelligence.updateOptions(options);
  }

  UpdateOptions getUpdatedOptions(String phone, int id) {
    print("TAG_PHONE: $phone");
    Map<String, String> additionalAttributes = {
      "TRANSACTION_ID": "76381256165476154713",
      "DEPOSIT": "5000",
      "WITHDRAWAL": "2000",
      "METHOD": "UPI",
      "STATUS": "SUCCESS",
      "CURRENCY": "INR",
      "TIMESTAMP": DateTime.now().millisecondsSinceEpoch.toString(),
    };

    UpdateOptions updateOptions = UpdateOptionsBuilder()
        .setPhoneNumber(phone)
        .setUserId(id.toString())
        .setPhoneInputType(PhoneInputType.GOOGLE_HINT)
        .setOtpInputType(OtpInputType.AUTO_FILLED)
        .setUserEventType(UserEventType.SIGNUP)
        .setMerchantId("1234567890")
        .setAdditionalAttributes(additionalAttributes)
        .build();
    return updateOptions;
  }
}
