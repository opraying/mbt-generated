///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key>
/// java: android.hardware.camera2.CaptureResult$Key
pub struct CaptureResult_Key[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for CaptureResult_Key[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for CaptureResult_Key[T] with fn from_jobject(
  obj,
) {
  CaptureResult_Key(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for CaptureResult_Key[T] with fn static_class_name() {
  Some(b"android/hardware/camera2/CaptureResult$Key")
}

///|
pub impl[T] Eq for CaptureResult_Key[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for CaptureResult_Key[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for CaptureResult_Key[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CaptureResult_Key with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CaptureResult_Key with Eq::{equal, not_equal}

///|
pub extend CaptureResult_Key with Hash::{hash_combine, hash}

///|
pub extend CaptureResult_Key with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for CaptureResult_Key[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CaptureResult_Key",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CaptureResult_Key with @debug.Debug::{to_repr}

///|
pub(open) trait IsCaptureResult_Key {
  fn as_capture_result_key(Self) -> CaptureResult_Key[@JniRuntime.JObject]
}

///|
pub impl[T] IsCaptureResult_Key for CaptureResult_Key[T] with fn as_capture_result_key(
  self,
) {
  CaptureResult_Key::from_jobject(self.0)
}

///|
pub extend CaptureResult_Key with IsCaptureResult_Key::{as_capture_result_key}

///|
pub impl[T] @JavaLang.IsObject for CaptureResult_Key[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CaptureResult_Key with @JavaLang.IsObject::{as_object}

///|
let m_capture_result_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult$Key", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] CaptureResult_Key::equals(
  self : CaptureResult_Key[T],
  o : W,
) -> Bool {
  let value = m_capture_result_key__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_capture_result_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult$Key", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key#hashCode()>
pub fn[T] CaptureResult_Key::hash_code(self : CaptureResult_Key[T]) -> Int32 {
  let value = m_capture_result_key__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_capture_result_key__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult$Key", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key#getName()>
pub fn[T] CaptureResult_Key::name(self : CaptureResult_Key[T]) -> String {
  let value = m_capture_result_key__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_capture_result_key__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult$Key", b"<init>", b"(Ljava/lang/String;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<TT;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key#Key(java.lang.String,%20java.lang.Class)>
pub fn[T, W : @JavaLang.IsClass] CaptureResult_Key::new(
  name : String,
  type_ : W,
) -> CaptureResult_Key[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_capture_result_key__new.borrow_args(2)
  args.set_string(0, name)
  let held1 = type_.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_capture_result_key__new.invoke_new(args)
  args.drop_locals()
  m_capture_result_key__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CaptureResult_Key::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CaptureResult_Key::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CaptureResult_Key::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_capture_result_key__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CaptureResult$Key", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CaptureResult.Key#toString()>
pub fn[T] CaptureResult_Key::to_string_(self : CaptureResult_Key[T]) -> String {
  let value = m_capture_result_key__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] CaptureResult_Key::cast(
  obj : W,
) -> CaptureResult_Key[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
