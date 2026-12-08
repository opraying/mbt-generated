///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key>
/// java: android.hardware.camera2.CameraCharacteristics$Key
pub struct CameraCharacteristics_Key[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for CameraCharacteristics_Key[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for CameraCharacteristics_Key[T] with fn from_jobject(
  obj,
) {
  CameraCharacteristics_Key(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for CameraCharacteristics_Key[T] with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraCharacteristics$Key")
}

///|
pub impl[T] Eq for CameraCharacteristics_Key[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for CameraCharacteristics_Key[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for CameraCharacteristics_Key[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraCharacteristics_Key with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraCharacteristics_Key with Eq::{equal, not_equal}

///|
pub extend CameraCharacteristics_Key with Hash::{hash_combine, hash}

///|
pub extend CameraCharacteristics_Key with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for CameraCharacteristics_Key[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraCharacteristics_Key",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraCharacteristics_Key with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraCharacteristics_Key {
  fn as_camera_characteristics_key(Self) -> CameraCharacteristics_Key[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsCameraCharacteristics_Key for CameraCharacteristics_Key[T] with fn as_camera_characteristics_key(
  self,
) {
  CameraCharacteristics_Key::from_jobject(self.0)
}

///|
pub extend CameraCharacteristics_Key with IsCameraCharacteristics_Key::{
  as_camera_characteristics_key,
}

///|
pub impl[T] @JavaLang.IsObject for CameraCharacteristics_Key[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraCharacteristics_Key with @JavaLang.IsObject::{as_object}

///|
let m_camera_characteristics_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics$Key", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] CameraCharacteristics_Key::equals(
  self : CameraCharacteristics_Key[T],
  o : W,
) -> Bool {
  let value = m_camera_characteristics_key__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_camera_characteristics_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics$Key", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key#hashCode()>
pub fn[T] CameraCharacteristics_Key::hash_code(
  self : CameraCharacteristics_Key[T],
) -> Int32 {
  let value = m_camera_characteristics_key__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_camera_characteristics_key__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics$Key", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key#getName()>
pub fn[T] CameraCharacteristics_Key::name(
  self : CameraCharacteristics_Key[T],
) -> String {
  let value = m_camera_characteristics_key__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_camera_characteristics_key__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics$Key", b"<init>", b"(Ljava/lang/String;Ljava/lang/Class;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/Class<TT;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key#Key(java.lang.String,%20java.lang.Class)>
pub fn[T, W : @JavaLang.IsClass] CameraCharacteristics_Key::new(
  name : String,
  type_ : W,
) -> CameraCharacteristics_Key[T] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_camera_characteristics_key__new.borrow_args(2)
  args.set_string(0, name)
  let held1 = type_.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_camera_characteristics_key__new.invoke_new(args)
  args.drop_locals()
  m_camera_characteristics_key__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CameraCharacteristics_Key::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CameraCharacteristics_Key::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CameraCharacteristics_Key::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_camera_characteristics_key__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraCharacteristics$Key", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraCharacteristics.Key#toString()>
pub fn[T] CameraCharacteristics_Key::to_string_(
  self : CameraCharacteristics_Key[T],
) -> String {
  let value = m_camera_characteristics_key__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] CameraCharacteristics_Key::cast(
  obj : W,
) -> CameraCharacteristics_Key[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
