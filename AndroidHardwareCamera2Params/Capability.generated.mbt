///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability>
/// java: android.hardware.camera2.params.Capability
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
  Some(b"android/hardware/camera2/params/Capability")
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
pub impl @JavaLang.IsObject for Capability with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Capability with @JavaLang.IsObject::{as_object}

///|
let m_capability__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Capability::equals(
  self : Capability,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn Capability::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_capability__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#hashCode()>
pub fn Capability::hash_code(
  self : Capability,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Capability::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_capability__max_streaming_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"getMaxStreamingSize", b"()Landroid/util/Size;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#getMaxStreamingSize()>
pub fn Capability::max_streaming_size(
  self : Capability,
) -> @AndroidUtil.Size raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__max_streaming_size.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Size::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Size::from_jobject(obj)
  }
}

///|
pub fn Capability::max_streaming_size_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_capability__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"getMode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#getMode()>
pub fn Capability::mode(self : Capability) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__mode.invoke_i32_0(self.0)
  value
}

///|
pub fn Capability::mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_capability__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"<init>", b"(ILandroid/util/Size;Landroid/util/Range;)V",
  false,
)

///|
/// signature: (ILandroid/util/Size;Landroid/util/Range<Ljava/lang/Float;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#Capability(int,%20android.util.Size,%20android.util.Range)>
pub fn[T1 : @AndroidUtil.IsSize, T2 : @AndroidUtil.IsRange] Capability::new(
  mode : Int32,
  max_streaming_size : T1,
  zoom_ratio_range : T2,
) -> Capability raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_capability__new.borrow_args(3)
  args.set_i32(0, mode)
  let held1 = max_streaming_size.as_size().as_jobject()
  args.set_obj(1, held1)
  let held2 = zoom_ratio_range.as_range().as_jobject()
  args.set_obj(2, held2)
  let made = m_capability__new.invoke_new(args)
  m_capability__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => Capability::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Capability::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Capability::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_capability__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#toString()>
pub fn Capability::to_string_(
  self : Capability,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Capability::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_capability__zoom_ratio_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Capability", b"getZoomRatioRange", b"()Landroid/util/Range;",
  false,
)

///|
/// signature: ()Landroid/util/Range<Ljava/lang/Float;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Capability#getZoomRatioRange()>
pub fn Capability::zoom_ratio_range(
  self : Capability,
) -> @AndroidUtil.Range[@JavaLang.JFloat] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_capability__zoom_ratio_range.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Range::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Range::from_jobject(obj)
  }
}

///|
pub fn Capability::zoom_ratio_range_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Capability::cast(obj : T) -> Capability? {
  @JniRuntime.cast(obj.as_jobject())
}
