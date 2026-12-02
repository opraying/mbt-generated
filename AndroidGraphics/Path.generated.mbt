/// The Path class encapsulates compound (multiple contour) geometric paths consisting of straight line segments, quadratic curves, and cubic curves.
/// Docs: <https://developer.android.com/reference/android/graphics/Path>
/// java: android.graphics.Path
pub struct Path(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Path with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Path with from_jobject(obj) {
  Path(obj)
}

pub impl @JniRuntime.JavaObject for Path with static_class_name() {
  Some(b"android/graphics/Path")
}

pub impl Eq for Path with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Path with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Path with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Path with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Path with Eq::{equal, not_equal}

pub extend Path with Hash::{hash_combine, hash}

pub extend Path with Show::{output, to_string}

pub impl @debug.Debug for Path with to_repr(self) {
  @debug.Repr::opaque_("Path", @debug.Repr::literal(self.0.to_string()))
}

pub extend Path with @debug.Debug::{to_repr}

pub(open) trait IsPath {
  as_path(Self) -> Path
}

pub impl IsPath for Path with as_path(self) {
  self
}

pub extend Path with IsPath::{as_path}

pub impl @JavaLang.IsObject for Path with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Path with @JavaLang.IsObject::{as_object}

let m_path__add_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addArc", b"(Landroid/graphics/RectF;FF)V", false)
/// Add the specified arc to the path as a new contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addArc(android.graphics.RectF,%20float,%20float)>
pub fn[T : IsRectF] Path::add_arc(self : Path, oval : T, start_angle : Float, sweep_angle : Float) -> Unit {
  let args = m_path__add_arc.borrow_args(3)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_angle)
  args.set_f32(2, sweep_angle)
  m_path__add_arc.invoke_void(self.0, args)
  m_path__add_arc.release_args()
  @JniRuntime.keepalive(held0)
}

let m_path__add_arc_float_float_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addArc", b"(FFFFFF)V", false)
/// Add the specified arc to the path as a new contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addArc(float,%20float,%20float,%20float,%20float,%20float)>
pub fn Path::add_arc_float_float_float_float_float_float(self : Path, left : Float, top : Float, right : Float, bottom : Float, start_angle : Float, sweep_angle : Float) -> Unit {
  let args = m_path__add_arc_float_float_float_float_float_float.borrow_args(6)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_f32(4, start_angle)
  args.set_f32(5, sweep_angle)
  m_path__add_arc_float_float_float_float_float_float.invoke_void(self.0, args)
  m_path__add_arc_float_float_float_float_float_float.release_args()
}

let m_path__add_circle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addCircle", b"(FFFLandroid/graphics/Path$Direction;)V", false)
/// Add a closed circle contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addCircle(float,%20float,%20float,%20android.graphics.Path.Direction)>
pub fn[T : IsPath_Direction] Path::add_circle(self : Path, x : Float, y : Float, radius : Float, dir : T) -> Unit {
  let args = m_path__add_circle.borrow_args(4)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, radius)
  let held3 = dir.as_path_direction().as_jobject()
  args.set_obj(3, held3)
  m_path__add_circle.invoke_void(self.0, args)
  m_path__add_circle.release_args()
  @JniRuntime.keepalive(held3)
}

let m_path__add_oval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addOval", b"(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V", false)
/// Add a closed oval contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addOval(android.graphics.RectF,%20android.graphics.Path.Direction)>
pub fn[T0 : IsRectF, T1 : IsPath_Direction] Path::add_oval(self : Path, oval : T0, dir : T1) -> Unit {
  let args = m_path__add_oval.borrow_args(2)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = dir.as_path_direction().as_jobject()
  args.set_obj(1, held1)
  m_path__add_oval.invoke_void(self.0, args)
  m_path__add_oval.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_path__add_oval_float_float_float_float_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addOval", b"(FFFFLandroid/graphics/Path$Direction;)V", false)
/// Add a closed oval contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addOval(float,%20float,%20float,%20float,%20android.graphics.Path.Direction)>
pub fn[T : IsPath_Direction] Path::add_oval_float_float_float_float_direction(self : Path, left : Float, top : Float, right : Float, bottom : Float, dir : T) -> Unit {
  let args = m_path__add_oval_float_float_float_float_direction.borrow_args(5)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = dir.as_path_direction().as_jobject()
  args.set_obj(4, held4)
  m_path__add_oval_float_float_float_float_direction.invoke_void(self.0, args)
  m_path__add_oval_float_float_float_float_direction.release_args()
  @JniRuntime.keepalive(held4)
}

let m_path__add_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addPath", b"(Landroid/graphics/Path;)V", false)
/// Add a copy of src to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addPath(android.graphics.Path)>
pub fn[T : IsPath] Path::add_path(self : Path, src : T) -> Unit {
  m_path__add_path.invoke_void_obj(self.0, src.as_path().as_jobject())
}

let m_path__add_path_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addPath", b"(Landroid/graphics/Path;FF)V", false)
/// Add a copy of src to the path, offset by (dx,dy)
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addPath(android.graphics.Path,%20float,%20float)>
pub fn[T : IsPath] Path::add_path_float_float(self : Path, src : T, dx : Float, dy : Float) -> Unit {
  let args = m_path__add_path_float_float.borrow_args(3)
  let held0 = src.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, dx)
  args.set_f32(2, dy)
  m_path__add_path_float_float.invoke_void(self.0, args)
  m_path__add_path_float_float.release_args()
  @JniRuntime.keepalive(held0)
}

let m_path__add_path_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addPath", b"(Landroid/graphics/Path;Landroid/graphics/Matrix;)V", false)
/// Add a copy of src to the path, transformed by matrix
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addPath(android.graphics.Path,%20android.graphics.Matrix)>
pub fn[T0 : IsPath, T1 : IsMatrix] Path::add_path_matrix(self : Path, src : T0, matrix : T1) -> Unit {
  let args = m_path__add_path_matrix.borrow_args(2)
  let held0 = src.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  m_path__add_path_matrix.invoke_void(self.0, args)
  m_path__add_path_matrix.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_path__add_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRect", b"(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V", false)
/// Add a closed rectangle contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRect(android.graphics.RectF,%20android.graphics.Path.Direction)>
pub fn[T0 : IsRectF, T1 : IsPath_Direction] Path::add_rect(self : Path, rect : T0, dir : T1) -> Unit {
  let args = m_path__add_rect.borrow_args(2)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = dir.as_path_direction().as_jobject()
  args.set_obj(1, held1)
  m_path__add_rect.invoke_void(self.0, args)
  m_path__add_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_path__add_rect_float_float_float_float_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRect", b"(FFFFLandroid/graphics/Path$Direction;)V", false)
/// Add a closed rectangle contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRect(float,%20float,%20float,%20float,%20android.graphics.Path.Direction)>
pub fn[T : IsPath_Direction] Path::add_rect_float_float_float_float_direction(self : Path, left : Float, top : Float, right : Float, bottom : Float, dir : T) -> Unit {
  let args = m_path__add_rect_float_float_float_float_direction.borrow_args(5)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = dir.as_path_direction().as_jobject()
  args.set_obj(4, held4)
  m_path__add_rect_float_float_float_float_direction.invoke_void(self.0, args)
  m_path__add_rect_float_float_float_float_direction.release_args()
  @JniRuntime.keepalive(held4)
}

let m_path__add_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRoundRect", b"(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V", false)
/// Add a closed round-rectangle contour to the path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRoundRect(android.graphics.RectF,%20float[],%20android.graphics.Path.Direction)>
pub fn[T0 : IsRectF, T2 : IsPath_Direction] Path::add_round_rect(self : Path, rect : T0, radii : @JniRuntime.JFloatArray, dir : T2) -> Unit {
  let args = m_path__add_round_rect.borrow_args(3)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = radii.as_jobject()
  args.set_obj(1, held1)
  let held2 = dir.as_path_direction().as_jobject()
  args.set_obj(2, held2)
  m_path__add_round_rect.invoke_void(self.0, args)
  m_path__add_round_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

let m_path__add_round_rect_float_float_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRoundRect", b"(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V", false)
/// Add a closed round-rectangle contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRoundRect(android.graphics.RectF,%20float,%20float,%20android.graphics.Path.Direction)>
pub fn[T0 : IsRectF, T3 : IsPath_Direction] Path::add_round_rect_float_float_direction(self : Path, rect : T0, rx : Float, ry : Float, dir : T3) -> Unit {
  let args = m_path__add_round_rect_float_float_direction.borrow_args(4)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, rx)
  args.set_f32(2, ry)
  let held3 = dir.as_path_direction().as_jobject()
  args.set_obj(3, held3)
  m_path__add_round_rect_float_float_direction.invoke_void(self.0, args)
  m_path__add_round_rect_float_float_direction.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

let m_path__add_round_rect_float_float_float_float_array_float_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRoundRect", b"(FFFF[FLandroid/graphics/Path$Direction;)V", false)
/// Add a closed round-rectangle contour to the path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRoundRect(float,%20float,%20float,%20float,%20float[],%20android.graphics.Path.Direction)>
pub fn[T : IsPath_Direction] Path::add_round_rect_float_float_float_float_array_float_direction(self : Path, left : Float, top : Float, right : Float, bottom : Float, radii : @JniRuntime.JFloatArray, dir : T) -> Unit {
  let args = m_path__add_round_rect_float_float_float_float_array_float_direction.borrow_args(6)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = radii.as_jobject()
  args.set_obj(4, held4)
  let held5 = dir.as_path_direction().as_jobject()
  args.set_obj(5, held5)
  m_path__add_round_rect_float_float_float_float_array_float_direction.invoke_void(self.0, args)
  m_path__add_round_rect_float_float_float_float_array_float_direction.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

let m_path__add_round_rect_float_float_float_float_float_float_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"addRoundRect", b"(FFFFFFLandroid/graphics/Path$Direction;)V", false)
/// Add a closed round-rectangle contour to the path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#addRoundRect(float,%20float,%20float,%20float,%20float,%20float,%20android.graphics.Path.Direction)>
pub fn[T : IsPath_Direction] Path::add_round_rect_float_float_float_float_float_float_direction(self : Path, left : Float, top : Float, right : Float, bottom : Float, rx : Float, ry : Float, dir : T) -> Unit {
  let args = m_path__add_round_rect_float_float_float_float_float_float_direction.borrow_args(7)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_f32(4, rx)
  args.set_f32(5, ry)
  let held6 = dir.as_path_direction().as_jobject()
  args.set_obj(6, held6)
  m_path__add_round_rect_float_float_float_float_float_float_direction.invoke_void(self.0, args)
  m_path__add_round_rect_float_float_float_float_float_float_direction.release_args()
  @JniRuntime.keepalive(held6)
}

let m_path__approximate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"approximate", b"(F)[F", false)
/// Approximate the Path with a series of line segments.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#approximate(float)>
pub fn Path::approximate(self : Path, acceptable_error : Float) -> @JniRuntime.JFloatArray {
  let args = m_path__approximate.borrow_args(1)
  args.set_f32(0, acceptable_error)
  let value = m_path__approximate.invoke_obj(self.0, args)
  m_path__approximate.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

let m_path__arc_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"arcTo", b"(Landroid/graphics/RectF;FF)V", false)
/// Append the specified arc to the path as a new contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#arcTo(android.graphics.RectF,%20float,%20float)>
pub fn[T : IsRectF] Path::arc_to(self : Path, oval : T, start_angle : Float, sweep_angle : Float) -> Unit {
  let args = m_path__arc_to.borrow_args(3)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_angle)
  args.set_f32(2, sweep_angle)
  m_path__arc_to.invoke_void(self.0, args)
  m_path__arc_to.release_args()
  @JniRuntime.keepalive(held0)
}

let m_path__arc_to_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"arcTo", b"(Landroid/graphics/RectF;FFZ)V", false)
/// Append the specified arc to the path as a new contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#arcTo(android.graphics.RectF,%20float,%20float,%20boolean)>
pub fn[T : IsRectF] Path::arc_to_bool(self : Path, oval : T, start_angle : Float, sweep_angle : Float, force_move_to : Bool) -> Unit {
  let args = m_path__arc_to_bool.borrow_args(4)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_angle)
  args.set_f32(2, sweep_angle)
  args.set_bool(3, force_move_to)
  m_path__arc_to_bool.invoke_void(self.0, args)
  m_path__arc_to_bool.release_args()
  @JniRuntime.keepalive(held0)
}

let m_path__arc_to_float_float_float_float_float_float_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"arcTo", b"(FFFFFFZ)V", false)
/// Append the specified arc to the path as a new contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#arcTo(float,%20float,%20float,%20float,%20float,%20float,%20boolean)>
pub fn Path::arc_to_float_float_float_float_float_float_bool(self : Path, left : Float, top : Float, right : Float, bottom : Float, start_angle : Float, sweep_angle : Float, force_move_to : Bool) -> Unit {
  let args = m_path__arc_to_float_float_float_float_float_float_bool.borrow_args(7)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_f32(4, start_angle)
  args.set_f32(5, sweep_angle)
  args.set_bool(6, force_move_to)
  m_path__arc_to_float_float_float_float_float_float_bool.invoke_void(self.0, args)
  m_path__arc_to_float_float_float_float_float_float_bool.release_args()
}

let m_path__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"close", b"()V", false)
/// Close the current contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#close()>
pub fn Path::close(self : Path) -> Unit {
  m_path__close.invoke_void_0(self.0)
}

let m_path__compute_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"computeBounds", b"(Landroid/graphics/RectF;Z)V", false)
/// Compute the bounds of the control points of the path, and write the answer into bounds.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#computeBounds(android.graphics.RectF,%20boolean)>
pub fn[T : IsRectF] Path::compute_bounds(self : Path, bounds : T, exact : Bool) -> Unit {
  let args = m_path__compute_bounds.borrow_args(2)
  let held0 = bounds.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, exact)
  m_path__compute_bounds.invoke_void(self.0, args)
  m_path__compute_bounds.release_args()
  @JniRuntime.keepalive(held0)
}

let m_path__conic_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"conicTo", b"(FFFFF)V", false)
/// Add a quadratic bezier from the last point, approaching control point (x1,y1), and ending at (x2,y2), weighted by weight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#conicTo(float,%20float,%20float,%20float,%20float)>
pub fn Path::conic_to(self : Path, x1 : Float, y1 : Float, x2 : Float, y2 : Float, weight : Float) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_path__conic_to.borrow_args(5)
  args.set_f32(0, x1)
  args.set_f32(1, y1)
  args.set_f32(2, x2)
  args.set_f32(3, y2)
  args.set_f32(4, weight)
  m_path__conic_to.invoke_void(self.0, args)
  m_path__conic_to.release_args()
}
pub fn Path::conic_to_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__cubic_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"cubicTo", b"(FFFFFF)V", false)
/// Add a cubic bezier from the last point, approaching control points (x1,y1) and (x2,y2), and ending at (x3,y3).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#cubicTo(float,%20float,%20float,%20float,%20float,%20float)>
pub fn Path::cubic_to(self : Path, x1 : Float, y1 : Float, x2 : Float, y2 : Float, x3 : Float, y3 : Float) -> Unit {
  let args = m_path__cubic_to.borrow_args(6)
  args.set_f32(0, x1)
  args.set_f32(1, y1)
  args.set_f32(2, x2)
  args.set_f32(3, y2)
  args.set_f32(4, x3)
  args.set_f32(5, y3)
  m_path__cubic_to.invoke_void(self.0, args)
  m_path__cubic_to.release_args()
}

let m_path__fill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"getFillType", b"()Landroid/graphics/Path$FillType;", false)
/// Return the path's fill type.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#getFillType()>
pub fn Path::fill_type(self : Path) -> Path_FillType {
  let value = m_path__fill_type.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Path_FillType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Path_FillType::from_jobject(obj)
  }
}

let m_path__generation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"getGenerationId", b"()I", false)
/// Returns the generation ID of this path.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#getGenerationId()>
pub fn Path::generation_id(self : Path) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path__generation_id.invoke_i32_0(self.0)
  value
}
pub fn Path::generation_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__inc_reserve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"incReserve", b"(I)V", false)
/// Hint to the path to prepare for adding more points.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#incReserve(int)>
pub fn Path::inc_reserve(self : Path, extra_pt_count : Int) -> Unit {
  m_path__inc_reserve.invoke_void_i32(self.0, extra_pt_count)
}

let m_path__interpolate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"interpolate", b"(Landroid/graphics/Path;FLandroid/graphics/Path;)Z", false)
/// This method will linearly interpolate from this path to otherPath given the interpolation parameter t, returning the result in interpolatedPath.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#interpolate(android.graphics.Path,%20float,%20android.graphics.Path)>
pub fn[T0 : IsPath, T2 : IsPath] Path::interpolate(self : Path, other_path : T0, t : Float, interpolated_path : T2) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_path__interpolate.borrow_args(3)
  let held0 = other_path.as_path().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, t)
  let held2 = interpolated_path.as_path().as_jobject()
  args.set_obj(2, held2)
  let value = m_path__interpolate.invoke_bool(self.0, args)
  m_path__interpolate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}
pub fn Path::interpolate_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__is_convex : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"isConvex", b"()Z", false)
/// Returns the path's convexity, as defined by the content of the path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#isConvex()>
pub fn Path::is_convex(self : Path) -> Bool {
  let value = m_path__is_convex.invoke_bool_0(self.0)
  value
}

let m_path__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"isEmpty", b"()Z", false)
/// Returns true if the path is empty (contains no lines or curves)
/// Docs: <https://developer.android.com/reference/android/graphics/Path#isEmpty()>
pub fn Path::is_empty(self : Path) -> Bool {
  let value = m_path__is_empty.invoke_bool_0(self.0)
  value
}

let m_path__is_interpolatable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"isInterpolatable", b"(Landroid/graphics/Path;)Z", false)
/// Two paths can be interpolated, by calling `#interpolate(Path, float, Path)`, if they have exactly the same structure.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#isInterpolatable(android.graphics.Path)>
pub fn[T : IsPath] Path::is_interpolatable(self : Path, other_path : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path__is_interpolatable.invoke_bool_obj(self.0, other_path.as_path().as_jobject())
  value
}
pub fn Path::is_interpolatable_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__is_inverse_fill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"isInverseFillType", b"()Z", false)
/// Returns true if the filltype is one of the INVERSE variants
/// Docs: <https://developer.android.com/reference/android/graphics/Path#isInverseFillType()>
pub fn Path::is_inverse_fill_type(self : Path) -> Bool {
  let value = m_path__is_inverse_fill_type.invoke_bool_0(self.0)
  value
}

let m_path__is_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"isRect", b"(Landroid/graphics/RectF;)Z", false)
/// Returns true if the path specifies a rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#isRect(android.graphics.RectF)>
pub fn[T : IsRectF] Path::is_rect(self : Path, rect : T?) -> Bool {
  let held0 = match rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  let value = m_path__is_rect.invoke_bool_obj(self.0, held0)
  value
}

let m_path__line_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"lineTo", b"(FF)V", false)
/// Add a line from the last point to the specified point (x,y).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#lineTo(float,%20float)>
pub fn Path::line_to(self : Path, x : Float, y : Float) -> Unit {
  let args = m_path__line_to.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  m_path__line_to.invoke_void(self.0, args)
  m_path__line_to.release_args()
}

let m_path__move_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"moveTo", b"(FF)V", false)
/// Set the beginning of the next contour to the point (x,y).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#moveTo(float,%20float)>
pub fn Path::move_to(self : Path, x : Float, y : Float) -> Unit {
  let args = m_path__move_to.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  m_path__move_to.invoke_void(self.0, args)
  m_path__move_to.release_args()
}

let m_path__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"<init>", b"()V", false)
/// Create an empty path
/// Docs: <https://developer.android.com/reference/android/graphics/Path#Path()>
pub fn Path::new() -> Path {
  let made = m_path__new.invoke_new_0()
  match made {
    Some(obj) => Path::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_path__new_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"<init>", b"(Landroid/graphics/Path;)V", false)
/// Create a new path, copying the contents from the src path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#Path(android.graphics.Path)>
pub fn[T : IsPath] Path::new_path(src : T?) -> Path {
  let held0 = match src {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_path().as_jobject()
  }
  let made = m_path__new_path.invoke_new_obj(held0)
  match made {
    Some(obj) => Path::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Path::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_path__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"offset", b"(FF)V", false)
/// Offset the path by (dx,dy)
/// Docs: <https://developer.android.com/reference/android/graphics/Path#offset(float,%20float)>
pub fn Path::offset(self : Path, dx : Float, dy : Float) -> Unit {
  let args = m_path__offset.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  m_path__offset.invoke_void(self.0, args)
  m_path__offset.release_args()
}

let m_path__offset_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"offset", b"(FFLandroid/graphics/Path;)V", false)
/// Offset the path by (dx,dy)
/// Docs: <https://developer.android.com/reference/android/graphics/Path#offset(float,%20float,%20android.graphics.Path)>
pub fn[T : IsPath] Path::offset_path(self : Path, dx : Float, dy : Float, dst : T?) -> Unit {
  let args = m_path__offset_path.borrow_args(3)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  let held2 = match dst {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_path().as_jobject()
  }
  args.set_obj(2, held2)
  m_path__offset_path.invoke_void(self.0, args)
  m_path__offset_path.release_args()
  @JniRuntime.keepalive(held2)
}

let m_path__op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"op", b"(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z", false)
/// Set this path to the result of applying the Op to this path and the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#op(android.graphics.Path,%20android.graphics.Path.Op)>
pub fn[T0 : IsPath, T1 : IsPath_Op] Path::op(self : Path, path : T0, op : T1) -> Bool {
  let args = m_path__op.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_path_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_path__op.invoke_bool(self.0, args)
  m_path__op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_path__op_path_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"op", b"(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z", false)
/// Set this path to the result of applying the Op to the two specified paths.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#op(android.graphics.Path,%20android.graphics.Path,%20android.graphics.Path.Op)>
pub fn[T0 : IsPath, T1 : IsPath, T2 : IsPath_Op] Path::op_path_op(self : Path, path1 : T0, path2 : T1, op : T2) -> Bool {
  let args = m_path__op_path_op.borrow_args(3)
  let held0 = path1.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = path2.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = op.as_path_op().as_jobject()
  args.set_obj(2, held2)
  let value = m_path__op_path_op.invoke_bool(self.0, args)
  m_path__op_path_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_path__path_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"getPathIterator", b"()Landroid/graphics/PathIterator;", false)
/// Returns an iterator over the segments of this path.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#getPathIterator()>
pub fn Path::path_iterator(self : Path) -> PathIterator raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path__path_iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PathIterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PathIterator::from_jobject(obj)
  }
}
pub fn Path::path_iterator_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__quad_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"quadTo", b"(FFFF)V", false)
/// Add a quadratic bezier from the last point, approaching control point (x1,y1), and ending at (x2,y2).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#quadTo(float,%20float,%20float,%20float)>
pub fn Path::quad_to(self : Path, x1 : Float, y1 : Float, x2 : Float, y2 : Float) -> Unit {
  let args = m_path__quad_to.borrow_args(4)
  args.set_f32(0, x1)
  args.set_f32(1, y1)
  args.set_f32(2, x2)
  args.set_f32(3, y2)
  m_path__quad_to.invoke_void(self.0, args)
  m_path__quad_to.release_args()
}

let m_path__r_conic_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rConicTo", b"(FFFFF)V", false)
/// Same as conicTo, but the coordinates are considered relative to the last point on this contour.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rConicTo(float,%20float,%20float,%20float,%20float)>
pub fn Path::r_conic_to(self : Path, dx1 : Float, dy1 : Float, dx2 : Float, dy2 : Float, weight : Float) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_path__r_conic_to.borrow_args(5)
  args.set_f32(0, dx1)
  args.set_f32(1, dy1)
  args.set_f32(2, dx2)
  args.set_f32(3, dy2)
  args.set_f32(4, weight)
  m_path__r_conic_to.invoke_void(self.0, args)
  m_path__r_conic_to.release_args()
}
pub fn Path::r_conic_to_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path__r_cubic_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rCubicTo", b"(FFFFFF)V", false)
/// Same as cubicTo, but the coordinates are considered relative to the current point on this contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rCubicTo(float,%20float,%20float,%20float,%20float,%20float)>
pub fn Path::r_cubic_to(self : Path, x1 : Float, y1 : Float, x2 : Float, y2 : Float, x3 : Float, y3 : Float) -> Unit {
  let args = m_path__r_cubic_to.borrow_args(6)
  args.set_f32(0, x1)
  args.set_f32(1, y1)
  args.set_f32(2, x2)
  args.set_f32(3, y2)
  args.set_f32(4, x3)
  args.set_f32(5, y3)
  m_path__r_cubic_to.invoke_void(self.0, args)
  m_path__r_cubic_to.release_args()
}

let m_path__r_line_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rLineTo", b"(FF)V", false)
/// Same as lineTo, but the coordinates are considered relative to the last point on this contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rLineTo(float,%20float)>
pub fn Path::r_line_to(self : Path, dx : Float, dy : Float) -> Unit {
  let args = m_path__r_line_to.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  m_path__r_line_to.invoke_void(self.0, args)
  m_path__r_line_to.release_args()
}

let m_path__r_move_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rMoveTo", b"(FF)V", false)
/// Set the beginning of the next contour relative to the last point on the previous contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rMoveTo(float,%20float)>
pub fn Path::r_move_to(self : Path, dx : Float, dy : Float) -> Unit {
  let args = m_path__r_move_to.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  m_path__r_move_to.invoke_void(self.0, args)
  m_path__r_move_to.release_args()
}

let m_path__r_quad_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rQuadTo", b"(FFFF)V", false)
/// Same as quadTo, but the coordinates are considered relative to the last point on this contour.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rQuadTo(float,%20float,%20float,%20float)>
pub fn Path::r_quad_to(self : Path, dx1 : Float, dy1 : Float, dx2 : Float, dy2 : Float) -> Unit {
  let args = m_path__r_quad_to.borrow_args(4)
  args.set_f32(0, dx1)
  args.set_f32(1, dy1)
  args.set_f32(2, dx2)
  args.set_f32(3, dy2)
  m_path__r_quad_to.invoke_void(self.0, args)
  m_path__r_quad_to.release_args()
}

let m_path__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"reset", b"()V", false)
/// Clear any lines and curves from the path, making it empty.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#reset()>
pub fn Path::reset(self : Path) -> Unit {
  m_path__reset.invoke_void_0(self.0)
}

let m_path__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"rewind", b"()V", false)
/// Rewinds the path: clears any lines and curves from the path but keeps the internal data structure for faster reuse.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#rewind()>
pub fn Path::rewind(self : Path) -> Unit {
  m_path__rewind.invoke_void_0(self.0)
}

let m_path__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"set", b"(Landroid/graphics/Path;)V", false)
/// Replace the contents of this with the contents of src.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#set(android.graphics.Path)>
pub fn[T : IsPath] Path::set(self : Path, src : T) -> Unit {
  m_path__set.invoke_void_obj(self.0, src.as_path().as_jobject())
}

let m_path__set_fill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"setFillType", b"(Landroid/graphics/Path$FillType;)V", false)
/// Set the path's fill type.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#setFillType(android.graphics.Path.FillType)>
pub fn[T : IsPath_FillType] Path::set_fill_type(self : Path, ft : T) -> Unit {
  m_path__set_fill_type.invoke_void_obj(self.0, ft.as_path_fill_type().as_jobject())
}

let m_path__set_last_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"setLastPoint", b"(FF)V", false)
/// Sets the last point of the path.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#setLastPoint(float,%20float)>
pub fn Path::set_last_point(self : Path, dx : Float, dy : Float) -> Unit {
  let args = m_path__set_last_point.borrow_args(2)
  args.set_f32(0, dx)
  args.set_f32(1, dy)
  m_path__set_last_point.invoke_void(self.0, args)
  m_path__set_last_point.release_args()
}

let m_path__toggle_inverse_fill_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"toggleInverseFillType", b"()V", false)
/// Toggles the INVERSE state of the filltype
/// Docs: <https://developer.android.com/reference/android/graphics/Path#toggleInverseFillType()>
pub fn Path::toggle_inverse_fill_type(self : Path) -> Unit {
  m_path__toggle_inverse_fill_type.invoke_void_0(self.0)
}

let m_path__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"transform", b"(Landroid/graphics/Matrix;)V", false)
/// Transform the points in this path by matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#transform(android.graphics.Matrix)>
pub fn[T : IsMatrix] Path::transform(self : Path, matrix : T) -> Unit {
  m_path__transform.invoke_void_obj(self.0, matrix.as_matrix().as_jobject())
}

let m_path__transform_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/Path", b"transform", b"(Landroid/graphics/Matrix;Landroid/graphics/Path;)V", false)
/// Transform the points in this path by matrix, and write the answer into dst.
/// Docs: <https://developer.android.com/reference/android/graphics/Path#transform(android.graphics.Matrix,%20android.graphics.Path)>
pub fn[T0 : IsMatrix, T1 : IsPath] Path::transform_path(self : Path, matrix : T0, dst : T1?) -> Unit {
  let args = m_path__transform_path.borrow_args(2)
  let held0 = matrix.as_matrix().as_jobject()
  args.set_obj(0, held0)
  let held1 = match dst {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_path().as_jobject()
  }
  args.set_obj(1, held1)
  m_path__transform_path.invoke_void(self.0, args)
  m_path__transform_path.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Path::cast(obj : T) -> Path? {
  @JniRuntime.cast(obj.as_jobject())
}

