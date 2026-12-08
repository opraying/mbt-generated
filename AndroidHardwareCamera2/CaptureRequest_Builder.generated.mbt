///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder>
/// java: android.hardware.camera2.CaptureRequest$Builder
pub struct CaptureRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CaptureRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CaptureRequest_Builder with fn from_jobject(
  obj,
) {
  CaptureRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CaptureRequest_Builder with fn static_class_name() {
  Some(b"android/hardware/camera2/CaptureRequest$Builder")
}

///|
pub impl Eq for CaptureRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CaptureRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CaptureRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptureRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptureRequest_Builder with Eq::{equal, not_equal}

///|
pub extend CaptureRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend CaptureRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CaptureRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptureRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptureRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptureRequest_Builder {
  fn as_capture_request_builder(Self) -> CaptureRequest_Builder
}

///|
pub impl IsCaptureRequest_Builder for CaptureRequest_Builder with fn as_capture_request_builder(
  self,
) {
  self
}

///|
pub extend CaptureRequest_Builder with IsCaptureRequest_Builder::{
  as_capture_request_builder,
}

///|
pub impl @JavaLang.IsObject for CaptureRequest_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptureRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_capture_request_builder__add_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"addTarget", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#addTarget(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CaptureRequest_Builder::add_target(
  self : CaptureRequest_Builder,
  output_target : T,
) -> Unit {
  m_capture_request_builder__add_target.invoke_void_obj(
    self.0,
    output_target.as_surface().as_jobject(),
  )
}

///|
let m_capture_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"build", b"()Landroid/hardware/camera2/CaptureRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#build()>
pub fn CaptureRequest_Builder::build(
  self : CaptureRequest_Builder,
) -> CaptureRequest {
  let value = m_capture_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest::from_jobject(obj)
  }
}

///|
let m_capture_request_builder__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"get", b"(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureRequest$Key<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#get(android.hardware.camera2.CaptureRequest.Key)>
pub fn[T : @JniRuntime.JavaObject] CaptureRequest_Builder::get(
  self : CaptureRequest_Builder,
  key : CaptureRequest_Key[T],
) -> T? {
  let value = m_capture_request_builder__get.invoke_obj_obj(
    self.0,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_capture_request_builder__get_physical_camera_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"getPhysicalCameraKey", b"(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureRequest$Key<TT;>;Ljava/lang/String;)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#getPhysicalCameraKey(android.hardware.camera2.CaptureRequest.Key,%20java.lang.String)>
pub fn[T : @JniRuntime.JavaObject] CaptureRequest_Builder::get_physical_camera_key(
  self : CaptureRequest_Builder,
  key : CaptureRequest_Key[T],
  physical_camera_id : String,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_capture_request_builder__get_physical_camera_key.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, physical_camera_id)
  let value = m_capture_request_builder__get_physical_camera_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_capture_request_builder__get_physical_camera_key.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn CaptureRequest_Builder::get_physical_camera_key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_capture_request_builder__remove_target : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"removeTarget", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#removeTarget(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] CaptureRequest_Builder::remove_target(
  self : CaptureRequest_Builder,
  output_target : T,
) -> Unit {
  m_capture_request_builder__remove_target.invoke_void_obj(
    self.0,
    output_target.as_surface().as_jobject(),
  )
}

///|
let m_capture_request_builder__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"set", b"(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureRequest$Key<TT;>;TT;)V
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#set(android.hardware.camera2.CaptureRequest.Key,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsCaptureRequest_Key] CaptureRequest_Builder::set(
  self : CaptureRequest_Builder,
  key : W,
  value : T,
) -> Unit {
  m_capture_request_builder__set.invoke_void_obj_obj(
    self.0,
    key.as_capture_request_key().as_jobject(),
    value.as_jobject(),
  )
}

///|
let m_capture_request_builder__set_physical_camera_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"setPhysicalCameraKey", b"(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;Ljava/lang/String;)Landroid/hardware/camera2/CaptureRequest$Builder;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Landroid/hardware/camera2/CaptureRequest$Key<TT;>;TT;Ljava/lang/String;)Landroid/hardware/camera2/CaptureRequest$Builder;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#setPhysicalCameraKey(android.hardware.camera2.CaptureRequest.Key,%20java.lang.Object,%20java.lang.String)>
pub fn[T : @JniRuntime.JavaObject, W : IsCaptureRequest_Key] CaptureRequest_Builder::set_physical_camera_key(
  self : CaptureRequest_Builder,
  key : W,
  value : T,
  physical_camera_id : String,
) -> CaptureRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_capture_request_builder__set_physical_camera_key.borrow_args(3)
  let held0 = key.as_capture_request_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, physical_camera_id)
  let value = m_capture_request_builder__set_physical_camera_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_capture_request_builder__set_physical_camera_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      CaptureRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CaptureRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn CaptureRequest_Builder::set_physical_camera_key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_capture_request_builder__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureRequest$Builder", b"setTag", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureRequest.Builder#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CaptureRequest_Builder::set_tag(
  self : CaptureRequest_Builder,
  tag : T?,
) -> Unit {
  let held0 = match tag {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_capture_request_builder__set_tag.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CaptureRequest_Builder::cast(
  obj : T,
) -> CaptureRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
