///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams>
/// java: android.content.pm.CapabilityParams
pub struct CapabilityParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CapabilityParams with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CapabilityParams with fn from_jobject(obj) {
  CapabilityParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for CapabilityParams with fn static_class_name() {
  Some(b"android/content/pm/CapabilityParams")
}

///|
pub impl Eq for CapabilityParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CapabilityParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CapabilityParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CapabilityParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CapabilityParams with Eq::{equal, not_equal}

///|
pub extend CapabilityParams with Hash::{hash_combine, hash}

///|
pub extend CapabilityParams with Show::{output, to_string}

///|
pub impl @debug.Debug for CapabilityParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CapabilityParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CapabilityParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsCapabilityParams {
  fn as_capability_params(Self) -> CapabilityParams
}

///|
pub impl IsCapabilityParams for CapabilityParams with fn as_capability_params(
  self,
) {
  self
}

///|
pub extend CapabilityParams with IsCapabilityParams::{as_capability_params}

///|
pub impl @AndroidOs.IsParcelable for CapabilityParams with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend CapabilityParams with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for CapabilityParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CapabilityParams with @JavaLang.IsObject::{as_object}

///|
let f_capability_params__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/CapabilityParams", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/CapabilityParams;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#CREATOR>
pub fn CapabilityParams::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_capability_params__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn CapabilityParams::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"getAliases", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#getAliases()>
pub fn CapabilityParams::aliases(
  self : CapabilityParams,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__aliases.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CapabilityParams::aliases_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#describeContents()>
pub fn CapabilityParams::describe_contents(
  self : CapabilityParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn CapabilityParams::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CapabilityParams::equals(
  self : CapabilityParams,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn CapabilityParams::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#hashCode()>
pub fn CapabilityParams::hash_code(
  self : CapabilityParams,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn CapabilityParams::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#getName()>
pub fn CapabilityParams::name(
  self : CapabilityParams,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn CapabilityParams::name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"getValue", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#getValue()>
pub fn CapabilityParams::value(
  self : CapabilityParams,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params__value.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn CapabilityParams::value_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] CapabilityParams::write_to_parcel(
  self : CapabilityParams,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_capability_params__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn CapabilityParams::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CapabilityParams::cast(
  obj : T,
) -> CapabilityParams? {
  @JniRuntime.cast(obj.as_jobject())
}
