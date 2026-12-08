///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure>
/// java: android.graphics.PathMeasure
pub struct PathMeasure(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PathMeasure with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PathMeasure with fn from_jobject(obj) {
  PathMeasure(obj)
}

///|
pub impl @JniRuntime.JavaObject for PathMeasure with fn static_class_name() {
  Some(b"android/graphics/PathMeasure")
}

///|
pub impl Eq for PathMeasure with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PathMeasure with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PathMeasure with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PathMeasure with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PathMeasure with Eq::{equal, not_equal}

///|
pub extend PathMeasure with Hash::{hash_combine, hash}

///|
pub extend PathMeasure with Show::{output, to_string}

///|
pub impl @debug.Debug for PathMeasure with fn to_repr(self) {
  @debug.Repr::opaque_("PathMeasure", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PathMeasure with @debug.Debug::{to_repr}

///|
pub(open) trait IsPathMeasure {
  fn as_path_measure(Self) -> PathMeasure
}

///|
pub impl IsPathMeasure for PathMeasure with fn as_path_measure(self) {
  self
}

///|
pub extend PathMeasure with IsPathMeasure::{as_path_measure}

///|
pub impl @JavaLang.IsObject for PathMeasure with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PathMeasure with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#POSITION_MATRIX_FLAG>
pub const PathMeasure_POSITION_MATRIX_FLAG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#TANGENT_MATRIX_FLAG>
pub const PathMeasure_TANGENT_MATRIX_FLAG : Int32 = 2

///|
let m_path_measure__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#finalize()>
pub fn PathMeasure::finalize(
  self : PathMeasure,
) -> Unit raise @JniRuntime.JniError {
  m_path_measure__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_path_measure__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"getMatrix", b"(FLandroid/graphics/Matrix;I)Z",
  false,
)

///|
/// Pins distance to 0 <= distance <= getLength(), and then computes the corresponding matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#getMatrix(float,%20android.graphics.Matrix,%20int)>
pub fn[T : IsMatrix] PathMeasure::get_matrix(
  self : PathMeasure,
  distance : Float,
  matrix : T,
  flags : Int32,
) -> Bool {
  let args = m_path_measure__get_matrix.borrow_args(3)
  args.set_f32(0, distance)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_path_measure__get_matrix.invoke_bool(self.0, args)
  m_path_measure__get_matrix.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_path_measure__get_pos_tan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"getPosTan", b"(F[F[F)Z", false,
)

///|
/// Pins distance to 0 <= distance <= getLength(), and then computes the corresponding position and tangent.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#getPosTan(float,%20float[],%20float[])>
pub fn PathMeasure::get_pos_tan(
  self : PathMeasure,
  distance : Float,
  pos : @JniRuntime.JFloatArray,
  tan : @JniRuntime.JFloatArray,
) -> Bool {
  let args = m_path_measure__get_pos_tan.borrow_args(3)
  args.set_f32(0, distance)
  let held1 = pos.as_jobject()
  args.set_obj(1, held1)
  let held2 = tan.as_jobject()
  args.set_obj(2, held2)
  let value = m_path_measure__get_pos_tan.invoke_bool(self.0, args)
  m_path_measure__get_pos_tan.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_path_measure__get_segment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"getSegment", b"(FFLandroid/graphics/Path;Z)Z",
  false,
)

///|
/// Given a start and stop distance, return in dst the intervening segment(s).
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#getSegment(float,%20float,%20android.graphics.Path,%20boolean)>
pub fn[T : IsPath] PathMeasure::get_segment(
  self : PathMeasure,
  start_d : Float,
  stop_d : Float,
  dst : T,
  start_with_move_to : Bool,
) -> Bool {
  let args = m_path_measure__get_segment.borrow_args(4)
  args.set_f32(0, start_d)
  args.set_f32(1, stop_d)
  let held2 = dst.as_path().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, start_with_move_to)
  let value = m_path_measure__get_segment.invoke_bool(self.0, args)
  m_path_measure__get_segment.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_path_measure__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"isClosed", b"()Z", false,
)

///|
/// Return true if the current contour is closed()
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#isClosed()>
pub fn PathMeasure::is_closed(self : PathMeasure) -> Bool {
  let value = m_path_measure__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_path_measure__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"getLength", b"()F", false,
)

///|
/// Return the total length of the current contour, or 0 if no path is associated with this measure object.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#getLength()>
pub fn PathMeasure::length(self : PathMeasure) -> Float {
  let value = m_path_measure__length.invoke_f32_0(self.0)
  value
}

///|
let m_path_measure__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"<init>", b"()V", false,
)

///|
/// Create an empty PathMeasure object.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#PathMeasure()>
pub fn PathMeasure::new() -> PathMeasure {
  let made = m_path_measure__new.invoke_new_0()
  match made {
    Some(obj) => PathMeasure::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathMeasure::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_measure__new_path_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"<init>", b"(Landroid/graphics/Path;Z)V", false,
)

///|
/// Create a PathMeasure object associated with the specified path object (already created and specified).
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#PathMeasure(android.graphics.Path,%20boolean)>
pub fn[T : IsPath] PathMeasure::new_path_bool(
  path : T,
  force_closed : Bool,
) -> PathMeasure {
  let args = m_path_measure__new_path_bool.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, force_closed)
  let made = m_path_measure__new_path_bool.invoke_new(args)
  m_path_measure__new_path_bool.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PathMeasure::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PathMeasure::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_path_measure__next_contour : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"nextContour", b"()Z", false,
)

///|
/// Move to the next contour in the path.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#nextContour()>
pub fn PathMeasure::next_contour(self : PathMeasure) -> Bool {
  let value = m_path_measure__next_contour.invoke_bool_0(self.0)
  value
}

///|
let m_path_measure__set_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PathMeasure", b"setPath", b"(Landroid/graphics/Path;Z)V", false,
)

///|
/// Assign a new path, or null to have none.
/// Docs: <https://developer.android.com/reference/android/graphics/PathMeasure#setPath(android.graphics.Path,%20boolean)>
pub fn[T : IsPath] PathMeasure::set_path(
  self : PathMeasure,
  path : T,
  force_closed : Bool,
) -> Unit {
  let args = m_path_measure__set_path.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, force_closed)
  m_path_measure__set_path.invoke_void(self.0, args)
  m_path_measure__set_path.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] PathMeasure::cast(obj : T) -> PathMeasure? {
  @JniRuntime.cast(obj.as_jobject())
}
