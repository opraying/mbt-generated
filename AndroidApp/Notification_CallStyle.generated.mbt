///|
/// Helper class for generating large-format notifications that include a large image attachment.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle>
/// java: android.app.Notification$CallStyle
pub struct Notification_CallStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_CallStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_CallStyle with fn from_jobject(
  obj,
) {
  Notification_CallStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_CallStyle with fn static_class_name() {
  Some(b"android/app/Notification$CallStyle")
}

///|
pub impl Eq for Notification_CallStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_CallStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_CallStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_CallStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_CallStyle with Eq::{equal, not_equal}

///|
pub extend Notification_CallStyle with Hash::{hash_combine, hash}

///|
pub extend Notification_CallStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_CallStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_CallStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_CallStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_CallStyle {
  fn as_notification_call_style(Self) -> Notification_CallStyle
}

///|
pub impl IsNotification_CallStyle for Notification_CallStyle with fn as_notification_call_style(
  self,
) {
  self
}

///|
pub extend Notification_CallStyle with IsNotification_CallStyle::{
  as_notification_call_style,
}

///|
pub impl IsNotification_Style for Notification_CallStyle with fn as_notification_style(
  self,
) {
  Notification_Style::from_jobject(self.0)
}

///|
pub extend Notification_CallStyle with IsNotification_Style::{
  as_notification_style,
}

///|
pub impl @JavaLang.IsObject for Notification_CallStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_CallStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#CALL_TYPE_INCOMING>
pub const Notification_CallStyle_CALL_TYPE_INCOMING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#CALL_TYPE_ONGOING>
pub const Notification_CallStyle_CALL_TYPE_ONGOING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#CALL_TYPE_SCREENING>
pub const Notification_CallStyle_CALL_TYPE_SCREENING : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#CALL_TYPE_UNKNOWN>
pub const Notification_CallStyle_CALL_TYPE_UNKNOWN : Int32 = 0

///|
let m_notification_call_style__for_incoming_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"forIncomingCall", b"(Landroid/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;",
  true,
)

///|
/// Create a CallStyle for an incoming call.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#forIncomingCall(android.app.Person,%20android.app.PendingIntent,%20android.app.PendingIntent)>
pub fn[T0 : IsPerson, T1 : IsPendingIntent, T2 : IsPendingIntent] Notification_CallStyle::for_incoming_call(
  person : T0,
  decline_intent : T1,
  answer_intent : T2,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_call_style__for_incoming_call.borrow_args(3)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = decline_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = answer_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_notification_call_style__for_incoming_call.invoke_static_obj(
    args,
  )
  m_notification_call_style__for_incoming_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::for_incoming_call_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__for_ongoing_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"forOngoingCall", b"(Landroid/app/Person;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;",
  true,
)

///|
/// Create a CallStyle for an ongoing call.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#forOngoingCall(android.app.Person,%20android.app.PendingIntent)>
pub fn[T0 : IsPerson, T1 : IsPendingIntent] Notification_CallStyle::for_ongoing_call(
  person : T0,
  hang_up_intent : T1,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_call_style__for_ongoing_call.borrow_args(2)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = hang_up_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_call_style__for_ongoing_call.invoke_static_obj(
    args,
  )
  m_notification_call_style__for_ongoing_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::for_ongoing_call_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__for_screening_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"forScreeningCall", b"(Landroid/app/Person;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Landroid/app/Notification$CallStyle;",
  true,
)

///|
/// Create a CallStyle for a call that is being screened.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#forScreeningCall(android.app.Person,%20android.app.PendingIntent,%20android.app.PendingIntent)>
pub fn[T0 : IsPerson, T1 : IsPendingIntent, T2 : IsPendingIntent] Notification_CallStyle::for_screening_call(
  person : T0,
  hang_up_intent : T1,
  answer_intent : T2,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_call_style__for_screening_call.borrow_args(3)
  let held0 = person.as_person().as_jobject()
  args.set_obj(0, held0)
  let held1 = hang_up_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = answer_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_notification_call_style__for_screening_call.invoke_static_obj(
    args,
  )
  m_notification_call_style__for_screening_call.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::for_screening_call_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__set_answer_button_color_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"setAnswerButtonColorHint", b"(I)Landroid/app/Notification$CallStyle;",
  false,
)

///|
/// Optional color to be used as a hint for the Answer action button's color.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#setAnswerButtonColorHint(int)>
pub fn Notification_CallStyle::set_answer_button_color_hint(
  self : Notification_CallStyle,
  color : Int32,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_call_style__set_answer_button_color_hint.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::set_answer_button_color_hint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__set_decline_button_color_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"setDeclineButtonColorHint", b"(I)Landroid/app/Notification$CallStyle;",
  false,
)

///|
/// Optional color to be used as a hint for the Decline or Hang Up action button's color.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#setDeclineButtonColorHint(int)>
pub fn Notification_CallStyle::set_decline_button_color_hint(
  self : Notification_CallStyle,
  color : Int32,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_call_style__set_decline_button_color_hint.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::set_decline_button_color_hint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__set_is_video : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"setIsVideo", b"(Z)Landroid/app/Notification$CallStyle;",
  false,
)

///|
/// Sets whether the call is a video call, which may affect the icons or text used on the required action buttons.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#setIsVideo(boolean)>
pub fn Notification_CallStyle::set_is_video(
  self : Notification_CallStyle,
  is_video : Bool,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_call_style__set_is_video.borrow_args(1)
  args.set_bool(0, is_video)
  let value = m_notification_call_style__set_is_video.invoke_obj(self.0, args)
  m_notification_call_style__set_is_video.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::set_is_video_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__set_verification_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"setVerificationIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$CallStyle;",
  false,
)

///|
/// Optional icon to be displayed with `#setVerificationText(CharSequence) text` as a verification status of the caller.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#setVerificationIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_CallStyle::set_verification_icon(
  self : Notification_CallStyle,
  verification_icon : T?,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match verification_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_call_style__set_verification_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::set_verification_icon_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_call_style__set_verification_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CallStyle", b"setVerificationText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$CallStyle;",
  false,
)

///|
/// Optional text to be displayed with an `#setVerificationIcon(Icon) icon` as a verification status of the caller.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.CallStyle#setVerificationText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_CallStyle::set_verification_text(
  self : Notification_CallStyle,
  verification_text : T,
) -> Notification_CallStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_call_style__set_verification_text.invoke_obj_obj(
    self.0,
    verification_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CallStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CallStyle::from_jobject(obj)
  }
}

///|
pub fn Notification_CallStyle::set_verification_text_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_CallStyle::cast(
  obj : T,
) -> Notification_CallStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Overrides ContentTitle in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetBigContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_CallStyle::internal_set_big_content_title(
  self : Notification_CallStyle,
  title : T,
) -> Unit {
  self.as_notification_style().internal_set_big_content_title(title)
}

///|
/// Set the first line of text after the detail section in the big form of the template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#internalSetSummaryText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_CallStyle::internal_set_summary_text(
  self : Notification_CallStyle,
  cs : T,
) -> Unit {
  self.as_notification_style().internal_set_summary_text(cs)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#setBuilder(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_CallStyle::set_builder(
  self : Notification_CallStyle,
  builder : T,
) -> Unit {
  self.as_notification_style().set_builder(builder)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#checkBuilder()>
pub fn Notification_CallStyle::check_builder(
  self : Notification_CallStyle,
) -> Unit {
  self.as_notification_style().check_builder()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#getStandardView(int)>
pub fn Notification_CallStyle::get_standard_view(
  self : Notification_CallStyle,
  layout_id : Int32,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_style().get_standard_view(layout_id)
}

///|
/// Calls `android.app.Notification.Builder#build()` on the Builder this Style is attached to.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Style#build()>
pub fn Notification_CallStyle::build(
  self : Notification_CallStyle,
) -> Notification? {
  self.as_notification_style().build()
}
