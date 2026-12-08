///|
/// A camera instance can be used to compute 3D transformations and generate a matrix that can be applied, for instance, on a `Canvas`.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera>
/// java: android.graphics.Camera
pub struct Camera(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Camera with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Camera with fn from_jobject(obj) {
  Camera(obj)
}

///|
pub impl @JniRuntime.JavaObject for Camera with fn static_class_name() {
  Some(b"android/graphics/Camera")
}

///|
pub impl Eq for Camera with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Camera with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Camera with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Camera with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Camera with Eq::{equal, not_equal}

///|
pub extend Camera with Hash::{hash_combine, hash}

///|
pub extend Camera with Show::{output, to_string}

///|
pub impl @debug.Debug for Camera with fn to_repr(self) {
  @debug.Repr::opaque_("Camera", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Camera with @debug.Debug::{to_repr}

///|
pub(open) trait IsCamera {
  fn as_camera(Self) -> Camera
}

///|
pub impl IsCamera for Camera with fn as_camera(self) {
  self
}

///|
pub extend Camera with IsCamera::{as_camera}

///|
pub impl @JavaLang.IsObject for Camera with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Camera with @JavaLang.IsObject::{as_object}

///|
let m_camera__apply_to_canvas : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"applyToCanvas", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Computes the matrix corresponding to the current transformation and applies it to the specified Canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#applyToCanvas(android.graphics.Canvas)>
pub fn[T : IsCanvas] Camera::apply_to_canvas(self : Camera, canvas : T) -> Unit {
  m_camera__apply_to_canvas.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_camera__dot_with_normal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"dotWithNormal", b"(FFF)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#dotWithNormal(float,%20float,%20float)>
pub fn Camera::dot_with_normal(
  self : Camera,
  dx : Float,
  dy : Float,
  dz : Float,
) -> Float {
  let args = m_camera__dot_with_normal.borrow_args(3)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  args.set_f32(2, dz)
  let value = m_camera__dot_with_normal.invoke_f32(self.0, args)
  m_camera__dot_with_normal.release_args()
  value
}

///|
let m_camera__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#finalize()>
pub fn Camera::finalize(self : Camera) -> Unit raise @JniRuntime.JniError {
  m_camera__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_camera__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"getMatrix", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Computes the matrix corresponding to the current transformation and copies it to the supplied matrix object.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#getMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Camera::get_matrix(self : Camera, matrix : T) -> Unit {
  m_camera__get_matrix.invoke_void_obj(self.0, matrix.as_matrix().as_jobject())
}

///|
let m_camera__location_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"getLocationX", b"()F", false,
)

///|
/// Gets the x location of the camera.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#getLocationX()>
pub fn Camera::location_x(self : Camera) -> Float {
  let value = m_camera__location_x.invoke_f32_0(self.0)
  value
}

///|
let m_camera__location_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"getLocationY", b"()F", false,
)

///|
/// Gets the y location of the camera.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#getLocationY()>
pub fn Camera::location_y(self : Camera) -> Float {
  let value = m_camera__location_y.invoke_f32_0(self.0)
  value
}

///|
let m_camera__location_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"getLocationZ", b"()F", false,
)

///|
/// Gets the z location of the camera.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#getLocationZ()>
pub fn Camera::location_z(self : Camera) -> Float {
  let value = m_camera__location_z.invoke_f32_0(self.0)
  value
}

///|
let m_camera__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"<init>", b"()V", false,
)

///|
/// Creates a new camera, with empty transformations.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#Camera()>
pub fn Camera::new() -> Camera {
  let made = m_camera__new.invoke_new_0()
  match made {
    Some(obj) => Camera::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Camera::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_camera__restore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"restore", b"()V", false,
)

///|
/// Restores the saved state, if any.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#restore()>
pub fn Camera::restore(self : Camera) -> Unit {
  m_camera__restore.invoke_void_0(self.0)
}

///|
let m_camera__rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"rotate", b"(FFF)V", false,
)

///|
/// Applies a rotation transform around all three axis.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#rotate(float,%20float,%20float)>
pub fn Camera::rotate(self : Camera, x : Float, y : Float, z : Float) -> Unit {
  let args = m_camera__rotate.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  m_camera__rotate.invoke_void(self.0, args)
  m_camera__rotate.release_args()
}

///|
let m_camera__rotate_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"rotateX", b"(F)V", false,
)

///|
/// Applies a rotation transform around the X axis.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#rotateX(float)>
pub fn Camera::rotate_x(self : Camera, deg : Float) -> Unit {
  m_camera__rotate_x.invoke_void_f32(self.0, deg)
}

///|
let m_camera__rotate_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"rotateY", b"(F)V", false,
)

///|
/// Applies a rotation transform around the Y axis.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#rotateY(float)>
pub fn Camera::rotate_y(self : Camera, deg : Float) -> Unit {
  m_camera__rotate_y.invoke_void_f32(self.0, deg)
}

///|
let m_camera__rotate_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"rotateZ", b"(F)V", false,
)

///|
/// Applies a rotation transform around the Z axis.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#rotateZ(float)>
pub fn Camera::rotate_z(self : Camera, deg : Float) -> Unit {
  m_camera__rotate_z.invoke_void_f32(self.0, deg)
}

///|
let m_camera__save : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"save", b"()V", false,
)

///|
/// Saves the camera state.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#save()>
pub fn Camera::save(self : Camera) -> Unit {
  m_camera__save.invoke_void_0(self.0)
}

///|
let m_camera__set_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"setLocation", b"(FFF)V", false,
)

///|
/// Sets the location of the camera.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#setLocation(float,%20float,%20float)>
pub fn Camera::set_location(
  self : Camera,
  x : Float,
  y : Float,
  z : Float,
) -> Unit {
  let args = m_camera__set_location.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  m_camera__set_location.invoke_void(self.0, args)
  m_camera__set_location.release_args()
}

///|
let m_camera__translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Camera", b"translate", b"(FFF)V", false,
)

///|
/// Applies a translation transform on all three axis.
/// Docs: <https://developer.android.com/reference/android/graphics/Camera#translate(float,%20float,%20float)>
pub fn Camera::translate(
  self : Camera,
  x : Float,
  y : Float,
  z : Float,
) -> Unit {
  let args = m_camera__translate.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  m_camera__translate.invoke_void(self.0, args)
  m_camera__translate.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] Camera::cast(obj : T) -> Camera? {
  @JniRuntime.cast(obj.as_jobject())
}
