///|
/// This class represents a source to which access to permission protected data should be attributed.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource>
/// java: android.content.AttributionSource
pub struct AttributionSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AttributionSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttributionSource with fn from_jobject(obj) {
  AttributionSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttributionSource with fn static_class_name() {
  Some(b"android/content/AttributionSource")
}

///|
pub impl Eq for AttributionSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AttributionSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttributionSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttributionSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttributionSource with Eq::{equal, not_equal}

///|
pub extend AttributionSource with Hash::{hash_combine, hash}

///|
pub extend AttributionSource with Show::{output, to_string}

///|
pub impl @debug.Debug for AttributionSource with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AttributionSource",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AttributionSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttributionSource {
  fn as_attribution_source(Self) -> AttributionSource
}

///|
pub impl IsAttributionSource for AttributionSource with fn as_attribution_source(
  self,
) {
  self
}

///|
pub extend AttributionSource with IsAttributionSource::{as_attribution_source}

///|
pub impl @AndroidOs.IsParcelable for AttributionSource with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AttributionSource with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for AttributionSource with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AttributionSource with @JavaLang.IsObject::{as_object}

///|
let f_attribution_source__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/AttributionSource", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/AttributionSource;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#CREATOR>
pub fn AttributionSource::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_attribution_source__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AttributionSource::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getAttributionTag", b"()Ljava/lang/String;",
  false,
)

///|
/// The attribution tag of the app accessing the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getAttributionTag()>
pub fn AttributionSource::attribution_tag(
  self : AttributionSource,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn AttributionSource::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__check_calling_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"checkCallingUid", b"()Z", false,
)

///|
/// If you are handling an IPC and you don't trust the caller you need to validate whether the attribution source is one for the calling app to prevent the caller to pass you a source from
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#checkCallingUid()>
pub fn AttributionSource::check_calling_uid(
  self : AttributionSource,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__check_calling_uid.invoke_bool_0(self.0)
  value
}

///|
pub fn AttributionSource::check_calling_uid_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#describeContents()>
pub fn AttributionSource::describe_contents(
  self : AttributionSource,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn AttributionSource::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getDeviceId", b"()I", false,
)

///|
/// Gets the device ID for this attribution source.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getDeviceId()>
pub fn AttributionSource::device_id(
  self : AttributionSource,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_attribution_source__device_id.invoke_i32_0(self.0)
  value
}

///|
pub fn AttributionSource::device_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_attribution_source__enforce_calling_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"enforceCallingUid", b"()V", false,
)

///|
/// If you are handling an IPC and you don't trust the caller you need to validate whether the attribution source is one for the calling app to prevent the caller to pass you a source from
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#enforceCallingUid()>
pub fn AttributionSource::enforce_calling_uid(
  self : AttributionSource,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_attribution_source__enforce_calling_uid.invoke_void_0(self.0)
}

///|
pub fn AttributionSource::enforce_calling_uid_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AttributionSource::equals(
  self : AttributionSource,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_attribution_source__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn AttributionSource::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#hashCode()>
pub fn AttributionSource::hash_code(
  self : AttributionSource,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn AttributionSource::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__is_trusted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"isTrusted", b"(Landroid/content/Context;)Z",
  false,
)

///|
/// Checks whether this attribution source can be trusted.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#isTrusted(android.content.Context)>
pub fn[T : IsContext] AttributionSource::is_trusted(
  self : AttributionSource,
  context : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__is_trusted.invoke_bool_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  value
}

///|
pub fn AttributionSource::is_trusted_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__my_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"myAttributionSource", b"()Landroid/content/AttributionSource;",
  true,
)

///|
/// Returns a generic `AttributionSource` that represents the entire calling process.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#myAttributionSource()>
pub fn AttributionSource::my_attribution_source() -> AttributionSource raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_attribution_source__my_attribution_source.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource::from_jobject(obj)
  }
}

///|
pub fn AttributionSource::my_attribution_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_attribution_source__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getNext", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// The next app to receive the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getNext()>
pub fn AttributionSource::next(
  self : AttributionSource,
) -> AttributionSource? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AttributionSource::from_jobject(obj))
  }
}

///|
pub fn AttributionSource::next_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// The package that is accessing the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getPackageName()>
pub fn AttributionSource::package_name(
  self : AttributionSource,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__package_name.invoke_string_0(self.0)
  value
}

///|
pub fn AttributionSource::package_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getPid", b"()I", false,
)

///|
/// The PID that is accessing the permission protected data.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getPid()>
pub fn AttributionSource::pid(
  self : AttributionSource,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_attribution_source__pid.invoke_i32_0(self.0)
  value
}

///|
pub fn AttributionSource::pid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_attribution_source__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#toString()>
pub fn AttributionSource::to_string_(
  self : AttributionSource,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn AttributionSource::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"getUid", b"()I", false,
)

///|
/// The UID that is accessing the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#getUid()>
pub fn AttributionSource::uid(
  self : AttributionSource,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn AttributionSource::uid_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AttributionSource::write_to_parcel(
  self : AttributionSource,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_attribution_source__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AttributionSource::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] AttributionSource::cast(
  obj : T,
) -> AttributionSource? {
  @JniRuntime.cast(obj.as_jobject())
}
