///|
/// The Canvas class holds the "draw" calls.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas>
/// java: android.graphics.Canvas
pub struct Canvas(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Canvas with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Canvas with fn from_jobject(obj) {
  Canvas(obj)
}

///|
pub impl @JniRuntime.JavaObject for Canvas with fn static_class_name() {
  Some(b"android/graphics/Canvas")
}

///|
pub impl Eq for Canvas with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Canvas with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Canvas with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Canvas with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Canvas with Eq::{equal, not_equal}

///|
pub extend Canvas with Hash::{hash_combine, hash}

///|
pub extend Canvas with Show::{output, to_string}

///|
pub impl @debug.Debug for Canvas with fn to_repr(self) {
  @debug.Repr::opaque_("Canvas", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Canvas with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvas {
  fn as_canvas(Self) -> Canvas
}

///|
pub impl IsCanvas for Canvas with fn as_canvas(self) {
  self
}

///|
pub extend Canvas with IsCanvas::{as_canvas}

///|
pub impl @JavaLang.IsObject for Canvas with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Canvas with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#ALL_SAVE_FLAG>
pub const Canvas_ALL_SAVE_FLAG : Int32 = 31

///|
let m_canvas__clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getClipBounds", b"()Landroid/graphics/Rect;", false,
)

///|
/// Retrieve the bounds of the current clip (in local coordinates).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getClipBounds()>
pub fn Canvas::clip_bounds(self : Canvas) -> Rect {
  let value = m_canvas__clip_bounds.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Rect::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Rect::from_jobject(obj)
  }
}

///|
let m_canvas__clip_out_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutPath", b"(Landroid/graphics/Path;)Z", false,
)

///|
/// Set the clip to the difference of the current clip and the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutPath(android.graphics.Path)>
pub fn[T : IsPath] Canvas::clip_out_path(self : Canvas, path : T) -> Bool {
  let value = m_canvas__clip_out_path.invoke_bool_obj(
    self.0,
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_out_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutRect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(android.graphics.Rect)>
pub fn[T : IsRect] Canvas::clip_out_rect(self : Canvas, rect : T) -> Bool {
  let value = m_canvas__clip_out_rect.invoke_bool_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_out_rect_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutRect", b"(FFFF)Z", false,
)

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(float,%20float,%20float,%20float)>
pub fn Canvas::clip_out_rect_float_float_float_float(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  let args = m_canvas__clip_out_rect_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_canvas__clip_out_rect_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_canvas__clip_out_rect_float_float_float_float.release_args()
  value
}

///|
let m_canvas__clip_out_rect_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutRect", b"(IIII)Z", false,
)

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(int,%20int,%20int,%20int)>
pub fn Canvas::clip_out_rect_int_int_int_int(
  self : Canvas,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_canvas__clip_out_rect_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_canvas__clip_out_rect_int_int_int_int.invoke_bool(self.0, args)
  m_canvas__clip_out_rect_int_int_int_int.release_args()
  value
}

///|
let m_canvas__clip_out_rect_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutRect", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(android.graphics.RectF)>
pub fn[T : IsRectF] Canvas::clip_out_rect_rect_f(
  self : Canvas,
  rect : T,
) -> Bool {
  let value = m_canvas__clip_out_rect_rect_f.invoke_bool_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_out_shader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipOutShader", b"(Landroid/graphics/Shader;)V",
  false,
)

///|
/// Set the clip to the difference of the current clip and the shader.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutShader(android.graphics.Shader)>
pub fn[T : IsShader] Canvas::clip_out_shader(
  self : Canvas,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_canvas__clip_out_shader.invoke_void_obj(
    self.0,
    shader.as_shader().as_jobject(),
  )
}

///|
pub fn Canvas::clip_out_shader_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_canvas__clip_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipPath", b"(Landroid/graphics/Path;)Z", false,
)

///|
/// Intersect the current clip with the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipPath(android.graphics.Path)>
pub fn[T : IsPath] Canvas::clip_path(self : Canvas, path : T) -> Bool {
  let value = m_canvas__clip_path.invoke_bool_obj(
    self.0,
    path.as_path().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_path_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipPath", b"(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Modify the current clip with the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipPath(android.graphics.Path,%20android.graphics.Region.Op)>
pub fn[T0 : IsPath, T1 : IsRegion_Op] Canvas::clip_path_op(
  self : Canvas,
  path : T0,
  op : T1,
) -> Bool {
  let args = m_canvas__clip_path_op.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_region_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_canvas__clip_path_op.invoke_bool(self.0, args)
  m_canvas__clip_path_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__clip_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.Rect)>
pub fn[T : IsRect] Canvas::clip_rect(self : Canvas, rect : T) -> Bool {
  let value = m_canvas__clip_rect.invoke_bool_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_rect_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(FFFF)Z", false,
)

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(float,%20float,%20float,%20float)>
pub fn Canvas::clip_rect_float_float_float_float(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  let args = m_canvas__clip_rect_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_canvas__clip_rect_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_canvas__clip_rect_float_float_float_float.release_args()
  value
}

///|
let m_canvas__clip_rect_float_float_float_float_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(FFFFLandroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Modify the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(float,%20float,%20float,%20float,%20android.graphics.Region.Op)>
pub fn[T : IsRegion_Op] Canvas::clip_rect_float_float_float_float_op(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  op : T,
) -> Bool {
  let args = m_canvas__clip_rect_float_float_float_float_op.borrow_args(5)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = op.as_region_op().as_jobject()
  args.set_obj(4, held4)
  let value = m_canvas__clip_rect_float_float_float_float_op.invoke_bool(
    self.0,
    args,
  )
  m_canvas__clip_rect_float_float_float_float_op.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_canvas__clip_rect_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(IIII)Z", false,
)

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(int,%20int,%20int,%20int)>
pub fn Canvas::clip_rect_int_int_int_int(
  self : Canvas,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  let args = m_canvas__clip_rect_int_int_int_int.borrow_args(4)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  let value = m_canvas__clip_rect_int_int_int_int.invoke_bool(self.0, args)
  m_canvas__clip_rect_int_int_int_int.release_args()
  value
}

///|
let m_canvas__clip_rect_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Modify the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.Rect,%20android.graphics.Region.Op)>
pub fn[T0 : IsRect, T1 : IsRegion_Op] Canvas::clip_rect_op(
  self : Canvas,
  rect : T0,
  op : T1,
) -> Bool {
  let args = m_canvas__clip_rect_op.borrow_args(2)
  let held0 = rect.as_rect().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_region_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_canvas__clip_rect_op.invoke_bool(self.0, args)
  m_canvas__clip_rect_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__clip_rect_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.RectF)>
pub fn[T : IsRectF] Canvas::clip_rect_rect_f(self : Canvas, rect : T) -> Bool {
  let value = m_canvas__clip_rect_rect_f.invoke_bool_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
  )
  value
}

///|
let m_canvas__clip_rect_rect_f_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipRect", b"(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z",
  false,
)

///|
/// Modify the current clip with the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.RectF,%20android.graphics.Region.Op)>
pub fn[T0 : IsRectF, T1 : IsRegion_Op] Canvas::clip_rect_rect_f_op(
  self : Canvas,
  rect : T0,
  op : T1,
) -> Bool {
  let args = m_canvas__clip_rect_rect_f_op.borrow_args(2)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = op.as_region_op().as_jobject()
  args.set_obj(1, held1)
  let value = m_canvas__clip_rect_rect_f_op.invoke_bool(self.0, args)
  m_canvas__clip_rect_rect_f_op.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__clip_shader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"clipShader", b"(Landroid/graphics/Shader;)V", false,
)

///|
/// Intersect the current clip with the specified shader.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipShader(android.graphics.Shader)>
pub fn[T : IsShader] Canvas::clip_shader(
  self : Canvas,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_canvas__clip_shader.invoke_void_obj(self.0, shader.as_shader().as_jobject())
}

///|
pub fn Canvas::clip_shader_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_canvas__concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"concat", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Preconcat the current matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#concat(android.graphics.Matrix)>
pub fn[T : IsMatrix] Canvas::concat(self : Canvas, matrix : T?) -> Unit {
  let held0 = match matrix {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix().as_jobject()
  }
  m_canvas__concat.invoke_void_obj(self.0, held0)
}

///|
let m_canvas__concat_matrix44 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"concat", b"(Landroid/graphics/Matrix44;)V", false,
)

///|
/// Preconcat the current matrix with the specified matrix.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#concat(android.graphics.Matrix44)>
pub fn[T : IsMatrix44] Canvas::concat_matrix44(
  self : Canvas,
  m : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match m {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix44().as_jobject()
  }
  m_canvas__concat_matrix44.invoke_void_obj(self.0, held0)
}

///|
pub fn Canvas::concat_matrix44_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_canvas__density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getDensity", b"()I", false,
)

///|
/// Returns the target density of the canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getDensity()>
pub fn Canvas::density(self : Canvas) -> Int32 {
  let value = m_canvas__density.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__disable_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"disableZ", b"()V", false,
)

///|
/// Disables Z support, preventing any RenderNodes drawn after this point from being visually reordered or having shadows rendered.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#disableZ()>
pub fn Canvas::disable_z(self : Canvas) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_canvas__disable_z.invoke_void_0(self.0)
}

///|
pub fn Canvas::disable_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawArc", b"(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified arc, which will be scaled to fit inside the specified oval.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawArc(android.graphics.RectF,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T4 : IsPaint] Canvas::draw_arc(
  self : Canvas,
  oval : T0,
  start_angle : Float,
  sweep_angle : Float,
  use_center : Bool,
  paint : T4,
) -> Unit {
  let args = m_canvas__draw_arc.borrow_args(5)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_angle)
  args.set_f32(2, sweep_angle)
  args.set_bool(3, use_center)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_canvas__draw_arc.invoke_void(self.0, args)
  m_canvas__draw_arc.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
}

///|
let m_canvas__draw_arc_float_float_float_float_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawArc", b"(FFFFFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified arc, which will be scaled to fit inside the specified oval.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawArc(float,%20float,%20float,%20float,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_arc_float_float_float_float_float_float_bool_paint(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  start_angle : Float,
  sweep_angle : Float,
  use_center : Bool,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_arc_float_float_float_float_float_float_bool_paint.borrow_args(
    8,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_f32(4, start_angle)
  args.set_f32(5, sweep_angle)
  args.set_bool(6, use_center)
  let held7 = paint.as_paint().as_jobject()
  args.set_obj(7, held7)
  m_canvas__draw_arc_float_float_float_float_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_arc_float_float_float_float_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held7)
}

///|
let m_canvas__draw_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawARGB", b"(IIII)V", false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified ARGB color, using srcover porterduff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawARGB(int,%20int,%20int,%20int)>
pub fn Canvas::draw_argb(
  self : Canvas,
  a : Int32,
  r : Int32,
  g : Int32,
  b : Int32,
) -> Unit {
  m_canvas__draw_argb.invoke_void_i32_i32_i32_i32(self.0, a, r, g, b)
}

///|
let m_canvas__draw_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the bitmap using the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Matrix,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsMatrix, T2 : IsPaint] Canvas::draw_bitmap(
  self : Canvas,
  bitmap : T0,
  matrix : T1,
  paint : T2?,
) -> Unit {
  let args = m_canvas__draw_bitmap.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_canvas__draw_bitmap.invoke_void(self.0, args)
  m_canvas__draw_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"([IIIFFIIZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Treat the specified array of colors as a bitmap, and draw it.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(int[],%20int,%20int,%20float,%20float,%20int,%20int,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_bitmap_array_int_int_int_float_float_int_int_bool_paint(
  self : Canvas,
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Float,
  y : Float,
  width : Int32,
  height : Int32,
  has_alpha : Bool,
  paint : T?,
) -> Unit {
  let args = m_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.borrow_args(
    9,
  )
  let held0 = colors.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, stride)
  args.set_f32(3, x)
  args.set_f32(4, y)
  args.set_i32(5, width)
  args.set_i32(6, height)
  args.set_bool(7, has_alpha)
  let held8 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(8, held8)
  m_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
let m_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"([IIIIIIIZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Legacy version of drawBitmap(int[] colors, ...) that took ints for x,y
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(int[],%20int,%20int,%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_bitmap_array_int_int_int_int_int_int_int_bool_paint(
  self : Canvas,
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
  has_alpha : Bool,
  paint : T?,
) -> Unit {
  let args = m_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.borrow_args(
    9,
  )
  let held0 = colors.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, stride)
  args.set_i32(3, x)
  args.set_i32(4, y)
  args.set_i32(5, width)
  args.set_i32(6, height)
  args.set_bool(7, has_alpha)
  let held8 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(8, held8)
  m_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
let m_canvas__draw_bitmap_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified bitmap, with its top/left corner at (x,y), using the specified paint, transformed by the current matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(android.graphics.Bitmap,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T3 : IsPaint] Canvas::draw_bitmap_float_float_paint(
  self : Canvas,
  bitmap : T0,
  left : Float,
  top : Float,
  paint : T3?,
) -> Unit {
  let args = m_canvas__draw_bitmap_float_float_paint.borrow_args(4)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, left)
  args.set_f32(2, top)
  let held3 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(3, held3)
  m_canvas__draw_bitmap_float_float_paint.invoke_void(self.0, args)
  m_canvas__draw_bitmap_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_bitmap_mesh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmapMesh", b"(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the bitmap through the mesh, where mesh vertices are evenly distributed across the bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmapMesh(android.graphics.Bitmap,%20int,%20int,%20float[],%20int,%20int[],%20int,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T7 : IsPaint] Canvas::draw_bitmap_mesh(
  self : Canvas,
  bitmap : T0,
  mesh_width : Int32,
  mesh_height : Int32,
  verts : @JniRuntime.JFloatArray,
  vert_offset : Int32,
  colors : @JniRuntime.JIntArray?,
  color_offset : Int32,
  paint : T7?,
) -> Unit {
  let args = m_canvas__draw_bitmap_mesh.borrow_args(8)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mesh_width)
  args.set_i32(2, mesh_height)
  let held3 = verts.as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, vert_offset)
  let held5 = match colors {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(5, held5)
  args.set_i32(6, color_offset)
  let held7 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(7, held7)
  m_canvas__draw_bitmap_mesh.invoke_void(self.0, args)
  m_canvas__draw_bitmap_mesh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
}

///|
let m_canvas__draw_bitmap_rect_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified bitmap, scaling/translating automatically to fill the destination rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsRect, T2 : IsRectF, T3 : IsPaint] Canvas::draw_bitmap_rect_rect_f_paint(
  self : Canvas,
  bitmap : T0,
  src : T1?,
  dst : T2,
  paint : T3?,
) -> Unit {
  let args = m_canvas__draw_bitmap_rect_rect_f_paint.borrow_args(4)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dst.as_rect_f().as_jobject()
  args.set_obj(2, held2)
  let held3 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(3, held3)
  m_canvas__draw_bitmap_rect_rect_f_paint.invoke_void(self.0, args)
  m_canvas__draw_bitmap_rect_rect_f_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_bitmap_rect_rect_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified bitmap, scaling/translating automatically to fill the destination rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsRect, T2 : IsRect, T3 : IsPaint] Canvas::draw_bitmap_rect_rect_paint(
  self : Canvas,
  bitmap : T0,
  src : T1?,
  dst : T2,
  paint : T3?,
) -> Unit {
  let args = m_canvas__draw_bitmap_rect_rect_paint.borrow_args(4)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = match src {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = dst.as_rect().as_jobject()
  args.set_obj(2, held2)
  let held3 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(3, held3)
  m_canvas__draw_bitmap_rect_rect_paint.invoke_void(self.0, args)
  m_canvas__draw_bitmap_rect_rect_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_circle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawCircle", b"(FFFLandroid/graphics/Paint;)V", false,
)

///|
/// Draw the specified circle using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawCircle(float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_circle(
  self : Canvas,
  cx : Float,
  cy : Float,
  radius : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_circle.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  args.set_f32(2, radius)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_canvas__draw_circle.invoke_void(self.0, args)
  m_canvas__draw_circle.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawColor", b"(I)V", false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color, using srcover porterduff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(int)>
pub fn Canvas::draw_color(self : Canvas, color : Int32) -> Unit {
  m_canvas__draw_color.invoke_void_i32(self.0, color)
}

///|
let m_canvas__draw_color_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawColor", b"(ILandroid/graphics/BlendMode;)V",
  false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color and blendmode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(int,%20android.graphics.BlendMode)>
pub fn[T : IsBlendMode] Canvas::draw_color_blend_mode(
  self : Canvas,
  color : Int32,
  mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_canvas__draw_color_blend_mode.invoke_void_i32_obj(
    self.0,
    color,
    mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn Canvas::draw_color_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_color_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawColor", b"(J)V", false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color, using srcover porterduff mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(long)>
pub fn Canvas::draw_color_long(
  self : Canvas,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_canvas__draw_color_long.invoke_void_i64(self.0, color)
}

///|
pub fn Canvas::draw_color_long_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_color_long_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawColor", b"(JLandroid/graphics/BlendMode;)V",
  false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color and blendmode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(long,%20android.graphics.BlendMode)>
pub fn[T : IsBlendMode] Canvas::draw_color_long_blend_mode(
  self : Canvas,
  color : Int64,
  mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_canvas__draw_color_long_blend_mode.borrow_args(2)
  args.set_i64(0, color)
  let held1 = mode.as_blend_mode().as_jobject()
  args.set_obj(1, held1)
  m_canvas__draw_color_long_blend_mode.invoke_void(self.0, args)
  m_canvas__draw_color_long_blend_mode.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn Canvas::draw_color_long_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawColor", b"(ILandroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color and porter-duff xfermode.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : IsPorterDuff_Mode] Canvas::draw_color_mode(
  self : Canvas,
  color : Int32,
  mode : T,
) -> Unit {
  m_canvas__draw_color_mode.invoke_void_i32_obj(
    self.0,
    color,
    mode.as_porter_duff_mode().as_jobject(),
  )
}

///|
let m_canvas__draw_double_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawDoubleRoundRect", b"(Landroid/graphics/RectF;[FLandroid/graphics/RectF;[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draws a double rounded rectangle using the specified paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawDoubleRoundRect(android.graphics.RectF,%20float[],%20android.graphics.RectF,%20float[],%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T2 : IsRectF, T4 : IsPaint] Canvas::draw_double_round_rect(
  self : Canvas,
  outer : T0,
  outer_radii : @JniRuntime.JFloatArray,
  inner : T2,
  inner_radii : @JniRuntime.JFloatArray,
  paint : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_canvas__draw_double_round_rect.borrow_args(5)
  let held0 = outer.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = outer_radii.as_jobject()
  args.set_obj(1, held1)
  let held2 = inner.as_rect_f().as_jobject()
  args.set_obj(2, held2)
  let held3 = inner_radii.as_jobject()
  args.set_obj(3, held3)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_canvas__draw_double_round_rect.invoke_void(self.0, args)
  m_canvas__draw_double_round_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn Canvas::draw_double_round_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawDoubleRoundRect", b"(Landroid/graphics/RectF;FFLandroid/graphics/RectF;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draws a double rounded rectangle using the specified paint.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawDoubleRoundRect(android.graphics.RectF,%20float,%20float,%20android.graphics.RectF,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T3 : IsRectF, T6 : IsPaint] Canvas::draw_double_round_rect_float_float_rect_f_float_float_paint(
  self : Canvas,
  outer : T0,
  outer_rx : Float,
  outer_ry : Float,
  inner : T3,
  inner_rx : Float,
  inner_ry : Float,
  paint : T6,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.borrow_args(
    7,
  )
  let held0 = outer.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, outer_rx)
  args.set_f32(2, outer_ry)
  let held3 = inner.as_rect_f().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, inner_rx)
  args.set_f32(5, inner_ry)
  let held6 = paint.as_paint().as_jobject()
  args.set_obj(6, held6)
  m_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
pub fn Canvas::draw_double_round_rect_float_float_rect_f_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getDrawFilter", b"()Landroid/graphics/DrawFilter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getDrawFilter()>
pub fn Canvas::draw_filter(self : Canvas) -> DrawFilter? {
  let value = m_canvas__draw_filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DrawFilter::from_jobject(obj))
  }
}

///|
let m_canvas__draw_glyphs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawGlyphs", b"([II[FIILandroid/graphics/fonts/Font;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw array of glyphs with specified font.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawGlyphs(int[],%20int,%20float[],%20int,%20int,%20android.graphics.fonts.Font,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_glyphs(
  self : Canvas,
  glyph_ids : @JniRuntime.JIntArray,
  glyph_id_offset : Int32,
  positions : @JniRuntime.JFloatArray,
  position_offset : Int32,
  glyph_count : Int32,
  font : @JniRuntime.JObject,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_canvas__draw_glyphs.borrow_args(7)
  let held0 = glyph_ids.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, glyph_id_offset)
  let held2 = positions.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, position_offset)
  args.set_i32(4, glyph_count)
  let held5 = font.as_jobject()
  args.set_obj(5, held5)
  let held6 = paint.as_paint().as_jobject()
  args.set_obj(6, held6)
  m_canvas__draw_glyphs.invoke_void(self.0, args)
  m_canvas__draw_glyphs.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

///|
pub fn Canvas::draw_glyphs_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_canvas__draw_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawLine", b"(FFFFLandroid/graphics/Paint;)V", false,
)

///|
/// Draw a line segment with the specified start and stop x,y coordinates, using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawLine(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_line(
  self : Canvas,
  start_x : Float,
  start_y : Float,
  stop_x : Float,
  stop_y : Float,
  paint : T,
) -> Unit {
  m_canvas__draw_line.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    start_x,
    start_y,
    stop_x,
    stop_y,
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawLines", b"([FLandroid/graphics/Paint;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawLines(float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_lines(
  self : Canvas,
  pts : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit {
  m_canvas__draw_lines.invoke_void_obj_obj(
    self.0,
    pts.as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_lines_int_int_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawLines", b"([FIILandroid/graphics/Paint;)V", false,
)

///|
/// Draw a series of lines.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawLines(float[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_lines_int_int_paint(
  self : Canvas,
  pts : @JniRuntime.JFloatArray,
  offset : Int32,
  count : Int32,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_lines_int_int_paint.borrow_args(4)
  let held0 = pts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_canvas__draw_lines_int_int_paint.invoke_void(self.0, args)
  m_canvas__draw_lines_int_int_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_mesh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawMesh", b"(Landroid/graphics/Mesh;Landroid/graphics/BlendMode;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawMesh(android.graphics.Mesh,%20android.graphics.BlendMode,%20android.graphics.Paint)>
pub fn[T0 : IsMesh, T1 : IsBlendMode, T2 : IsPaint] Canvas::draw_mesh(
  self : Canvas,
  mesh : T0,
  blend_mode : T1?,
  paint : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_canvas__draw_mesh.borrow_args(3)
  let held0 = mesh.as_mesh().as_jobject()
  args.set_obj(0, held0)
  let held1 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_canvas__draw_mesh.invoke_void(self.0, args)
  m_canvas__draw_mesh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Canvas::draw_mesh_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_canvas__draw_oval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawOval", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified oval using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawOval(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] Canvas::draw_oval(
  self : Canvas,
  oval : T0,
  paint : T1,
) -> Unit {
  m_canvas__draw_oval.invoke_void_obj_obj(
    self.0,
    oval.as_rect_f().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_oval_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawOval", b"(FFFFLandroid/graphics/Paint;)V", false,
)

///|
/// Draw the specified oval using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawOval(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_oval_float_float_float_float_paint(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T,
) -> Unit {
  m_canvas__draw_oval_float_float_float_float_paint.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    left,
    top,
    right,
    bottom,
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPaint", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPaint(android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_paint(self : Canvas, paint : T) -> Unit {
  m_canvas__draw_paint.invoke_void_obj(self.0, paint.as_paint().as_jobject())
}

///|
let m_canvas__draw_patch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPatch", b"(Landroid/graphics/NinePatch;Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draws the specified bitmap as an N-patch (most often, a 9-patch.)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPatch(android.graphics.NinePatch,%20android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsNinePatch, T1 : IsRect, T2 : IsPaint] Canvas::draw_patch(
  self : Canvas,
  patch : T0,
  dst : T1,
  paint : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_canvas__draw_patch.borrow_args(3)
  let held0 = patch.as_nine_patch().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_canvas__draw_patch.invoke_void(self.0, args)
  m_canvas__draw_patch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Canvas::draw_patch_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_canvas__draw_patch_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPatch", b"(Landroid/graphics/NinePatch;Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draws the specified bitmap as an N-patch (most often, a 9-patch.)
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPatch(android.graphics.NinePatch,%20android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsNinePatch, T1 : IsRectF, T2 : IsPaint] Canvas::draw_patch_rect_f_paint(
  self : Canvas,
  patch : T0,
  dst : T1,
  paint : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_canvas__draw_patch_rect_f_paint.borrow_args(3)
  let held0 = patch.as_nine_patch().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_canvas__draw_patch_rect_f_paint.invoke_void(self.0, args)
  m_canvas__draw_patch_rect_f_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn Canvas::draw_patch_rect_f_paint_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_canvas__draw_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPath", b"(Landroid/graphics/Path;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified path using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPath(android.graphics.Path,%20android.graphics.Paint)>
pub fn[T0 : IsPath, T1 : IsPaint] Canvas::draw_path(
  self : Canvas,
  path : T0,
  paint : T1,
) -> Unit {
  m_canvas__draw_path.invoke_void_obj_obj(
    self.0,
    path.as_path().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPicture", b"(Landroid/graphics/Picture;)V", false,
)

///|
/// Save the canvas state, draw the picture, and restore the canvas state.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPicture(android.graphics.Picture)>
pub fn[T : IsPicture] Canvas::draw_picture(self : Canvas, picture : T) -> Unit {
  m_canvas__draw_picture.invoke_void_obj(
    self.0,
    picture.as_picture().as_jobject(),
  )
}

///|
let m_canvas__draw_picture_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPicture", b"(Landroid/graphics/Picture;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Draw the picture, stretched to fit into the dst rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPicture(android.graphics.Picture,%20android.graphics.Rect)>
pub fn[T0 : IsPicture, T1 : IsRect] Canvas::draw_picture_rect(
  self : Canvas,
  picture : T0,
  dst : T1,
) -> Unit {
  m_canvas__draw_picture_rect.invoke_void_obj_obj(
    self.0,
    picture.as_picture().as_jobject(),
    dst.as_rect().as_jobject(),
  )
}

///|
let m_canvas__draw_picture_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPicture", b"(Landroid/graphics/Picture;Landroid/graphics/RectF;)V",
  false,
)

///|
/// Draw the picture, stretched to fit into the dst rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPicture(android.graphics.Picture,%20android.graphics.RectF)>
pub fn[T0 : IsPicture, T1 : IsRectF] Canvas::draw_picture_rect_f(
  self : Canvas,
  picture : T0,
  dst : T1,
) -> Unit {
  m_canvas__draw_picture_rect_f.invoke_void_obj_obj(
    self.0,
    picture.as_picture().as_jobject(),
    dst.as_rect_f().as_jobject(),
  )
}

///|
let m_canvas__draw_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPoint", b"(FFLandroid/graphics/Paint;)V", false,
)

///|
/// Helper for drawPoints() for drawing a single point.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPoint(float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_point(
  self : Canvas,
  x : Float,
  y : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_point.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_canvas__draw_point.invoke_void(self.0, args)
  m_canvas__draw_point.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas__draw_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPoints", b"([FLandroid/graphics/Paint;)V", false,
)

///|
/// Helper for drawPoints() that assumes you want to draw the entire array
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPoints(float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_points(
  self : Canvas,
  pts : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit {
  m_canvas__draw_points.invoke_void_obj_obj(
    self.0,
    pts.as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_points_int_int_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPoints", b"([FIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw a series of points.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPoints(float[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_points_int_int_paint(
  self : Canvas,
  pts : @JniRuntime.JFloatArray,
  offset : Int32,
  count : Int32,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_points_int_int_paint.borrow_args(4)
  let held0 = pts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_canvas__draw_points_int_int_paint.invoke_void(self.0, args)
  m_canvas__draw_points_int_int_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_pos_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPosText", b"(Ljava/lang/String;[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text in the array, with each character's origin specified by the pos array.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPosText(java.lang.String,%20float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_pos_text(
  self : Canvas,
  text : String,
  pos : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_pos_text.borrow_args(3)
  args.set_string(0, text)
  let held1 = pos.as_jobject()
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_canvas__draw_pos_text.invoke_void(self.0, args)
  args.drop_locals()
  m_canvas__draw_pos_text.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_canvas__draw_pos_text_array_char_int_int_array_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawPosText", b"([CII[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text in the array, with each character's origin specified by the pos array.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawPosText(char[],%20int,%20int,%20float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_pos_text_array_char_int_int_array_float_paint(
  self : Canvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  pos : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_pos_text_array_char_int_int_array_float_paint.borrow_args(
    5,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  let held3 = pos.as_jobject()
  args.set_obj(3, held3)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_canvas__draw_pos_text_array_char_int_int_array_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_pos_text_array_char_int_int_array_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_canvas__draw_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRect", b"(Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified Rect using the specified Paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRect(android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsRect, T1 : IsPaint] Canvas::draw_rect(
  self : Canvas,
  r : T0,
  paint : T1,
) -> Unit {
  m_canvas__draw_rect.invoke_void_obj_obj(
    self.0,
    r.as_rect().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_rect_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRect", b"(FFFFLandroid/graphics/Paint;)V", false,
)

///|
/// Draw the specified Rect using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRect(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_rect_float_float_float_float_paint(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T,
) -> Unit {
  m_canvas__draw_rect_float_float_float_float_paint.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    left,
    top,
    right,
    bottom,
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_rect_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRect", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified Rect using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRect(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] Canvas::draw_rect_rect_f_paint(
  self : Canvas,
  rect : T0,
  paint : T1,
) -> Unit {
  m_canvas__draw_rect_rect_f_paint.invoke_void_obj_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
let m_canvas__draw_render_node : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRenderNode", b"(Landroid/graphics/RenderNode;)V",
  false,
)

///|
/// Draws the given RenderNode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRenderNode(android.graphics.RenderNode)>
pub fn[T : IsRenderNode] Canvas::draw_render_node(
  self : Canvas,
  render_node : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_canvas__draw_render_node.invoke_void_obj(
    self.0,
    render_node.as_render_node().as_jobject(),
  )
}

///|
pub fn Canvas::draw_render_node_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_rgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRGB", b"(III)V", false,
)

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified RGB color, using srcover porterduff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRGB(int,%20int,%20int)>
pub fn Canvas::draw_rgb(self : Canvas, r : Int32, g : Int32, b : Int32) -> Unit {
  let args = m_canvas__draw_rgb.borrow_args(3)
  args.set_i32(0, r)
  args.set_i32(1, g)
  args.set_i32(2, b)
  m_canvas__draw_rgb.invoke_void(self.0, args)
  m_canvas__draw_rgb.release_args()
}

///|
let m_canvas__draw_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRoundRect", b"(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified round-rect using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRoundRect(android.graphics.RectF,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T3 : IsPaint] Canvas::draw_round_rect(
  self : Canvas,
  rect : T0,
  rx : Float,
  ry : Float,
  paint : T3,
) -> Unit {
  let args = m_canvas__draw_round_rect.borrow_args(4)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, rx)
  args.set_f32(2, ry)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_canvas__draw_round_rect.invoke_void(self.0, args)
  m_canvas__draw_round_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_round_rect_float_float_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawRoundRect", b"(FFFFFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified round-rect using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawRoundRect(float,%20float,%20float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_round_rect_float_float_float_float_float_float_paint(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  rx : Float,
  ry : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_round_rect_float_float_float_float_float_float_paint.borrow_args(
    7,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_f32(4, rx)
  args.set_f32(5, ry)
  let held6 = paint.as_paint().as_jobject()
  args.set_obj(6, held6)
  m_canvas__draw_round_rect_float_float_float_float_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_round_rect_float_float_float_float_float_float_paint.release_args()
  @JniRuntime.keepalive(held6)
}

///|
let m_canvas__draw_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawText", b"(Ljava/lang/String;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text, with origin at (x,y), using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawText(java.lang.String,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_text(
  self : Canvas,
  text : String,
  x : Float,
  y : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_text.borrow_args(4)
  args.set_string(0, text)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_canvas__draw_text.invoke_void(self.0, args)
  args.drop_locals()
  m_canvas__draw_text.release_args()
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas__draw_text_array_char_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawText", b"([CIIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text, with origin at (x,y), using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawText(char[],%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_text_array_char_int_int_float_float_paint(
  self : Canvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  x : Float,
  y : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_text_array_char_int_int_float_float_paint.borrow_args(
    6,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = paint.as_paint().as_jobject()
  args.set_obj(5, held5)
  m_canvas__draw_text_array_char_int_int_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_text_array_char_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas__draw_text_char_sequence_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawText", b"(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the specified range of text, specified by start/end, with its origin at (x,y), in the specified Paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawText(java.lang.CharSequence,%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : @JavaLang.ToCharSequence, T5 : IsPaint] Canvas::draw_text_char_sequence_int_int_float_float_paint(
  self : Canvas,
  text : T0,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  paint : T5,
) -> Unit {
  let args = m_canvas__draw_text_char_sequence_int_int_float_float_paint.borrow_args(
    6,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = paint.as_paint().as_jobject()
  args.set_obj(5, held5)
  m_canvas__draw_text_char_sequence_int_int_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_text_char_sequence_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas__draw_text_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawText", b"(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text, with origin at (x,y), using the specified paint.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawText(java.lang.String,%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_text_int_int_float_float_paint(
  self : Canvas,
  text : String,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_text_int_int_float_float_paint.borrow_args(6)
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = paint.as_paint().as_jobject()
  args.set_obj(5, held5)
  m_canvas__draw_text_int_int_float_float_paint.invoke_void(self.0, args)
  args.drop_locals()
  m_canvas__draw_text_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas__draw_text_on_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawTextOnPath", b"(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text, with origin at (x,y), using the specified paint, along the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawTextOnPath(java.lang.String,%20android.graphics.Path,%20float,%20float,%20android.graphics.Paint)>
pub fn[T1 : IsPath, T4 : IsPaint] Canvas::draw_text_on_path(
  self : Canvas,
  text : String,
  path : T1,
  h_offset : Float,
  v_offset : Float,
  paint : T4,
) -> Unit {
  let args = m_canvas__draw_text_on_path.borrow_args(5)
  args.set_string(0, text)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, h_offset)
  args.set_f32(3, v_offset)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_canvas__draw_text_on_path.invoke_void(self.0, args)
  args.drop_locals()
  m_canvas__draw_text_on_path.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
let m_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawTextOnPath", b"([CIILandroid/graphics/Path;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the text, with origin at (x,y), using the specified paint, along the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawTextOnPath(char[],%20int,%20int,%20android.graphics.Path,%20float,%20float,%20android.graphics.Paint)>
pub fn[T3 : IsPath, T6 : IsPaint] Canvas::draw_text_on_path_array_char_int_int_path_float_float_paint(
  self : Canvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  path : T3,
  h_offset : Float,
  v_offset : Float,
  paint : T6,
) -> Unit {
  let args = m_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.borrow_args(
    7,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  let held3 = path.as_path().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, h_offset)
  args.set_f32(5, v_offset)
  let held6 = paint.as_paint().as_jobject()
  args.set_obj(6, held6)
  m_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_canvas__draw_text_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawTextRun", b"(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw a run of text, all in a single direction, with optional context for complex text shaping.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawTextRun(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : @JavaLang.ToCharSequence, T8 : IsPaint] Canvas::draw_text_run(
  self : Canvas,
  text : T0,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  x : Float,
  y : Float,
  is_rtl : Bool,
  paint : T8,
) -> Unit {
  let args = m_canvas__draw_text_run.borrow_args(9)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_f32(5, x)
  args.set_f32(6, y)
  args.set_bool(7, is_rtl)
  let held8 = paint.as_paint().as_jobject()
  args.set_obj(8, held8)
  m_canvas__draw_text_run.invoke_void(self.0, args)
  m_canvas__draw_text_run.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
let m_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawTextRun", b"([CIIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw a run of text, all in a single direction, with optional context for complex text shaping.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawTextRun(char[],%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::draw_text_run_array_char_int_int_int_int_float_float_bool_paint(
  self : Canvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  context_index : Int32,
  context_count : Int32,
  x : Float,
  y : Float,
  is_rtl : Bool,
  paint : T,
) -> Unit {
  let args = m_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.borrow_args(
    9,
  )
  let held0 = text.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, count)
  args.set_i32(3, context_index)
  args.set_i32(4, context_count)
  args.set_f32(5, x)
  args.set_f32(6, y)
  args.set_bool(7, is_rtl)
  let held8 = paint.as_paint().as_jobject()
  args.set_obj(8, held8)
  m_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
let m_canvas__draw_text_run_measured_text_int_int_int_int_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawTextRun", b"(Landroid/graphics/text/MeasuredText;IIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw a run of text, all in a single direction, with optional context for complex text shaping.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawTextRun(android.graphics.text.MeasuredText,%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : @AndroidGraphicsText.IsMeasuredText, T8 : IsPaint] Canvas::draw_text_run_measured_text_int_int_int_int_float_float_bool_paint(
  self : Canvas,
  text : T0,
  start : Int32,
  end : Int32,
  context_start : Int32,
  context_end : Int32,
  x : Float,
  y : Float,
  is_rtl : Bool,
  paint : T8,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_canvas__draw_text_run_measured_text_int_int_int_int_float_float_bool_paint.borrow_args(
    9,
  )
  let held0 = text.as_measured_text().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, context_start)
  args.set_i32(4, context_end)
  args.set_f32(5, x)
  args.set_f32(6, y)
  args.set_bool(7, is_rtl)
  let held8 = paint.as_paint().as_jobject()
  args.set_obj(8, held8)
  m_canvas__draw_text_run_measured_text_int_int_int_int_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_canvas__draw_text_run_measured_text_int_int_int_int_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn Canvas::draw_text_run_measured_text_int_int_int_int_float_float_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__draw_vertices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"drawVertices", b"(Landroid/graphics/Canvas$VertexMode;I[FI[FI[II[SIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Draw the array of vertices, interpreted as triangles (based on mode).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawVertices(android.graphics.Canvas.VertexMode,%20int,%20float[],%20int,%20float[],%20int,%20int[],%20int,%20short[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T0 : IsCanvas_VertexMode, T11 : IsPaint] Canvas::draw_vertices(
  self : Canvas,
  mode : T0,
  vertex_count : Int32,
  verts : @JniRuntime.JFloatArray,
  vert_offset : Int32,
  texs : @JniRuntime.JFloatArray?,
  tex_offset : Int32,
  colors : @JniRuntime.JIntArray?,
  color_offset : Int32,
  indices : @JniRuntime.JShortArray?,
  index_offset : Int32,
  index_count : Int32,
  paint : T11,
) -> Unit {
  let args = m_canvas__draw_vertices.borrow_args(12)
  let held0 = mode.as_canvas_vertex_mode().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, vertex_count)
  let held2 = verts.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, vert_offset)
  let held4 = match texs {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, tex_offset)
  let held6 = match colors {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(6, held6)
  args.set_i32(7, color_offset)
  let held8 = match indices {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(8, held8)
  args.set_i32(9, index_offset)
  args.set_i32(10, index_count)
  let held11 = paint.as_paint().as_jobject()
  args.set_obj(11, held11)
  m_canvas__draw_vertices.invoke_void(self.0, args)
  m_canvas__draw_vertices.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held11)
}

///|
let m_canvas__enable_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"enableZ", b"()V", false,
)

///|
/// Enables Z support which defaults to disabled.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#enableZ()>
pub fn Canvas::enable_z(self : Canvas) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_canvas__enable_z.invoke_void_0(self.0)
}

///|
pub fn Canvas::enable_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_canvas__get_clip_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getClipBounds", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Return the bounds of the current clip (in local coordinates) in the bounds parameter, and return true if it is non-empty.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getClipBounds(android.graphics.Rect)>
pub fn[T : IsRect] Canvas::get_clip_bounds(self : Canvas, bounds : T) -> Bool {
  let value = m_canvas__get_clip_bounds.invoke_bool_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
  value
}

///|
let m_canvas__get_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getMatrix", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Return, in ctm, the current transformation matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Canvas::get_matrix(self : Canvas, ctm : T) -> Unit {
  m_canvas__get_matrix.invoke_void_obj(self.0, ctm.as_matrix().as_jobject())
}

///|
let m_canvas__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getHeight", b"()I", false,
)

///|
/// Returns the height of the current drawing layer
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getHeight()>
pub fn Canvas::height(self : Canvas) -> Int32 {
  let value = m_canvas__height.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__is_hardware_accelerated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"isHardwareAccelerated", b"()Z", false,
)

///|
/// Indicates whether this Canvas uses hardware acceleration.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#isHardwareAccelerated()>
pub fn Canvas::is_hardware_accelerated(self : Canvas) -> Bool {
  let value = m_canvas__is_hardware_accelerated.invoke_bool_0(self.0)
  value
}

///|
let m_canvas__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"isOpaque", b"()Z", false,
)

///|
/// Return true if the device that the current layer draws into is opaque (that is, it does not support per-pixel alpha).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#isOpaque()>
pub fn Canvas::is_opaque(self : Canvas) -> Bool {
  let value = m_canvas__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_canvas__matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getMatrix", b"()Landroid/graphics/Matrix;", false,
)

///|
/// Return a new matrix with a copy of the canvas' current transformation matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMatrix()>
pub fn Canvas::matrix(self : Canvas) -> Matrix {
  let value = m_canvas__matrix.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Matrix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Matrix::from_jobject(obj)
  }
}

///|
let m_canvas__maximum_bitmap_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getMaximumBitmapHeight", b"()I", false,
)

///|
/// Returns the maximum allowed height for bitmaps drawn with this canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMaximumBitmapHeight()>
pub fn Canvas::maximum_bitmap_height(self : Canvas) -> Int32 {
  let value = m_canvas__maximum_bitmap_height.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__maximum_bitmap_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getMaximumBitmapWidth", b"()I", false,
)

///|
/// Returns the maximum allowed width for bitmaps drawn with this canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMaximumBitmapWidth()>
pub fn Canvas::maximum_bitmap_width(self : Canvas) -> Int32 {
  let value = m_canvas__maximum_bitmap_width.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"<init>", b"()V", false,
)

///|
/// Construct an empty raster canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#Canvas()>
pub fn Canvas::new() -> Canvas {
  let made = m_canvas__new.invoke_new_0()
  match made {
    Some(obj) => Canvas::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Canvas::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_canvas__new_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"<init>", b"(Landroid/graphics/Bitmap;)V", false,
)

///|
/// Construct a canvas with the specified bitmap to draw into.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#Canvas(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Canvas::new_bitmap(bitmap : T) -> Canvas {
  let made = m_canvas__new_bitmap.invoke_new_obj(
    bitmap.as_bitmap().as_jobject(),
  )
  match made {
    Some(obj) => Canvas::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Canvas::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_canvas__quick_reject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(Landroid/graphics/Path;Landroid/graphics/Canvas$EdgeType;)Z",
  false,
)

///|
/// Return true if the specified path, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.Path,%20android.graphics.Canvas.EdgeType)>
pub fn[T0 : IsPath, T1 : IsCanvas_EdgeType] Canvas::quick_reject(
  self : Canvas,
  path : T0,
  type_ : T1,
) -> Bool {
  let args = m_canvas__quick_reject.borrow_args(2)
  let held0 = path.as_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_canvas_edge_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_canvas__quick_reject.invoke_bool(self.0, args)
  m_canvas__quick_reject.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__quick_reject_float_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(FFFF)Z", false,
)

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(float,%20float,%20float,%20float)>
pub fn Canvas::quick_reject_float_float_float_float(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_canvas__quick_reject_float_float_float_float.borrow_args(4)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let value = m_canvas__quick_reject_float_float_float_float.invoke_bool(
    self.0,
    args,
  )
  m_canvas__quick_reject_float_float_float_float.release_args()
  value
}

///|
pub fn Canvas::quick_reject_float_float_float_float_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_canvas__quick_reject_float_float_float_float_edge_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(FFFFLandroid/graphics/Canvas$EdgeType;)Z",
  false,
)

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(float,%20float,%20float,%20float,%20android.graphics.Canvas.EdgeType)>
pub fn[T : IsCanvas_EdgeType] Canvas::quick_reject_float_float_float_float_edge_type(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  type_ : T,
) -> Bool {
  let args = m_canvas__quick_reject_float_float_float_float_edge_type.borrow_args(
    5,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = type_.as_canvas_edge_type().as_jobject()
  args.set_obj(4, held4)
  let value = m_canvas__quick_reject_float_float_float_float_edge_type.invoke_bool(
    self.0,
    args,
  )
  m_canvas__quick_reject_float_float_float_float_edge_type.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_canvas__quick_reject_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(Landroid/graphics/RectF;)Z", false,
)

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.RectF)>
pub fn[T : IsRectF] Canvas::quick_reject_rect_f(
  self : Canvas,
  rect : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_canvas__quick_reject_rect_f.invoke_bool_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
  )
  value
}

///|
pub fn Canvas::quick_reject_rect_f_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_canvas__quick_reject_rect_f_edge_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(Landroid/graphics/RectF;Landroid/graphics/Canvas$EdgeType;)Z",
  false,
)

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.RectF,%20android.graphics.Canvas.EdgeType)>
pub fn[T0 : IsRectF, T1 : IsCanvas_EdgeType] Canvas::quick_reject_rect_f_edge_type(
  self : Canvas,
  rect : T0,
  type_ : T1,
) -> Bool {
  let args = m_canvas__quick_reject_rect_f_edge_type.borrow_args(2)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_canvas_edge_type().as_jobject()
  args.set_obj(1, held1)
  let value = m_canvas__quick_reject_rect_f_edge_type.invoke_bool(self.0, args)
  m_canvas__quick_reject_rect_f_edge_type.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__quick_reject_ret_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"quickReject", b"(Landroid/graphics/Path;)Z", false,
)

///|
/// Return true if the specified path, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.Path)>
pub fn[T : IsPath] Canvas::quick_reject_ret_bool(
  self : Canvas,
  path : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_canvas__quick_reject_ret_bool.invoke_bool_obj(
    self.0,
    path.as_path().as_jobject(),
  )
  value
}

///|
pub fn Canvas::quick_reject_ret_bool_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_canvas__restore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"restore", b"()V", false,
)

///|
/// This call balances a previous call to save(), and is used to remove all modifications to the matrix/clip state since the last save call.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#restore()>
pub fn Canvas::restore(self : Canvas) -> Unit {
  m_canvas__restore.invoke_void_0(self.0)
}

///|
let m_canvas__restore_to_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"restoreToCount", b"(I)V", false,
)

///|
/// Efficient way to pop any calls to save() that happened after the save count reached saveCount.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#restoreToCount(int)>
pub fn Canvas::restore_to_count(self : Canvas, save_count : Int32) -> Unit {
  m_canvas__restore_to_count.invoke_void_i32(self.0, save_count)
}

///|
let m_canvas__rotate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"rotate", b"(F)V", false,
)

///|
/// Preconcat the current matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#rotate(float)>
pub fn Canvas::rotate(self : Canvas, degrees : Float) -> Unit {
  m_canvas__rotate.invoke_void_f32(self.0, degrees)
}

///|
let m_canvas__rotate_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"rotate", b"(FFF)V", false,
)

///|
/// Preconcat the current matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#rotate(float,%20float,%20float)>
pub fn Canvas::rotate_float_float(
  self : Canvas,
  degrees : Float,
  px : Float,
  py : Float,
) -> Unit {
  let args = m_canvas__rotate_float_float.borrow_args(3)
  args.set_f32(0, degrees)
  args.set_f32(1, px)
  args.set_f32(2, py)
  m_canvas__rotate_float_float.invoke_void(self.0, args)
  m_canvas__rotate_float_float.release_args()
}

///|
let m_canvas__save : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"save", b"()I", false,
)

///|
/// Saves the current matrix and clip onto a private stack.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#save()>
pub fn Canvas::save(self : Canvas) -> Int32 {
  let value = m_canvas__save.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__save_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getSaveCount", b"()I", false,
)

///|
/// Returns the number of matrix/clip states on the Canvas' private stack.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getSaveCount()>
pub fn Canvas::save_count(self : Canvas) -> Int32 {
  let value = m_canvas__save_count.invoke_i32_0(self.0)
  value
}

///|
let m_canvas__save_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayer", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I",
  false,
)

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(android.graphics.RectF,%20android.graphics.Paint,%20int)>
pub fn[T0 : IsRectF, T1 : IsPaint] Canvas::save_layer(
  self : Canvas,
  bounds : T0?,
  paint : T1?,
  save_flags : Int32,
) -> Int32 {
  let args = m_canvas__save_layer.borrow_args(3)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, save_flags)
  let value = m_canvas__save_layer.invoke_i32(self.0, args)
  m_canvas__save_layer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__save_layer_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayerAlpha", b"(Landroid/graphics/RectF;II)I",
  false,
)

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(android.graphics.RectF,%20int,%20int)>
pub fn[T : IsRectF] Canvas::save_layer_alpha(
  self : Canvas,
  bounds : T?,
  alpha : Int32,
  save_flags : Int32,
) -> Int32 {
  let args = m_canvas__save_layer_alpha.borrow_args(3)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, alpha)
  args.set_i32(2, save_flags)
  let value = m_canvas__save_layer_alpha.invoke_i32(self.0, args)
  m_canvas__save_layer_alpha.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_canvas__save_layer_alpha_float_float_float_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayerAlpha", b"(FFFFI)I", false,
)

///|
/// Convenience for `#saveLayerAlpha(RectF, int)` that takes the four float coordinates of the bounds rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(float,%20float,%20float,%20float,%20int)>
pub fn Canvas::save_layer_alpha_float_float_float_float_int(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  alpha : Int32,
) -> Int32 {
  let args = m_canvas__save_layer_alpha_float_float_float_float_int.borrow_args(
    5,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_i32(4, alpha)
  let value = m_canvas__save_layer_alpha_float_float_float_float_int.invoke_i32(
    self.0,
    args,
  )
  m_canvas__save_layer_alpha_float_float_float_float_int.release_args()
  value
}

///|
let m_canvas__save_layer_alpha_float_float_float_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayerAlpha", b"(FFFFII)I", false,
)

///|
/// Helper for saveLayerAlpha() that takes 4 values instead of a RectF.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(float,%20float,%20float,%20float,%20int,%20int)>
pub fn Canvas::save_layer_alpha_float_float_float_float_int_int(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  alpha : Int32,
  save_flags : Int32,
) -> Int32 {
  let args = m_canvas__save_layer_alpha_float_float_float_float_int_int.borrow_args(
    6,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  args.set_i32(4, alpha)
  args.set_i32(5, save_flags)
  let value = m_canvas__save_layer_alpha_float_float_float_float_int_int.invoke_i32(
    self.0,
    args,
  )
  m_canvas__save_layer_alpha_float_float_float_float_int_int.release_args()
  value
}

///|
let m_canvas__save_layer_alpha_ret_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayerAlpha", b"(Landroid/graphics/RectF;I)I",
  false,
)

///|
/// Convenience for `#saveLayer(RectF, Paint)` but instead of taking a entire Paint object it takes only the `alpha` parameter.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(android.graphics.RectF,%20int)>
pub fn[T : IsRectF] Canvas::save_layer_alpha_ret_int(
  self : Canvas,
  bounds : T?,
  alpha : Int32,
) -> Int32 {
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  let value = m_canvas__save_layer_alpha_ret_int.invoke_i32_obj_i32(
    self.0,
    held0,
    alpha,
  )
  value
}

///|
let m_canvas__save_layer_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayer", b"(FFFFLandroid/graphics/Paint;)I", false,
)

///|
/// Convenience for `#saveLayer(RectF, Paint)` that takes the four float coordinates of the bounds rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] Canvas::save_layer_float_float_float_float_paint(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T?,
) -> Int32 {
  let args = m_canvas__save_layer_float_float_float_float_paint.borrow_args(5)
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_canvas__save_layer_float_float_float_float_paint.invoke_i32(
    self.0,
    args,
  )
  m_canvas__save_layer_float_float_float_float_paint.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_canvas__save_layer_float_float_float_float_paint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayer", b"(FFFFLandroid/graphics/Paint;I)I",
  false,
)

///|
/// Helper version of saveLayer() that takes 4 values rather than a RectF.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(float,%20float,%20float,%20float,%20android.graphics.Paint,%20int)>
pub fn[T : IsPaint] Canvas::save_layer_float_float_float_float_paint_int(
  self : Canvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T?,
  save_flags : Int32,
) -> Int32 {
  let args = m_canvas__save_layer_float_float_float_float_paint_int.borrow_args(
    6,
  )
  args.set_f32(0, left)
  args.set_f32(1, top)
  args.set_f32(2, right)
  args.set_f32(3, bottom)
  let held4 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, save_flags)
  let value = m_canvas__save_layer_float_float_float_float_paint_int.invoke_i32(
    self.0,
    args,
  )
  m_canvas__save_layer_float_float_float_float_paint_int.release_args()
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_canvas__save_layer_ret_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"saveLayer", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;)I",
  false,
)

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen rendering target.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] Canvas::save_layer_ret_int(
  self : Canvas,
  bounds : T0?,
  paint : T1?,
) -> Int32 {
  let args = m_canvas__save_layer_ret_int.borrow_args(2)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_canvas__save_layer_ret_int.invoke_i32(self.0, args)
  m_canvas__save_layer_ret_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_canvas__scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"scale", b"(FF)V", false,
)

///|
/// Preconcat the current matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#scale(float,%20float)>
pub fn Canvas::scale(self : Canvas, sx : Float, sy : Float) -> Unit {
  m_canvas__scale.invoke_void_f32_f32(self.0, sx, sy)
}

///|
let m_canvas__scale_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"scale", b"(FFFF)V", false,
)

///|
/// Preconcat the current matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#scale(float,%20float,%20float,%20float)>
pub fn Canvas::scale_float_float(
  self : Canvas,
  sx : Float,
  sy : Float,
  px : Float,
  py : Float,
) -> Unit {
  m_canvas__scale_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    sx,
    sy,
    px,
    py,
  )
}

///|
let m_canvas__set_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"setBitmap", b"(Landroid/graphics/Bitmap;)V", false,
)

///|
/// Specify a bitmap for the canvas to draw into.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setBitmap(android.graphics.Bitmap)>
pub fn[T : IsBitmap] Canvas::set_bitmap(self : Canvas, bitmap : T?) -> Unit {
  let held0 = match bitmap {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  m_canvas__set_bitmap.invoke_void_obj(self.0, held0)
}

///|
let m_canvas__set_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"setDensity", b"(I)V", false,
)

///|
/// Specifies the density for this Canvas' backing bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setDensity(int)>
pub fn Canvas::set_density(self : Canvas, density : Int32) -> Unit {
  m_canvas__set_density.invoke_void_i32(self.0, density)
}

///|
let m_canvas__set_draw_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"setDrawFilter", b"(Landroid/graphics/DrawFilter;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setDrawFilter(android.graphics.DrawFilter)>
pub fn[T : IsDrawFilter] Canvas::set_draw_filter(
  self : Canvas,
  filter : T?,
) -> Unit {
  let held0 = match filter {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_draw_filter().as_jobject()
  }
  m_canvas__set_draw_filter.invoke_void_obj(self.0, held0)
}

///|
let m_canvas__set_matrix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"setMatrix", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Completely replace the current matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] Canvas::set_matrix(self : Canvas, matrix : T?) -> Unit {
  let held0 = match matrix {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_matrix().as_jobject()
  }
  m_canvas__set_matrix.invoke_void_obj(self.0, held0)
}

///|
let m_canvas__skew : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"skew", b"(FF)V", false,
)

///|
/// Preconcat the current matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#skew(float,%20float)>
pub fn Canvas::skew(self : Canvas, sx : Float, sy : Float) -> Unit {
  m_canvas__skew.invoke_void_f32_f32(self.0, sx, sy)
}

///|
let m_canvas__translate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"translate", b"(FF)V", false,
)

///|
/// Preconcat the current matrix with the specified translation
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#translate(float,%20float)>
pub fn Canvas::translate(self : Canvas, dx : Float, dy : Float) -> Unit {
  m_canvas__translate.invoke_void_f32_f32(self.0, dx, dy)
}

///|
let m_canvas__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Canvas", b"getWidth", b"()I", false,
)

///|
/// Returns the width of the current drawing layer
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getWidth()>
pub fn Canvas::width(self : Canvas) -> Int32 {
  let value = m_canvas__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Canvas::cast(obj : T) -> Canvas? {
  @JniRuntime.cast(obj.as_jobject())
}
