///|
/// Builder class for `NotificationChannelCompat` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder>
/// java: androidx.core.app.NotificationChannelCompat$Builder
pub struct NotificationChannelCompat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat_Builder with fn from_jobject(
  obj,
) {
  NotificationChannelCompat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat_Builder with fn static_class_name() {
  Some(b"androidx/core/app/NotificationChannelCompat$Builder")
}

///|
pub impl Eq for NotificationChannelCompat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannelCompat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannelCompat_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannelCompat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannelCompat_Builder with Eq::{equal, not_equal}

///|
pub extend NotificationChannelCompat_Builder with Hash::{hash_combine, hash}

///|
pub extend NotificationChannelCompat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannelCompat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationChannelCompat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannelCompat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannelCompat_Builder {
  fn as_notification_channel_compat_builder(Self) -> NotificationChannelCompat_Builder
}

///|
pub impl IsNotificationChannelCompat_Builder for NotificationChannelCompat_Builder with fn as_notification_channel_compat_builder(
  self,
) {
  self
}

///|
pub extend NotificationChannelCompat_Builder with IsNotificationChannelCompat_Builder::{
  as_notification_channel_compat_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationChannelCompat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannelCompat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_channel_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"build", b"()Landroidx/core/app/NotificationChannelCompat;",
  false,
)

///|
/// Creates a `NotificationChannelCompat` instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#build()>
pub fn NotificationChannelCompat_Builder::build(
  self : NotificationChannelCompat_Builder,
) -> NotificationChannelCompat {
  let value = m_notification_channel_compat_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Creates a notification channel builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#Builder(java.lang.String,%20int)>
pub fn NotificationChannelCompat_Builder::new(
  id : String,
  importance : Int32,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__new.borrow_args(2)
  args.set_string(0, id)
  args.set_i32(1, importance)
  let made = m_notification_channel_compat_builder__new.invoke_new(args)
  args.drop_locals()
  m_notification_channel_compat_builder__new.release_args()
  match made {
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_channel_compat_builder__set_conversation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setConversationId", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets this channel as being conversation-centric.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setConversationId(java.lang.String,%20java.lang.String)>
pub fn NotificationChannelCompat_Builder::set_conversation_id(
  self : NotificationChannelCompat_Builder,
  parent_channel_id : String,
  conversation_id : String,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_conversation_id.borrow_args(
    2,
  )
  args.set_string(0, parent_channel_id)
  args.set_string(1, conversation_id)
  let value = m_notification_channel_compat_builder__set_conversation_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_channel_compat_builder__set_conversation_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setDescription", b"(Ljava/lang/String;)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets the user visible description of this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setDescription(java.lang.String)>
pub fn NotificationChannelCompat_Builder::set_description(
  self : NotificationChannelCompat_Builder,
  description : String?,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_description.borrow_args(
    1,
  )
  args.set_string_opt(0, description)
  let value = m_notification_channel_compat_builder__set_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_channel_compat_builder__set_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setGroup", b"(Ljava/lang/String;)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets what group this channel belongs to.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setGroup(java.lang.String)>
pub fn NotificationChannelCompat_Builder::set_group(
  self : NotificationChannelCompat_Builder,
  group_id : String?,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_group.borrow_args(1)
  args.set_string_opt(0, group_id)
  let value = m_notification_channel_compat_builder__set_group.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_channel_compat_builder__set_group.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setImportance", b"(I)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets the level of interruption of this notification channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setImportance(int)>
pub fn NotificationChannelCompat_Builder::set_importance(
  self : NotificationChannelCompat_Builder,
  importance : Int32,
) -> NotificationChannelCompat_Builder {
  let value = m_notification_channel_compat_builder__set_importance.invoke_obj_i32(
    self.0,
    importance,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_light_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setLightColor", b"(I)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets the notification light color for notifications posted to this channel, if lights are `#setLightsEnabled(boolean) enabled` on this channel and the device supports that feature.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setLightColor(int)>
pub fn NotificationChannelCompat_Builder::set_light_color(
  self : NotificationChannelCompat_Builder,
  argb : Int32,
) -> NotificationChannelCompat_Builder {
  let value = m_notification_channel_compat_builder__set_light_color.invoke_obj_i32(
    self.0,
    argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_lights_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setLightsEnabled", b"(Z)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets whether notifications posted to this channel should display notification lights, on devices that support that feature.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setLightsEnabled(boolean)>
pub fn NotificationChannelCompat_Builder::set_lights_enabled(
  self : NotificationChannelCompat_Builder,
  lights : Bool,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_lights_enabled.borrow_args(
    1,
  )
  args.set_bool(0, lights)
  let value = m_notification_channel_compat_builder__set_lights_enabled.invoke_obj(
    self.0,
    args,
  )
  m_notification_channel_compat_builder__set_lights_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setName", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets the user visible name of this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationChannelCompat_Builder::set_name(
  self : NotificationChannelCompat_Builder,
  name : T,
) -> NotificationChannelCompat_Builder {
  let value = m_notification_channel_compat_builder__set_name.invoke_obj_obj(
    self.0,
    name.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_show_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setShowBadge", b"(Z)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets whether notifications posted to this channel can appear as application icon badges in a Launcher.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setShowBadge(boolean)>
pub fn NotificationChannelCompat_Builder::set_show_badge(
  self : NotificationChannelCompat_Builder,
  show_badge : Bool,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_show_badge.borrow_args(
    1,
  )
  args.set_bool(0, show_badge)
  let value = m_notification_channel_compat_builder__set_show_badge.invoke_obj(
    self.0,
    args,
  )
  m_notification_channel_compat_builder__set_show_badge.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setSound", b"(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Sets the sound that should be played for notifications posted to this channel and its audio attributes.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setSound(android.net.Uri,%20android.media.AudioAttributes)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidMedia.IsAudioAttributes] NotificationChannelCompat_Builder::set_sound(
  self : NotificationChannelCompat_Builder,
  sound : T0?,
  audio_attributes : T1?,
) -> NotificationChannelCompat_Builder {
  let held0 = match sound {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let held1 = match audio_attributes {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_audio_attributes().as_jobject()
  }
  let value = m_notification_channel_compat_builder__set_sound.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_vibration_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setVibrationEnabled",
  b"(Z)Landroidx/core/app/NotificationChannelCompat$Builder;", false,
)

///|
/// Sets whether notification posted to this channel should vibrate.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setVibrationEnabled(boolean)>
pub fn NotificationChannelCompat_Builder::set_vibration_enabled(
  self : NotificationChannelCompat_Builder,
  vibration : Bool,
) -> NotificationChannelCompat_Builder {
  let args = m_notification_channel_compat_builder__set_vibration_enabled.borrow_args(
    1,
  )
  args.set_bool(0, vibration)
  let value = m_notification_channel_compat_builder__set_vibration_enabled.invoke_obj(
    self.0,
    args,
  )
  m_notification_channel_compat_builder__set_vibration_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat_builder__set_vibration_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat$Builder", b"setVibrationPattern",
  b"([J)Landroidx/core/app/NotificationChannelCompat$Builder;", false,
)

///|
/// Sets the vibration pattern for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat.Builder#setVibrationPattern(long[])>
pub fn NotificationChannelCompat_Builder::set_vibration_pattern(
  self : NotificationChannelCompat_Builder,
  vibration_pattern : @JniRuntime.JLongArray?,
) -> NotificationChannelCompat_Builder {
  let held0 = match vibration_pattern {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_notification_channel_compat_builder__set_vibration_pattern.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationChannelCompat_Builder::cast(
  obj : T,
) -> NotificationChannelCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
