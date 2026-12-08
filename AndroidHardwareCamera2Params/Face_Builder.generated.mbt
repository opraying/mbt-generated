///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder>
/// java: android.hardware.camera2.params.Face$Builder
pub struct Face_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Face_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Face_Builder with fn from_jobject(obj) {
  Face_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Face_Builder with fn static_class_name() {
  Some(b"android/hardware/camera2/params/Face$Builder")
}

///|
pub impl Eq for Face_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Face_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Face_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Face_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Face_Builder with Eq::{equal, not_equal}

///|
pub extend Face_Builder with Hash::{hash_combine, hash}

///|
pub extend Face_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Face_Builder with fn to_repr(self) {
  @debug.Repr::opaque_("Face_Builder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Face_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFace_Builder {
  fn as_face_builder(Self) -> Face_Builder
}

///|
pub impl IsFace_Builder for Face_Builder with fn as_face_builder(self) {
  self
}

///|
pub extend Face_Builder with IsFace_Builder::{as_face_builder}

///|
pub impl @JavaLang.IsObject for Face_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Face_Builder with @JavaLang.IsObject::{as_object}

///|
let m_face_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"build", b"()Landroid/hardware/camera2/params/Face;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#build()>
pub fn Face_Builder::build(
  self : Face_Builder,
) -> Face raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Face::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#Builder()>
pub fn Face_Builder::new() -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_face_builder__new.invoke_new_0()
  match made {
    Some(obj) => Face_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Face_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__new_face : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"<init>", b"(Landroid/hardware/camera2/params/Face;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#Builder(android.hardware.camera2.params.Face)>
pub fn[T : IsFace] Face_Builder::new_face(
  current : T,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_face_builder__new_face.invoke_new_obj(
    current.as_face().as_jobject(),
  )
  match made {
    Some(obj) => Face_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Face_Builder::new_face_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setBounds", b"(Landroid/graphics/Rect;)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Face_Builder::set_bounds(
  self : Face_Builder,
  bounds : T,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_bounds.invoke_obj_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setId", b"(I)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setId(int)>
pub fn Face_Builder::set_id(
  self : Face_Builder,
  id : Int32,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_left_eye_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setLeftEyePosition", b"(Landroid/graphics/Point;)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setLeftEyePosition(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] Face_Builder::set_left_eye_position(
  self : Face_Builder,
  left_eye_position : T,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_left_eye_position.invoke_obj_obj(
    self.0,
    left_eye_position.as_point().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_left_eye_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_mouth_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setMouthPosition", b"(Landroid/graphics/Point;)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setMouthPosition(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] Face_Builder::set_mouth_position(
  self : Face_Builder,
  mouth_position : T,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_mouth_position.invoke_obj_obj(
    self.0,
    mouth_position.as_point().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_mouth_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_right_eye_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setRightEyePosition", b"(Landroid/graphics/Point;)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setRightEyePosition(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] Face_Builder::set_right_eye_position(
  self : Face_Builder,
  right_eye_position : T,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_right_eye_position.invoke_obj_obj(
    self.0,
    right_eye_position.as_point().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_right_eye_position_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_face_builder__set_score : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/Face$Builder", b"setScore", b"(I)Landroid/hardware/camera2/params/Face$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/Face.Builder#setScore(int)>
pub fn Face_Builder::set_score(
  self : Face_Builder,
  score : Int32,
) -> Face_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_face_builder__set_score.invoke_obj_i32(self.0, score)
  match value {
    None => {
      @JniRuntime.abort_null()
      Face_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Face_Builder::from_jobject(obj)
  }
}

///|
pub fn Face_Builder::set_score_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Face_Builder::cast(obj : T) -> Face_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
