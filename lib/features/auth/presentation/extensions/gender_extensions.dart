import 'package:flutter/widgets.dart';
import 'package:conta_carbo/core/extensions/context_extensions.dart';

import '../models/gender.dart';

extension GenderX on Gender {
  String label(BuildContext context) => switch (this) {
    Gender.female => context.loc.gender_female,
    Gender.male => context.loc.gender_male,
    Gender.nonBinary => context.loc.gender_non_binary,
    Gender.preferNotToSay => context.loc.gender_prefer_not_to_say,
  };
}
