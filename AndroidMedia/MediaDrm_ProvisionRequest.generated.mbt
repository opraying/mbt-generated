///|
/// Contains the opaque data an app uses to request a certificate from a provisioning server
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ProvisionRequest>
/// java: android.media.MediaDrm$ProvisionRequest
pub struct MediaDrm_ProvisionRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ProvisionRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ProvisionRequest with fn from_jobject(
  obj,
) {
  MediaDrm_ProvisionRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaDrm_ProvisionRequest with fn static_class_name() {
  Some(b"android/media/MediaDrm$ProvisionRequest")
}

///|
pub impl Eq for MediaDrm_ProvisionRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaDrm_ProvisionRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaDrm_ProvisionRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaDrm_ProvisionRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaDrm_ProvisionRequest with Eq::{equal, not_equal}

///|
pub extend MediaDrm_ProvisionRequest with Hash::{hash_combine, hash}

///|
pub extend MediaDrm_ProvisionRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaDrm_ProvisionRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaDrm_ProvisionRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaDrm_ProvisionRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaDrm_ProvisionRequest {
  fn as_media_drm_provision_request(Self) -> MediaDrm_ProvisionRequest
}

///|
pub impl IsMediaDrm_ProvisionRequest for MediaDrm_ProvisionRequest with fn as_media_drm_provision_request(
  self,
) {
  self
}

///|
pub extend MediaDrm_ProvisionRequest with IsMediaDrm_ProvisionRequest::{
  as_media_drm_provision_request,
}

///|
pub impl @JavaLang.IsObject for MediaDrm_ProvisionRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaDrm_ProvisionRequest with @JavaLang.IsObject::{as_object}

///|
let m_media_drm_provision_request__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$ProvisionRequest", b"getData", b"()[B", false,
)

///|
/// Get the opaque message data
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ProvisionRequest#getData()>
pub fn MediaDrm_ProvisionRequest::data(
  self : MediaDrm_ProvisionRequest,
) -> @JniRuntime.JByteArray {
  let value = m_media_drm_provision_request__data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_media_drm_provision_request__default_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaDrm$ProvisionRequest", b"getDefaultUrl", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the default URL to use when sending the provision request message to a server, if known.
/// Docs: <https://developer.android.com/reference/android/media/MediaDrm.ProvisionRequest#getDefaultUrl()>
pub fn MediaDrm_ProvisionRequest::default_url(
  self : MediaDrm_ProvisionRequest,
) -> String {
  let value = m_media_drm_provision_request__default_url.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaDrm_ProvisionRequest::cast(
  obj : T,
) -> MediaDrm_ProvisionRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
