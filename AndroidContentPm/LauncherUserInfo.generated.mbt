///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo>
/// java: android.content.pm.LauncherUserInfo
pub struct LauncherUserInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherUserInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherUserInfo with fn from_jobject(obj) {
  LauncherUserInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherUserInfo with fn static_class_name() {
  Some(b"android/content/pm/LauncherUserInfo")
}

///|
pub impl Eq for LauncherUserInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherUserInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherUserInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherUserInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherUserInfo with Eq::{equal, not_equal}

///|
pub extend LauncherUserInfo with Hash::{hash_combine, hash}

///|
pub extend LauncherUserInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherUserInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherUserInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherUserInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherUserInfo {
  fn as_launcher_user_info(Self) -> LauncherUserInfo
}

///|
pub impl IsLauncherUserInfo for LauncherUserInfo with fn as_launcher_user_info(
  self,
) {
  self
}

///|
pub extend LauncherUserInfo with IsLauncherUserInfo::{as_launcher_user_info}

///|
pub impl @AndroidOs.IsParcelable for LauncherUserInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LauncherUserInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LauncherUserInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherUserInfo with @JavaLang.IsObject::{as_object}

///|
let f_launcher_user_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/LauncherUserInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/LauncherUserInfo;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo#CREATOR>
pub fn LauncherUserInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_launcher_user_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn LauncherUserInfo::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_user_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherUserInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo#describeContents()>
pub fn LauncherUserInfo::describe_contents(
  self : LauncherUserInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_launcher_user_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn LauncherUserInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_user_info__user_serial_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherUserInfo", b"getUserSerialNumber", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo#getUserSerialNumber()>
pub fn LauncherUserInfo::user_serial_number(
  self : LauncherUserInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_launcher_user_info__user_serial_number.invoke_i32_0(self.0)
  value
}

///|
pub fn LauncherUserInfo::user_serial_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_user_info__user_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherUserInfo", b"getUserType", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo#getUserType()>
pub fn LauncherUserInfo::user_type(
  self : LauncherUserInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_launcher_user_info__user_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn LauncherUserInfo::user_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_launcher_user_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/LauncherUserInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/LauncherUserInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LauncherUserInfo::write_to_parcel(
  self : LauncherUserInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_launcher_user_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LauncherUserInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherUserInfo::cast(
  obj : T,
) -> LauncherUserInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
