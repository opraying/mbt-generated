///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command>
/// java: android.media.Session2Command
pub struct Session2Command(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Session2Command with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Session2Command with fn from_jobject(obj) {
  Session2Command(obj)
}

///|
pub impl @JniRuntime.JavaObject for Session2Command with fn static_class_name() {
  Some(b"android/media/Session2Command")
}

///|
pub impl Eq for Session2Command with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Session2Command with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Session2Command with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Session2Command with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Session2Command with Eq::{equal, not_equal}

///|
pub extend Session2Command with Hash::{hash_combine, hash}

///|
pub extend Session2Command with Show::{output, to_string}

///|
pub impl @debug.Debug for Session2Command with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Session2Command",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Session2Command with @debug.Debug::{to_repr}

///|
pub(open) trait IsSession2Command {
  fn as_session2command(Self) -> Session2Command
}

///|
pub impl IsSession2Command for Session2Command with fn as_session2command(self) {
  self
}

///|
pub extend Session2Command with IsSession2Command::{as_session2command}

///|
pub impl @AndroidOs.IsParcelable for Session2Command with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Session2Command with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Session2Command with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Session2Command with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#COMMAND_CODE_CUSTOM>
pub const Session2Command_COMMAND_CODE_CUSTOM : Int32 = 0

///|
let f_session2command__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/Session2Command", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/Session2Command;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#CREATOR>
pub fn Session2Command::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_session2command__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Session2Command::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__command_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"getCommandCode", b"()I", false,
)

///|
/// Gets the command code of a predefined command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#getCommandCode()>
pub fn Session2Command::command_code(
  self : Session2Command,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command__command_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Command::command_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__custom_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"getCustomAction", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the action of a custom command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#getCustomAction()>
pub fn Session2Command::custom_action(
  self : Session2Command,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command__custom_action.invoke_string_0(self.0)
  value
}

///|
pub fn Session2Command::custom_action_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__custom_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"getCustomExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Gets the extra bundle of a custom command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#getCustomExtras()>
pub fn Session2Command::custom_extras(
  self : Session2Command,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command__custom_extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn Session2Command::custom_extras_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#describeContents()>
pub fn Session2Command::describe_contents(
  self : Session2Command,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Command::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Session2Command::equals(
  self : Session2Command,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_session2command__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Session2Command::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#hashCode()>
pub fn Session2Command::hash_code(
  self : Session2Command,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_session2command__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Session2Command::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"<init>", b"(I)V", false,
)

///|
/// Constructor for creating a command predefined in AndroidX media2.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#Session2Command(int)>
pub fn Session2Command::new(
  command_code : Int32,
) -> Session2Command raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_session2command__new.invoke_new_i32(command_code)
  match made {
    Some(obj) => Session2Command::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2Command::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2Command::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__new_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"<init>", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Constructor for creating a custom command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#Session2Command(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Session2Command::new_string_bundle(
  action : String,
  extras : T?,
) -> Session2Command raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_session2command__new_string_bundle.borrow_args(2)
  args.set_string(0, action)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_session2command__new_string_bundle.invoke_new(args)
  args.drop_locals()
  m_session2command__new_string_bundle.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Session2Command::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Session2Command::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Session2Command::new_string_bundle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_session2command__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/Session2Command", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/Session2Command#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Session2Command::write_to_parcel(
  self : Session2Command,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_session2command__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Session2Command::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Session2Command::cast(
  obj : T,
) -> Session2Command? {
  @JniRuntime.cast(obj.as_jobject())
}
