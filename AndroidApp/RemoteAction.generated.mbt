///|
/// Represents a remote action that can be called from another process.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction>
/// java: android.app.RemoteAction
pub struct RemoteAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteAction with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteAction with fn from_jobject(obj) {
  RemoteAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteAction with fn static_class_name() {
  Some(b"android/app/RemoteAction")
}

///|
pub impl Eq for RemoteAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteAction with Eq::{equal, not_equal}

///|
pub extend RemoteAction with Hash::{hash_combine, hash}

///|
pub extend RemoteAction with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteAction with fn to_repr(self) {
  @debug.Repr::opaque_("RemoteAction", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RemoteAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteAction {
  fn as_remote_action(Self) -> RemoteAction
}

///|
pub impl IsRemoteAction for RemoteAction with fn as_remote_action(self) {
  self
}

///|
pub extend RemoteAction with IsRemoteAction::{as_remote_action}

///|
pub impl @AndroidOs.IsParcelable for RemoteAction with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RemoteAction with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RemoteAction with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteAction with @JavaLang.IsObject::{as_object}

///|
let f_remote_action__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/RemoteAction", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/RemoteAction;>;
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#CREATOR>
pub fn RemoteAction::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_remote_action__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_remote_action__action_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"getActionIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Return the action intent.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#getActionIntent()>
pub fn RemoteAction::action_intent(self : RemoteAction) -> PendingIntent {
  let value = m_remote_action__action_intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PendingIntent::from_jobject(obj)
  }
}

///|
let m_remote_action__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"clone", b"()Landroid/app/RemoteAction;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#clone()>
pub fn RemoteAction::clone(self : RemoteAction) -> RemoteAction? {
  let value = m_remote_action__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RemoteAction::from_jobject(obj))
  }
}

///|
let m_remote_action__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a content description representing the action.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#getContentDescription()>
pub fn RemoteAction::content_description(
  self : RemoteAction,
) -> @JavaLang.CharSequence {
  let value = m_remote_action__content_description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_remote_action__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#describeContents()>
pub fn RemoteAction::describe_contents(self : RemoteAction) -> Int32 {
  let value = m_remote_action__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_remote_action__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"dump", b"(Ljava/lang/String;Ljava/io/PrintWriter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#dump(java.lang.String,%20java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] RemoteAction::dump(
  self : RemoteAction,
  prefix : String,
  pw : T,
) -> Unit {
  let args = m_remote_action__dump.borrow_args(2)
  args.set_string(0, prefix)
  let held1 = pw.as_print_writer().as_jobject()
  args.set_obj(1, held1)
  m_remote_action__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_remote_action__dump.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_remote_action__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoteAction::equals(
  self : RemoteAction,
  o : T,
) -> Bool {
  let value = m_remote_action__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_remote_action__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#hashCode()>
pub fn RemoteAction::hash_code(self : RemoteAction) -> Int32 {
  let value = m_remote_action__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_remote_action__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"getIcon", b"()Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Return an icon representing the action.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#getIcon()>
pub fn RemoteAction::icon(self : RemoteAction) -> @AndroidGraphicsDrawable.Icon {
  let value = m_remote_action__icon.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Icon::from_jobject(obj)
  }
}

///|
let m_remote_action__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"isEnabled", b"()Z", false,
)

///|
/// Return whether this action is enabled.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#isEnabled()>
pub fn RemoteAction::is_enabled(self : RemoteAction) -> Bool {
  let value = m_remote_action__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_remote_action__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"<init>", b"(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#RemoteAction(android.graphics.drawable.Icon,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsIcon,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : IsPendingIntent,
] RemoteAction::new(
  icon : T0,
  title : T1,
  content_description : T2,
  intent : T3,
) -> RemoteAction {
  let args = m_remote_action__new.borrow_args(4)
  let held0 = icon.as_icon().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = content_description.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = intent.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  let made = m_remote_action__new.invoke_new(args)
  m_remote_action__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RemoteAction::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteAction::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_action__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"setEnabled", b"(Z)V", false,
)

///|
/// Sets whether this action is enabled.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#setEnabled(boolean)>
pub fn RemoteAction::set_enabled(self : RemoteAction, enabled : Bool) -> Unit {
  m_remote_action__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_remote_action__set_should_show_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"setShouldShowIcon", b"(Z)V", false,
)

///|
/// Sets whether the icon should be shown.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#setShouldShowIcon(boolean)>
pub fn RemoteAction::set_should_show_icon(
  self : RemoteAction,
  should_show_icon : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_remote_action__set_should_show_icon.invoke_void_bool(
    self.0,
    should_show_icon,
  )
}

///|
pub fn RemoteAction::set_should_show_icon_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_remote_action__should_show_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"shouldShowIcon", b"()Z", false,
)

///|
/// Return whether the icon should be shown.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#shouldShowIcon()>
pub fn RemoteAction::should_show_icon(
  self : RemoteAction,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_remote_action__should_show_icon.invoke_bool_0(self.0)
  value
}

///|
pub fn RemoteAction::should_show_icon_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_remote_action__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"getTitle", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return an title representing the action.
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#getTitle()>
pub fn RemoteAction::title(self : RemoteAction) -> @JavaLang.CharSequence {
  let value = m_remote_action__title.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_remote_action__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteAction", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/RemoteAction#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RemoteAction::write_to_parcel(
  self : RemoteAction,
  out : T,
  flags : Int32,
) -> Unit {
  m_remote_action__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteAction::cast(obj : T) -> RemoteAction? {
  @JniRuntime.cast(obj.as_jobject())
}
