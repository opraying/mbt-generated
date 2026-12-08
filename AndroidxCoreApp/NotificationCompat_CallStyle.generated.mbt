///|
/// Helper class for generating large-format notifications that include a caller and required actions, and indicate an incoming call.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle>
/// java: androidx.core.app.NotificationCompat$CallStyle
pub struct NotificationCompat_CallStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_CallStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CallStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$CallStyle")
}

///|
pub impl Eq for NotificationCompat_CallStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_CallStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_CallStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_CallStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_CallStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_CallStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_CallStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_CallStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_CallStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_CallStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_CallStyle {
  fn as_notification_compat_call_style(Self) -> NotificationCompat_CallStyle
}

///|
pub impl IsNotificationCompat_CallStyle for NotificationCompat_CallStyle with fn as_notification_compat_call_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_CallStyle with IsNotificationCompat_CallStyle::{
  as_notification_compat_call_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_CallStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CallStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_CallStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CallStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CALL_TYPE_INCOMING>
pub const NotificationCompat_CallStyle_CALL_TYPE_INCOMING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CALL_TYPE_ONGOING>
pub const NotificationCompat_CallStyle_CALL_TYPE_ONGOING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CALL_TYPE_SCREENING>
pub const NotificationCompat_CallStyle_CALL_TYPE_SCREENING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CALL_TYPE_UNKNOWN>
pub const NotificationCompat_CallStyle_CALL_TYPE_UNKNOWN : Int32 = 0

///|
let m_notification_compat_call_style__actions_list_with_system_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"getActionsListWithSystemActions",
  b"()Ljava/util/ArrayList;", false,
)

///|
/// Gets the actions list for the call with the answer/decline/hangUp actions inserted in the correct place.
/// signature: ()Ljava/util/ArrayList<Landroidx/core/app/NotificationCompat$Action;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#getActionsListWithSystemActions()>
pub fn NotificationCompat_CallStyle::actions_list_with_system_actions(
  self : NotificationCompat_CallStyle,
) -> @JavaUtil.ArrayList[NotificationCompat_Action] {
  let value = m_notification_compat_call_style__actions_list_with_system_actions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.ArrayList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.ArrayList::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_CallStyle::add_compat_extras(
  self : NotificationCompat_CallStyle,
  extras : T,
) -> Unit {
  m_notification_compat_call_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_call_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_CallStyle::apply(
  self : NotificationCompat_CallStyle,
  builder_accessor : T,
) -> Unit {
  m_notification_compat_call_style__apply.invoke_void_obj(
    self.0,
    builder_accessor
    .as_notification_builder_with_builder_accessor()
    .as_jobject(),
  )
}

///|
let m_notification_compat_call_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#getClassName()>
pub fn NotificationCompat_CallStyle::class_name(
  self : NotificationCompat_CallStyle,
) -> String {
  let value = m_notification_compat_call_style__class_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_call_style__display_custom_view_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"displayCustomViewInline",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#displayCustomViewInline()>
pub fn NotificationCompat_CallStyle::display_custom_view_inline(
  self : NotificationCompat_CallStyle,
) -> Bool {
  let value = m_notification_compat_call_style__display_custom_view_inline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_call_style__for_incoming_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"forIncomingCall", b"(Landroidx/core/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$CallStyle;",
  true,
)

///|
/// Creates a CallStyle for an incoming call.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#forIncomingCall(androidx.core.app.Person,%20android.app.PendingIntent,%20android.app.PendingIntent)>
pub fn[
  T0 : IsPerson,
  T1 : @AndroidApp.IsPendingIntent,
  T2 : @AndroidApp.IsPendingIntent,
] NotificationCompat_CallStyle::for_incoming_call(
  person : T0,
  decline_intent : T1,
  answer_intent : T2,
) -> NotificationCompat_CallStyle {
  let args = m_notification_compat_call_style__for_incoming_call.borrow_args(3)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = decline_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = answer_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_notification_compat_call_style__for_incoming_call.invoke_static_obj(
    args,
  )
  m_notification_compat_call_style__for_incoming_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__for_ongoing_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"forOngoingCall", b"(Landroidx/core/app/Person;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$CallStyle;",
  true,
)

///|
/// Creates a CallStyle for an ongoing call.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#forOngoingCall(androidx.core.app.Person,%20android.app.PendingIntent)>
pub fn[T0 : IsPerson, T1 : @AndroidApp.IsPendingIntent] NotificationCompat_CallStyle::for_ongoing_call(
  person : T0,
  hang_up_intent : T1,
) -> NotificationCompat_CallStyle {
  let args = m_notification_compat_call_style__for_ongoing_call.borrow_args(2)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = hang_up_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_compat_call_style__for_ongoing_call.invoke_static_obj(
    args,
  )
  m_notification_compat_call_style__for_ongoing_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__for_screening_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"forScreeningCall", b"(Landroidx/core/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$CallStyle;",
  true,
)

///|
/// Creates a CallStyle for a call that is being screened.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#forScreeningCall(androidx.core.app.Person,%20android.app.PendingIntent,%20android.app.PendingIntent)>
pub fn[
  T0 : IsPerson,
  T1 : @AndroidApp.IsPendingIntent,
  T2 : @AndroidApp.IsPendingIntent,
] NotificationCompat_CallStyle::for_screening_call(
  person : T0,
  hang_up_intent : T1,
  answer_intent : T2,
) -> NotificationCompat_CallStyle {
  let args = m_notification_compat_call_style__for_screening_call.borrow_args(3)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = hang_up_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = answer_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_notification_compat_call_style__for_screening_call.invoke_static_obj(
    args,
  )
  m_notification_compat_call_style__for_screening_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CallStyle()>
pub fn NotificationCompat_CallStyle::new() -> NotificationCompat_CallStyle {
  let made = m_notification_compat_call_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_call_style__new_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"<init>", b"(Landroidx/core/app/NotificationCompat$Builder;)V",
  false,
)

///|
/// Creates a CallStyle linked to a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#CallStyle(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_CallStyle::new_builder(
  builder : T,
) -> NotificationCompat_CallStyle {
  let made = m_notification_compat_call_style__new_builder.invoke_new_obj(
    builder.as_notification_compat_builder().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_call_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_CallStyle::restore_from_compat_extras(
  self : NotificationCompat_CallStyle,
  extras : T,
) -> Unit {
  m_notification_compat_call_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_call_style__set_answer_button_color_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setAnswerButtonColorHint",
  b"(I)Landroidx/core/app/NotificationCompat$CallStyle;", false,
)

///|
/// Sets an optional color to be used as a hint for the Answer action button's color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setAnswerButtonColorHint(int)>
pub fn NotificationCompat_CallStyle::set_answer_button_color_hint(
  self : NotificationCompat_CallStyle,
  color : Int32,
) -> NotificationCompat_CallStyle {
  let value = m_notification_compat_call_style__set_answer_button_color_hint.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__set_decline_button_color_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setDeclineButtonColorHint",
  b"(I)Landroidx/core/app/NotificationCompat$CallStyle;", false,
)

///|
/// Sets an optional color to be used as a hint for the Decline or Hang Up action button's color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setDeclineButtonColorHint(int)>
pub fn NotificationCompat_CallStyle::set_decline_button_color_hint(
  self : NotificationCompat_CallStyle,
  color : Int32,
) -> NotificationCompat_CallStyle {
  let value = m_notification_compat_call_style__set_decline_button_color_hint.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__set_is_video : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setIsVideo", b"(Z)Landroidx/core/app/NotificationCompat$CallStyle;",
  false,
)

///|
/// Sets whether the call is a video call, which may affect the icons or text used on the required action buttons.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setIsVideo(boolean)>
pub fn NotificationCompat_CallStyle::set_is_video(
  self : NotificationCompat_CallStyle,
  is_video : Bool,
) -> NotificationCompat_CallStyle {
  let args = m_notification_compat_call_style__set_is_video.borrow_args(1)
  args.set_bool(0, is_video)
  let value = m_notification_compat_call_style__set_is_video.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_call_style__set_is_video.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__set_verification_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setVerificationIcon", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$CallStyle;",
  false,
)

///|
/// Sets an optional icon to be displayed with `#setVerificationText(CharSequence)` text} as a verification status of the caller.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setVerificationIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_CallStyle::set_verification_icon(
  self : NotificationCompat_CallStyle,
  verification_icon : T?,
) -> NotificationCompat_CallStyle {
  let held0 = match verification_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_call_style__set_verification_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__set_verification_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setVerificationIcon", b"(Landroid/graphics/drawable/Icon;)Landroidx/core/app/NotificationCompat$CallStyle;",
  false,
)

///|
/// Sets an optional icon to be displayed with `#setVerificationText(CharSequence)` text} as a verification status of the caller.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setVerificationIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] NotificationCompat_CallStyle::set_verification_icon_icon(
  self : NotificationCompat_CallStyle,
  verification_icon : T?,
) -> NotificationCompat_CallStyle {
  let held0 = match verification_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_compat_call_style__set_verification_icon_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_call_style__set_verification_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CallStyle", b"setVerificationText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$CallStyle;",
  false,
)

///|
/// Sets optional text to be displayed with an `#setVerificationIcon(Icon) icon` as a verification status of the caller.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CallStyle#setVerificationText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_CallStyle::set_verification_text(
  self : NotificationCompat_CallStyle,
  verification_text : T,
) -> NotificationCompat_CallStyle {
  let value = m_notification_compat_call_style__set_verification_text.invoke_obj_obj(
    self.0,
    verification_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CallStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_CallStyle::cast(
  obj : T,
) -> NotificationCompat_CallStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_CallStyle::set_builder(
  self : NotificationCompat_CallStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_CallStyle::build(
  self : NotificationCompat_CallStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_CallStyle::make_content_view(
  self : NotificationCompat_CallStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_CallStyle::make_big_content_view(
  self : NotificationCompat_CallStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_CallStyle::make_heads_up_content_view(
  self : NotificationCompat_CallStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_CallStyle::clear_compat_extra_keys(
  self : NotificationCompat_CallStyle,
  extras : T,
) -> Unit {
  self.as_notification_compat_style().clear_compat_extra_keys(extras)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_CallStyle::apply_standard_template(
  self : NotificationCompat_CallStyle,
  show_small_icon : Bool,
  res_id : Int32,
  fit_in1u : Bool,
) -> @AndroidWidget.RemoteViews {
  self
  .as_notification_compat_style()
  .apply_standard_template(show_small_icon, res_id, fit_in1u)
}

///|
/// Create a bitmap using the given icon together with a color filter created from the given color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#createColoredBitmap(int,%20int)>
pub fn NotificationCompat_CallStyle::create_colored_bitmap(
  self : NotificationCompat_CallStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_CallStyle::build_into_remote_views(
  self : NotificationCompat_CallStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
