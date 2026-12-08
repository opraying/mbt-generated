///|
/// This class defines a permission request and is used when web content requests access to protected resources.
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest>
/// java: android.webkit.PermissionRequest
pub struct PermissionRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionRequest with fn from_jobject(obj) {
  PermissionRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionRequest with fn static_class_name() {
  Some(b"android/webkit/PermissionRequest")
}

///|
pub impl Eq for PermissionRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionRequest with Eq::{equal, not_equal}

///|
pub extend PermissionRequest with Hash::{hash_combine, hash}

///|
pub extend PermissionRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PermissionRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionRequest {
  fn as_permission_request(Self) -> PermissionRequest
}

///|
pub impl IsPermissionRequest for PermissionRequest with fn as_permission_request(
  self,
) {
  self
}

///|
pub extend PermissionRequest with IsPermissionRequest::{as_permission_request}

///|
pub impl @JavaLang.IsObject for PermissionRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PermissionRequest with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#RESOURCE_AUDIO_CAPTURE>
pub const PermissionRequest_RESOURCE_AUDIO_CAPTURE : String = "android.webkit.resource.AUDIO_CAPTURE"

///|
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#RESOURCE_MIDI_SYSEX>
pub const PermissionRequest_RESOURCE_MIDI_SYSEX : String = "android.webkit.resource.MIDI_SYSEX"

///|
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#RESOURCE_PROTECTED_MEDIA_ID>
pub const PermissionRequest_RESOURCE_PROTECTED_MEDIA_ID : String = "android.webkit.resource.PROTECTED_MEDIA_ID"

///|
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#RESOURCE_VIDEO_CAPTURE>
pub const PermissionRequest_RESOURCE_VIDEO_CAPTURE : String = "android.webkit.resource.VIDEO_CAPTURE"

///|
let m_permission_request__deny : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PermissionRequest", b"deny", b"()V", false,
)

///|
/// Call this method to deny the request.
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#deny()>
pub fn PermissionRequest::deny(self : PermissionRequest) -> Unit {
  m_permission_request__deny.invoke_void_0(self.0)
}

///|
let m_permission_request__grant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PermissionRequest", b"grant", b"([Ljava/lang/String;)V", false,
)

///|
/// Call this method to grant origin the permission to access the given resources.
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#grant(java.lang.String[])>
pub fn PermissionRequest::grant(
  self : PermissionRequest,
  resources : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_permission_request__grant.invoke_void_obj(self.0, resources.as_jobject())
}

///|
let m_permission_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PermissionRequest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#PermissionRequest()>
pub fn PermissionRequest::new() -> PermissionRequest {
  let made = m_permission_request__new.invoke_new_0()
  match made {
    Some(obj) => PermissionRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_request__origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PermissionRequest", b"getOrigin", b"()Landroid/net/Uri;", false,
)

///|
/// Call this method to get the origin of the web page which is trying to access the restricted resources.
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#getOrigin()>
pub fn PermissionRequest::origin(self : PermissionRequest) -> @AndroidNet.Uri? {
  let value = m_permission_request__origin.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_permission_request__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/PermissionRequest", b"getResources", b"()[Ljava/lang/String;",
  false,
)

///|
/// Call this method to get the resources the web page is trying to access.
/// Docs: <https://developer.android.com/reference/android/webkit/PermissionRequest#getResources()>
pub fn PermissionRequest::resources(
  self : PermissionRequest,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_permission_request__resources.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionRequest::cast(
  obj : T,
) -> PermissionRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
