import 'package:freezed_annotation/freezed_annotation.dart';

import 'edited_profile_entity.dart';
import 'profile_entity.dart';
part 'profile_state_entity.freezed.dart';

@freezed
abstract class ProfileStateEntity with _$ProfileStateEntity {
  const ProfileStateEntity._();
  const factory ProfileStateEntity({
    required ProfileEntity profile,
    EditedProfileEntity? editedProfile,
  }) = _ProfileStateEntity;

  String? get avatar {
    return editedProfile?.avatar ?? profile.avatar;
  }

  String? get name {
    return editedProfile?.name?.value ?? profile.name;
  }

  String? get username {
    return editedProfile?.username ?? profile.username;
  }

  String? get bio {
    return editedProfile?.bio ?? profile.bio;
  }

  String? get phone {
    return editedProfile?.phone ?? profile.phone;
  }

  String? get address {
    return editedProfile?.address ?? profile.address;
  }

  String? get latitude {
    return editedProfile?.latitude ?? profile.latitude;
  }

  String? get longitude {
    return editedProfile?.longitude ?? profile.longitude;
  }

  String? get facebook {
    return editedProfile?.facebook ?? profile.facebook;
  }

  String? get whatsapp {
    return editedProfile?.whatsapp ?? profile.whatsapp;
  }

  String? get instagram {
    return editedProfile?.instagram ?? profile.instagram;
  }

  String? get tiktok {
    return editedProfile?.tiktok ?? profile.tiktok;
  }

  bool get isChanged {
    final edited = editedProfile;
    if (edited == null) {
      return false;
    }
    bool differs(String? editedValue, String? original) {
      return editedValue != null && editedValue != original;
    }

    return edited.avatar != null ||
        differs(edited.name?.value, profile.name) ||
        differs(edited.username, profile.username) ||
        differs(edited.bio, profile.bio) ||
        differs(edited.phone, profile.phone) ||
        differs(edited.address, profile.address) ||
        differs(edited.latitude, profile.latitude) ||
        differs(edited.longitude, profile.longitude) ||
        differs(edited.facebook, profile.facebook) ||
        differs(edited.whatsapp, profile.whatsapp) ||
        differs(edited.instagram, profile.instagram) ||
        differs(edited.tiktok, profile.tiktok);
  }
}
