///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo>
/// java: android.content.pm.ModuleInfo
pub struct ModuleInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModuleInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModuleInfo with fn from_jobject(obj) {
  ModuleInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModuleInfo with fn static_class_name() {
  Some(b"android/content/pm/ModuleInfo")
}

///|
pub impl Eq for ModuleInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModuleInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModuleInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModuleInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModuleInfo with Eq::{equal, not_equal}

///|
pub extend ModuleInfo with Hash::{hash_combine, hash}

///|
pub extend ModuleInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ModuleInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ModuleInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ModuleInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsModuleInfo {
  fn as_module_info(Self) -> ModuleInfo
}

///|
pub impl IsModuleInfo for ModuleInfo with fn as_module_info(self) {
  self
}

///|
pub extend ModuleInfo with IsModuleInfo::{as_module_info}

///|
pub impl @AndroidOs.IsParcelable for ModuleInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ModuleInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ModuleInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModuleInfo with @JavaLang.IsObject::{as_object}

///|
let f_module_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ModuleInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/ModuleInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#CREATOR>
pub fn ModuleInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match f_module_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ModuleInfo::creator_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#describeContents()>
pub fn ModuleInfo::describe_contents(
  self : ModuleInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn ModuleInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ModuleInfo::equals(
  self : ModuleInfo,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_module_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn ModuleInfo::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#hashCode()>
pub fn ModuleInfo::hash_code(
  self : ModuleInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ModuleInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__is_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"isHidden", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#isHidden()>
pub fn ModuleInfo::is_hidden(
  self : ModuleInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__is_hidden.invoke_bool_0(self.0)
  value
}

///|
pub fn ModuleInfo::is_hidden_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"getName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#getName()>
pub fn ModuleInfo::name(
  self : ModuleInfo,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn ModuleInfo::name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"getPackageName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#getPackageName()>
pub fn ModuleInfo::package_name(
  self : ModuleInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__package_name.invoke_string_0(self.0)
  value
}

///|
pub fn ModuleInfo::package_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#toString()>
pub fn ModuleInfo::to_string_(
  self : ModuleInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_module_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn ModuleInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_module_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ModuleInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ModuleInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ModuleInfo::write_to_parcel(
  self : ModuleInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_module_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn ModuleInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] ModuleInfo::cast(obj : T) -> ModuleInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
