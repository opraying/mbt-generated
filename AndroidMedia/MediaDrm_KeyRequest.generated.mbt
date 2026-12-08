///|
/// Contains the opaque data an app uses to request keys from a license server.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest>
/// java: android.media.MediaDrm$KeyRequest
pub struct MediaDrm_KeyRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyRequest with fn from_jobject(
  obj,
) {
  MediaDrm_KeyRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_KeyRequest with fn static_class_name() {
  Some(b"android/media/MediaDrm$KeyRequest")
}

///|
pub impl Eq for MediaDrm_KeyRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_KeyRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_KeyRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_KeyRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_KeyRequest with Eq::{equal, not_equal}

///|
pub extend MediaDrm_KeyRequest with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_KeyRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_KeyRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_KeyRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_KeyRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_KeyRequest {
  fn as_media_drm_key_request(Self) -> MediaDrm_KeyRequest
}

///|
pub impl IsMediaDrm_KeyRequest for MediaDrm_KeyRequest with fn as_media_drm_key_request(
  self,
) {
  self
}

///|
pub extend MediaDrm_KeyRequest with IsMediaDrm_KeyRequest::{
  as_media_drm_key_request,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_KeyRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_KeyRequest with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#REQUEST_TYPE_INITIAL>
pub const MediaDrm_KeyRequest_REQUEST_TYPE_INITIAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#REQUEST_TYPE_NONE>
pub const MediaDrm_KeyRequest_REQUEST_TYPE_NONE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#REQUEST_TYPE_RELEASE>
pub const MediaDrm_KeyRequest_REQUEST_TYPE_RELEASE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#REQUEST_TYPE_RENEWAL>
pub const MediaDrm_KeyRequest_REQUEST_TYPE_RENEWAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#REQUEST_TYPE_UPDATE>
pub const MediaDrm_KeyRequest_REQUEST_TYPE_UPDATE : Int32 = 4

///|
let m_media_drm_key_request__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$KeyRequest", b"getData", b"()[B", false,
)

///|
/// Get the opaque message data
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#getData()>
pub fn MediaDrm_KeyRequest::data(
  self : MediaDrm_KeyRequest,
) -> @JniRuntime.JByteArray {
  let value = m_media_drm_key_request__data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_key_request__default_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$KeyRequest", b"getDefaultUrl", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the default URL to use when sending the key request message to a server, if known.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#getDefaultUrl()>
pub fn MediaDrm_KeyRequest::default_url(self : MediaDrm_KeyRequest) -> String {
  let value = m_media_drm_key_request__default_url.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_media_drm_key_request__request_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$KeyRequest", b"getRequestType", b"()I", false,
)

///|
/// Get the type of the request
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.KeyRequest#getRequestType()>
pub fn MediaDrm_KeyRequest::request_type(self : MediaDrm_KeyRequest) -> Int32 {
  let value = m_media_drm_key_request__request_type.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_KeyRequest::cast(
  obj : T,
) -> MediaDrm_KeyRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
