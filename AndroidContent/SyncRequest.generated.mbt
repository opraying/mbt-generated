///|
/// Convenience class to construct sync requests.
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest>
/// java: android.content.SyncRequest
pub struct SyncRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncRequest with fn from_jobject(obj) {
  SyncRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncRequest with fn static_class_name() {
  Some(b"android/content/SyncRequest")
}

///|
pub impl Eq for SyncRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncRequest with Eq::{equal, not_equal}

///|
pub extend SyncRequest with Hash::{hash_combine, hash}

///|
pub extend SyncRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncRequest with fn to_repr(self) {
  @debug.Repr::opaque_("SyncRequest", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncRequest {
  fn as_sync_request(Self) -> SyncRequest
}

///|
pub impl IsSyncRequest for SyncRequest with fn as_sync_request(self) {
  self
}

///|
pub extend SyncRequest with IsSyncRequest::{as_sync_request}

///|
pub impl @AndroidOs.IsParcelable for SyncRequest with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncRequest with @JavaLang.IsObject::{as_object}

///|
let f_sync_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/SyncRequest;>;
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest#CREATOR>
pub fn SyncRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_sync_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_sync_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest#describeContents()>
pub fn SyncRequest::describe_contents(self : SyncRequest) -> Int32 {
  let value = m_sync_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_sync_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncRequest::write_to_parcel(
  self : SyncRequest,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_sync_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncRequest::cast(obj : T) -> SyncRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
