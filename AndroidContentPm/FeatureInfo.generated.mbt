///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo>
/// java: android.content.pm.FeatureInfo
pub struct FeatureInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FeatureInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FeatureInfo with fn from_jobject(obj) {
  FeatureInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for FeatureInfo with fn static_class_name() {
  Some(b"android/content/pm/FeatureInfo")
}

///|
pub impl Eq for FeatureInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FeatureInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FeatureInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FeatureInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FeatureInfo with Eq::{equal, not_equal}

///|
pub extend FeatureInfo with Hash::{hash_combine, hash}

///|
pub extend FeatureInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for FeatureInfo with fn to_repr(self) {
  @debug.Repr::opaque_("FeatureInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FeatureInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsFeatureInfo {
  fn as_feature_info(Self) -> FeatureInfo
}

///|
pub impl IsFeatureInfo for FeatureInfo with fn as_feature_info(self) {
  self
}

///|
pub extend FeatureInfo with IsFeatureInfo::{as_feature_info}

///|
pub impl @AndroidOs.IsParcelable for FeatureInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend FeatureInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for FeatureInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FeatureInfo with @JavaLang.IsObject::{as_object}

///|
let f_feature_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/FeatureInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#CREATOR>
pub fn FeatureInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_feature_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#FLAG_REQUIRED>
pub const FeatureInfo_FLAG_REQUIRED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#GL_ES_VERSION_UNDEFINED>
pub const FeatureInfo_GL_ES_VERSION_UNDEFINED : Int32 = 0

///|
let f_feature_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#flags>
pub fn FeatureInfo::get_flags(self : FeatureInfo) -> Int32 {
  f_feature_info__flags.get_i32(self.0)
}

///|
pub fn FeatureInfo::set_flags(self : FeatureInfo, value : Int32) -> Unit {
  f_feature_info__flags.set_i32(self.0, value)
}

///|
let f_feature_info__name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureInfo", b"name", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#name>
pub fn FeatureInfo::get_name(self : FeatureInfo) -> String? {
  match f_feature_info__name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn FeatureInfo::set_name(self : FeatureInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_feature_info__name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_feature_info__req_gl_es_version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureInfo", b"reqGlEsVersion", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#reqGlEsVersion>
pub fn FeatureInfo::get_req_gl_es_version(self : FeatureInfo) -> Int32 {
  f_feature_info__req_gl_es_version.get_i32(self.0)
}

///|
pub fn FeatureInfo::set_req_gl_es_version(
  self : FeatureInfo,
  value : Int32,
) -> Unit {
  f_feature_info__req_gl_es_version.set_i32(self.0, value)
}

///|
let f_feature_info__version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/FeatureInfo", b"version", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#version>
pub fn FeatureInfo::get_version(self : FeatureInfo) -> Int32 {
  f_feature_info__version.get_i32(self.0)
}

///|
pub fn FeatureInfo::set_version(self : FeatureInfo, value : Int32) -> Unit {
  f_feature_info__version.set_i32(self.0, value)
}

///|
let m_feature_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#describeContents()>
pub fn FeatureInfo::describe_contents(self : FeatureInfo) -> Int32 {
  let value = m_feature_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_feature_info__gl_es_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"getGlEsVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#getGlEsVersion()>
pub fn FeatureInfo::gl_es_version(self : FeatureInfo) -> String? {
  let value = m_feature_info__gl_es_version.invoke_string_0(self.0)
  value
}

///|
let m_feature_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#FeatureInfo()>
pub fn FeatureInfo::new() -> FeatureInfo {
  let made = m_feature_info__new.invoke_new_0()
  match made {
    Some(obj) => FeatureInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FeatureInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_feature_info__new_feature_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"<init>", b"(Landroid/content/pm/FeatureInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#FeatureInfo(android.content.pm.FeatureInfo)>
pub fn[T : IsFeatureInfo] FeatureInfo::new_feature_info(
  orig : T,
) -> FeatureInfo {
  let made = m_feature_info__new_feature_info.invoke_new_obj(
    orig.as_feature_info().as_jobject(),
  )
  match made {
    Some(obj) => FeatureInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FeatureInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_feature_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#toString()>
pub fn FeatureInfo::to_string_(self : FeatureInfo) -> String? {
  let value = m_feature_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_feature_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/FeatureInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/FeatureInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] FeatureInfo::write_to_parcel(
  self : FeatureInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_feature_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] FeatureInfo::cast(obj : T) -> FeatureInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
