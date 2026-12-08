///|
/// Basic information about a Opaque Binary Blob (OBB) that reflects the info from the footer on the OBB file.
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo>
/// java: android.content.res.ObbInfo
pub struct ObbInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObbInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObbInfo with fn from_jobject(obj) {
  ObbInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObbInfo with fn static_class_name() {
  Some(b"android/content/res/ObbInfo")
}

///|
pub impl Eq for ObbInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObbInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObbInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObbInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObbInfo with Eq::{equal, not_equal}

///|
pub extend ObbInfo with Hash::{hash_combine, hash}

///|
pub extend ObbInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ObbInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ObbInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ObbInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsObbInfo {
  fn as_obb_info(Self) -> ObbInfo
}

///|
pub impl IsObbInfo for ObbInfo with fn as_obb_info(self) {
  self
}

///|
pub extend ObbInfo with IsObbInfo::{as_obb_info}

///|
pub impl @AndroidOs.IsParcelable for ObbInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ObbInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ObbInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObbInfo with @JavaLang.IsObject::{as_object}

///|
let f_obb_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ObbInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/res/ObbInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#CREATOR>
pub fn ObbInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_obb_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#OBB_OVERLAY>
pub const ObbInfo_OBB_OVERLAY : Int32 = 1

///|
let f_obb_info__filename : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ObbInfo", b"filename", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#filename>
pub fn ObbInfo::get_filename(self : ObbInfo) -> String? {
  match f_obb_info__filename.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ObbInfo::set_filename(self : ObbInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_obb_info__filename.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_obb_info__flags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ObbInfo", b"flags", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#flags>
pub fn ObbInfo::get_flags(self : ObbInfo) -> Int32 {
  f_obb_info__flags.get_i32(self.0)
}

///|
pub fn ObbInfo::set_flags(self : ObbInfo, value : Int32) -> Unit {
  f_obb_info__flags.set_i32(self.0, value)
}

///|
let f_obb_info__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ObbInfo", b"packageName", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#packageName>
pub fn ObbInfo::get_package_name(self : ObbInfo) -> String? {
  match f_obb_info__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ObbInfo::set_package_name(self : ObbInfo, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_obb_info__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_obb_info__version : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/ObbInfo", b"version", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#version>
pub fn ObbInfo::get_version(self : ObbInfo) -> Int32 {
  f_obb_info__version.get_i32(self.0)
}

///|
pub fn ObbInfo::set_version(self : ObbInfo, value : Int32) -> Unit {
  f_obb_info__version.set_i32(self.0, value)
}

///|
let m_obb_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ObbInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#describeContents()>
pub fn ObbInfo::describe_contents(self : ObbInfo) -> Int32 {
  let value = m_obb_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_obb_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ObbInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#toString()>
pub fn ObbInfo::to_string_(self : ObbInfo) -> String? {
  let value = m_obb_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_obb_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/ObbInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/ObbInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ObbInfo::write_to_parcel(
  self : ObbInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_obb_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ObbInfo::cast(obj : T) -> ObbInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
