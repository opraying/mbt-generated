///|
/// Description of a single Uri permission grant.
/// Docs: <https://developer.android.com/reference/android/content/UriPermission>
/// java: android.content.UriPermission
pub struct UriPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UriPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UriPermission with fn from_jobject(obj) {
  UriPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for UriPermission with fn static_class_name() {
  Some(b"android/content/UriPermission")
}

///|
pub impl Eq for UriPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UriPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UriPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UriPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UriPermission with Eq::{equal, not_equal}

///|
pub extend UriPermission with Hash::{hash_combine, hash}

///|
pub extend UriPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for UriPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UriPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UriPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsUriPermission {
  fn as_uri_permission(Self) -> UriPermission
}

///|
pub impl IsUriPermission for UriPermission with fn as_uri_permission(self) {
  self
}

///|
pub extend UriPermission with IsUriPermission::{as_uri_permission}

///|
pub impl @AndroidOs.IsParcelable for UriPermission with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend UriPermission with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for UriPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UriPermission with @JavaLang.IsObject::{as_object}

///|
let f_uri_permission__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/UriPermission", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/UriPermission;>;
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#CREATOR>
pub fn UriPermission::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_uri_permission__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#INVALID_TIME>
pub const UriPermission_INVALID_TIME : Int64 = -9223372036854775808L

///|
let m_uri_permission__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#describeContents()>
pub fn UriPermission::describe_contents(self : UriPermission) -> Int32 {
  let value = m_uri_permission__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_uri_permission__is_read_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"isReadPermission", b"()Z", false,
)

///|
/// Returns if this permission offers read access.
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#isReadPermission()>
pub fn UriPermission::is_read_permission(self : UriPermission) -> Bool {
  let value = m_uri_permission__is_read_permission.invoke_bool_0(self.0)
  value
}

///|
let m_uri_permission__is_write_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"isWritePermission", b"()Z", false,
)

///|
/// Returns if this permission offers write access.
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#isWritePermission()>
pub fn UriPermission::is_write_permission(self : UriPermission) -> Bool {
  let value = m_uri_permission__is_write_permission.invoke_bool_0(self.0)
  value
}

///|
let m_uri_permission__persisted_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"getPersistedTime", b"()J", false,
)

///|
/// Return the time when this permission was first persisted, in milliseconds since January 1, 1970 00:00:00.0 UTC.
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#getPersistedTime()>
pub fn UriPermission::persisted_time(self : UriPermission) -> Int64 {
  let value = m_uri_permission__persisted_time.invoke_i64_0(self.0)
  value
}

///|
let m_uri_permission__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#toString()>
pub fn UriPermission::to_string_(self : UriPermission) -> String? {
  let value = m_uri_permission__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_uri_permission__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"getUri", b"()Landroid/net/Uri;", false,
)

///|
/// Return the Uri this permission pertains to.
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#getUri()>
pub fn UriPermission::uri(self : UriPermission) -> @AndroidNet.Uri? {
  let value = m_uri_permission__uri.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_uri_permission__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriPermission", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/UriPermission#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] UriPermission::write_to_parcel(
  self : UriPermission,
  dest : T,
  flags : Int32,
) -> Unit {
  m_uri_permission__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] UriPermission::cast(
  obj : T,
) -> UriPermission? {
  @JniRuntime.cast(obj.as_jobject())
}
