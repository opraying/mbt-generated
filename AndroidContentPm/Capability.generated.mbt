///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability>
/// java: android.content.pm.Capability
pub struct Capability(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Capability with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Capability with fn from_jobject(obj) {
  Capability(obj)
}

///|
pub impl @JniRuntime.JavaObject for Capability with fn static_class_name() {
  Some(b"android/content/pm/Capability")
}

///|
pub impl Eq for Capability with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Capability with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Capability with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Capability with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Capability with Eq::{equal, not_equal}

///|
pub extend Capability with Hash::{hash_combine, hash}

///|
pub extend Capability with Show::{output, to_string}

///|
pub impl @debug.Debug for Capability with fn to_repr(self) {
  @debug.Repr::opaque_("Capability", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Capability with @debug.Debug::{to_repr}

///|
pub(open) trait IsCapability {
  fn as_capability(Self) -> Capability
}

///|
pub impl IsCapability for Capability with fn as_capability(self) {
  self
}

///|
pub extend Capability with IsCapability::{as_capability}

///|
pub impl @AndroidOs.IsParcelable for Capability with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Capability with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Capability with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Capability with @JavaLang.IsObject::{as_object}

///|
let f_capability__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/Capability", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/Capability;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#CREATOR>
pub fn Capability::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_capability__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn Capability::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#describeContents()>
pub fn Capability::describe_contents(
  self : Capability,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn Capability::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Capability::equals(
  self : Capability,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn Capability::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#hashCode()>
pub fn Capability::hash_code(
  self : Capability,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Capability::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#getName()>
pub fn Capability::name(self : Capability) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Capability::name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Capability::write_to_parcel(
  self : Capability,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_capability__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn Capability::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Capability::cast(obj : T) -> Capability? {
  @JniRuntime.cast(obj.as_jobject())
}
