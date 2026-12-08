///|
/// A Canvas implementation that records view system drawing operations for deferred rendering.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas>
/// java: android.graphics.RecordingCanvas
pub struct RecordingCanvas(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecordingCanvas with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecordingCanvas with fn from_jobject(obj) {
  RecordingCanvas(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecordingCanvas with fn static_class_name() {
  Some(b"android/graphics/RecordingCanvas")
}

///|
pub impl Eq for RecordingCanvas with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecordingCanvas with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecordingCanvas with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecordingCanvas with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecordingCanvas with Eq::{equal, not_equal}

///|
pub extend RecordingCanvas with Hash::{hash_combine, hash}

///|
pub extend RecordingCanvas with Show::{output, to_string}

///|
pub impl @debug.Debug for RecordingCanvas with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecordingCanvas",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecordingCanvas with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecordingCanvas {
  fn as_recording_canvas(Self) -> RecordingCanvas
}

///|
pub impl IsRecordingCanvas for RecordingCanvas with fn as_recording_canvas(self) {
  self
}

///|
pub extend RecordingCanvas with IsRecordingCanvas::{as_recording_canvas}

///|
pub impl IsCanvas for RecordingCanvas with fn as_canvas(self) {
  Canvas::from_jobject(self.0)
}

///|
pub extend RecordingCanvas with IsCanvas::{as_canvas}

///|
pub impl @JavaLang.IsObject for RecordingCanvas with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecordingCanvas with @JavaLang.IsObject::{as_object}

///|
let m_recording_canvas__disable_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"disableZ", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#disableZ()>
pub fn RecordingCanvas::disable_z(
  self : RecordingCanvas,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__disable_z.invoke_void_0(self.0)
}

///|
pub fn RecordingCanvas::disable_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawArc", b"(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawArc(android.graphics.RectF,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T4 : IsPaint] RecordingCanvas::draw_arc(
  self : RecordingCanvas,
  oval : T0,
  start_angle : Float,
  sweep_angle : Float,
  use_center : Bool,
  paint : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_arc.borrow_args(5)
  let held0 = oval.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, start_angle)
  args.set_f32(2, sweep_angle)
  args.set_bool(3, use_center)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_recording_canvas__draw_arc.invoke_void(self.0, args)
  m_recording_canvas__draw_arc.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
}

///|
pub fn RecordingCanvas::draw_arc_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_arc_float_float_float_float_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawArc", b"(FFFFFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawArc(float,%20float,%20float,%20float,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_arc_float_float_float_float_float_float_bool_paint(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  start_angle : Float,
  sweep_angle : Float,
  use_center : Bool,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_arc_float_float_float_float_float_float_bool_paint.borrow_args(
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
  m_recording_canvas__draw_arc_float_float_float_float_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_arc_float_float_float_float_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held7)
}

///|
pub fn RecordingCanvas::draw_arc_float_float_float_float_float_float_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawARGB", b"(IIII)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawARGB(int,%20int,%20int,%20int)>
pub fn RecordingCanvas::draw_argb(
  self : RecordingCanvas,
  a : Int32,
  r : Int32,
  g : Int32,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_argb.invoke_void_i32_i32_i32_i32(self.0, a, r, g, b)
}

///|
pub fn RecordingCanvas::draw_argb_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Matrix,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsMatrix, T2 : IsPaint] RecordingCanvas::draw_bitmap(
  self : RecordingCanvas,
  bitmap : T0,
  matrix : T1,
  paint : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = matrix.as_matrix().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_recording_canvas__draw_bitmap.invoke_void(self.0, args)
  m_recording_canvas__draw_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_bitmap_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"([IIIFFIIZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(int[],%20int,%20int,%20float,%20float,%20int,%20int,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_bitmap_array_int_int_int_float_float_int_int_bool_paint(
  self : RecordingCanvas,
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Float,
  y : Float,
  width : Int32,
  height : Int32,
  has_alpha : Bool,
  paint : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.borrow_args(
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
  m_recording_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_bitmap_array_int_int_int_float_float_int_int_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn RecordingCanvas::draw_bitmap_array_int_int_int_float_float_int_int_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"([IIIIIIIZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(int[],%20int,%20int,%20int,%20int,%20int,%20int,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_bitmap_array_int_int_int_int_int_int_int_bool_paint(
  self : RecordingCanvas,
  colors : @JniRuntime.JIntArray,
  offset : Int32,
  stride : Int32,
  x : Int32,
  y : Int32,
  width : Int32,
  height : Int32,
  has_alpha : Bool,
  paint : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.borrow_args(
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
  m_recording_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_bitmap_array_int_int_int_int_int_int_int_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn RecordingCanvas::draw_bitmap_array_int_int_int_int_int_int_int_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(android.graphics.Bitmap,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T3 : IsPaint] RecordingCanvas::draw_bitmap_float_float_paint(
  self : RecordingCanvas,
  bitmap : T0,
  left : Float,
  top : Float,
  paint : T3?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_float_float_paint.borrow_args(4)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, left)
  args.set_f32(2, top)
  let held3 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(3, held3)
  m_recording_canvas__draw_bitmap_float_float_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_bitmap_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_bitmap_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_mesh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmapMesh", b"(Landroid/graphics/Bitmap;II[FI[IILandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmapMesh(android.graphics.Bitmap,%20int,%20int,%20float[],%20int,%20int[],%20int,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T7 : IsPaint] RecordingCanvas::draw_bitmap_mesh(
  self : RecordingCanvas,
  bitmap : T0,
  mesh_width : Int32,
  mesh_height : Int32,
  verts : @JniRuntime.JFloatArray,
  vert_offset : Int32,
  colors : @JniRuntime.JIntArray?,
  color_offset : Int32,
  paint : T7?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_mesh.borrow_args(8)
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
  m_recording_canvas__draw_bitmap_mesh.invoke_void(self.0, args)
  m_recording_canvas__draw_bitmap_mesh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
}

///|
pub fn RecordingCanvas::draw_bitmap_mesh_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_rect_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsRect, T2 : IsRectF, T3 : IsPaint] RecordingCanvas::draw_bitmap_rect_rect_f_paint(
  self : RecordingCanvas,
  bitmap : T0,
  src : T1?,
  dst : T2,
  paint : T3?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_rect_rect_f_paint.borrow_args(4)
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
  m_recording_canvas__draw_bitmap_rect_rect_f_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_bitmap_rect_rect_f_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_bitmap_rect_rect_f_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_bitmap_rect_rect_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawBitmap", b"(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawBitmap(android.graphics.Bitmap,%20android.graphics.Rect,%20android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsBitmap, T1 : IsRect, T2 : IsRect, T3 : IsPaint] RecordingCanvas::draw_bitmap_rect_rect_paint(
  self : RecordingCanvas,
  bitmap : T0,
  src : T1?,
  dst : T2,
  paint : T3?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_bitmap_rect_rect_paint.borrow_args(4)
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
  m_recording_canvas__draw_bitmap_rect_rect_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_bitmap_rect_rect_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_bitmap_rect_rect_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_circle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawCircle", b"(FFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawCircle(float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_circle(
  self : RecordingCanvas,
  cx : Float,
  cy : Float,
  radius : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_circle.borrow_args(4)
  args.set_f32(0, cx)
  args.set_f32(1, cy)
  args.set_f32(2, radius)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_recording_canvas__draw_circle.invoke_void(self.0, args)
  m_recording_canvas__draw_circle.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_circle_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawColor", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawColor(int)>
pub fn RecordingCanvas::draw_color(
  self : RecordingCanvas,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_color.invoke_void_i32(self.0, color)
}

///|
pub fn RecordingCanvas::draw_color_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_color_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawColor", b"(ILandroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawColor(int,%20android.graphics.BlendMode)>
pub fn[T : IsBlendMode] RecordingCanvas::draw_color_blend_mode(
  self : RecordingCanvas,
  color : Int32,
  mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_color_blend_mode.invoke_void_i32_obj(
    self.0,
    color,
    mode.as_blend_mode().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_color_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_color_long_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawColor", b"(JLandroid/graphics/BlendMode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawColor(long,%20android.graphics.BlendMode)>
pub fn[T : IsBlendMode] RecordingCanvas::draw_color_long_blend_mode(
  self : RecordingCanvas,
  color : Int64,
  mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_color_long_blend_mode.borrow_args(2)
  args.set_i64(0, color)
  let held1 = mode.as_blend_mode().as_jobject()
  args.set_obj(1, held1)
  m_recording_canvas__draw_color_long_blend_mode.invoke_void(self.0, args)
  m_recording_canvas__draw_color_long_blend_mode.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn RecordingCanvas::draw_color_long_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_color_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawColor", b"(ILandroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawColor(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : IsPorterDuff_Mode] RecordingCanvas::draw_color_mode(
  self : RecordingCanvas,
  color : Int32,
  mode : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_color_mode.invoke_void_i32_obj(
    self.0,
    color,
    mode.as_porter_duff_mode().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_color_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_double_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawDoubleRoundRect", b"(Landroid/graphics/RectF;[FLandroid/graphics/RectF;[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawDoubleRoundRect(android.graphics.RectF,%20float[],%20android.graphics.RectF,%20float[],%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T2 : IsRectF, T4 : IsPaint] RecordingCanvas::draw_double_round_rect(
  self : RecordingCanvas,
  outer : T0,
  outer_radii : @JniRuntime.JFloatArray,
  inner : T2,
  inner_radii : @JniRuntime.JFloatArray,
  paint : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_double_round_rect.borrow_args(5)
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
  m_recording_canvas__draw_double_round_rect.invoke_void(self.0, args)
  m_recording_canvas__draw_double_round_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn RecordingCanvas::draw_double_round_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawDoubleRoundRect", b"(Landroid/graphics/RectF;FFLandroid/graphics/RectF;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawDoubleRoundRect(android.graphics.RectF,%20float,%20float,%20android.graphics.RectF,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T3 : IsRectF, T6 : IsPaint] RecordingCanvas::draw_double_round_rect_float_float_rect_f_float_float_paint(
  self : RecordingCanvas,
  outer : T0,
  outer_rx : Float,
  outer_ry : Float,
  inner : T3,
  inner_rx : Float,
  inner_ry : Float,
  paint : T6,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.borrow_args(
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
  m_recording_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_double_round_rect_float_float_rect_f_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
pub fn RecordingCanvas::draw_double_round_rect_float_float_rect_f_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_glyphs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawGlyphs", b"([II[FIILandroid/graphics/fonts/Font;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawGlyphs(int[],%20int,%20float[],%20int,%20int,%20android.graphics.fonts.Font,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_glyphs(
  self : RecordingCanvas,
  glyph_ids : @JniRuntime.JIntArray,
  glyph_id_offset : Int32,
  positions : @JniRuntime.JFloatArray,
  position_offset : Int32,
  glyph_count : Int32,
  font : @JniRuntime.JObject,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_recording_canvas__draw_glyphs.borrow_args(7)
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
  m_recording_canvas__draw_glyphs.invoke_void(self.0, args)
  m_recording_canvas__draw_glyphs.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held6)
}

///|
pub fn RecordingCanvas::draw_glyphs_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_recording_canvas__draw_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawLine", b"(FFFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawLine(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_line(
  self : RecordingCanvas,
  start_x : Float,
  start_y : Float,
  stop_x : Float,
  stop_y : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_line.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    start_x,
    start_y,
    stop_x,
    stop_y,
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_line_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawLines", b"([FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawLines(float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_lines(
  self : RecordingCanvas,
  pts : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_lines.invoke_void_obj_obj(
    self.0,
    pts.as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_lines_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_lines_int_int_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawLines", b"([FIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawLines(float[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_lines_int_int_paint(
  self : RecordingCanvas,
  pts : @JniRuntime.JFloatArray,
  offset : Int32,
  count : Int32,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_lines_int_int_paint.borrow_args(4)
  let held0 = pts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_recording_canvas__draw_lines_int_int_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_lines_int_int_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_lines_int_int_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_mesh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawMesh", b"(Landroid/graphics/Mesh;Landroid/graphics/BlendMode;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawMesh(android.graphics.Mesh,%20android.graphics.BlendMode,%20android.graphics.Paint)>
pub fn[T0 : IsMesh, T1 : IsBlendMode, T2 : IsPaint] RecordingCanvas::draw_mesh(
  self : RecordingCanvas,
  mesh : T0,
  blend_mode : T1?,
  paint : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_recording_canvas__draw_mesh.borrow_args(3)
  let held0 = mesh.as_mesh().as_jobject()
  args.set_obj(0, held0)
  let held1 = match blend_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_blend_mode().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_recording_canvas__draw_mesh.invoke_void(self.0, args)
  m_recording_canvas__draw_mesh.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_mesh_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recording_canvas__draw_oval : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawOval", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawOval(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] RecordingCanvas::draw_oval(
  self : RecordingCanvas,
  oval : T0,
  paint : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_oval.invoke_void_obj_obj(
    self.0,
    oval.as_rect_f().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_oval_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_oval_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawOval", b"(FFFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawOval(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_oval_float_float_float_float_paint(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_oval_float_float_float_float_paint.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    left,
    top,
    right,
    bottom,
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_oval_float_float_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPaint", b"(Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPaint(android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_paint(
  self : RecordingCanvas,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_paint.invoke_void_obj(
    self.0,
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_patch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPatch", b"(Landroid/graphics/NinePatch;Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPatch(android.graphics.NinePatch,%20android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsNinePatch, T1 : IsRect, T2 : IsPaint] RecordingCanvas::draw_patch(
  self : RecordingCanvas,
  patch : T0,
  dst : T1,
  paint : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_patch.borrow_args(3)
  let held0 = patch.as_nine_patch().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_recording_canvas__draw_patch.invoke_void(self.0, args)
  m_recording_canvas__draw_patch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_patch_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_patch_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPatch", b"(Landroid/graphics/NinePatch;Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPatch(android.graphics.NinePatch,%20android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsNinePatch, T1 : IsRectF, T2 : IsPaint] RecordingCanvas::draw_patch_rect_f_paint(
  self : RecordingCanvas,
  patch : T0,
  dst : T1,
  paint : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_patch_rect_f_paint.borrow_args(3)
  let held0 = patch.as_nine_patch().as_jobject()
  args.set_obj(0, held0)
  let held1 = dst.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let held2 = match paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(2, held2)
  m_recording_canvas__draw_patch_rect_f_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_patch_rect_f_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_patch_rect_f_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPath", b"(Landroid/graphics/Path;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPath(android.graphics.Path,%20android.graphics.Paint)>
pub fn[T0 : IsPath, T1 : IsPaint] RecordingCanvas::draw_path(
  self : RecordingCanvas,
  path : T0,
  paint : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_path.invoke_void_obj_obj(
    self.0,
    path.as_path().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_path_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPicture", b"(Landroid/graphics/Picture;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPicture(android.graphics.Picture)>
pub fn[T : IsPicture] RecordingCanvas::draw_picture(
  self : RecordingCanvas,
  picture : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_picture.invoke_void_obj(
    self.0,
    picture.as_picture().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_picture_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_picture_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPicture", b"(Landroid/graphics/Picture;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPicture(android.graphics.Picture,%20android.graphics.Rect)>
pub fn[T0 : IsPicture, T1 : IsRect] RecordingCanvas::draw_picture_rect(
  self : RecordingCanvas,
  picture : T0,
  dst : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_picture_rect.invoke_void_obj_obj(
    self.0,
    picture.as_picture().as_jobject(),
    dst.as_rect().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_picture_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_picture_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPicture", b"(Landroid/graphics/Picture;Landroid/graphics/RectF;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPicture(android.graphics.Picture,%20android.graphics.RectF)>
pub fn[T0 : IsPicture, T1 : IsRectF] RecordingCanvas::draw_picture_rect_f(
  self : RecordingCanvas,
  picture : T0,
  dst : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_picture_rect_f.invoke_void_obj_obj(
    self.0,
    picture.as_picture().as_jobject(),
    dst.as_rect_f().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_picture_rect_f_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPoint", b"(FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPoint(float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_point(
  self : RecordingCanvas,
  x : Float,
  y : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_point.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_recording_canvas__draw_point.invoke_void(self.0, args)
  m_recording_canvas__draw_point.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_point_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPoints", b"([FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPoints(float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_points(
  self : RecordingCanvas,
  pts : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_points.invoke_void_obj_obj(
    self.0,
    pts.as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_points_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_points_int_int_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPoints", b"([FIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPoints(float[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_points_int_int_paint(
  self : RecordingCanvas,
  pts : @JniRuntime.JFloatArray,
  offset : Int32,
  count : Int32,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_points_int_int_paint.borrow_args(4)
  let held0 = pts.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_recording_canvas__draw_points_int_int_paint.invoke_void(self.0, args)
  m_recording_canvas__draw_points_int_int_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_points_int_int_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_pos_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPosText", b"(Ljava/lang/String;[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPosText(java.lang.String,%20float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_pos_text(
  self : RecordingCanvas,
  text : String,
  pos : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_pos_text.borrow_args(3)
  args.set_string(0, text)
  let held1 = pos.as_jobject()
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_recording_canvas__draw_pos_text.invoke_void(self.0, args)
  args.drop_locals()
  m_recording_canvas__draw_pos_text.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn RecordingCanvas::draw_pos_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_pos_text_array_char_int_int_array_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawPosText", b"([CII[FLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawPosText(char[],%20int,%20int,%20float[],%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_pos_text_array_char_int_int_array_float_paint(
  self : RecordingCanvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  pos : @JniRuntime.JFloatArray,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_pos_text_array_char_int_int_array_float_paint.borrow_args(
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
  m_recording_canvas__draw_pos_text_array_char_int_int_array_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_pos_text_array_char_int_int_array_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn RecordingCanvas::draw_pos_text_array_char_int_int_array_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRect", b"(Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRect(android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsRect, T1 : IsPaint] RecordingCanvas::draw_rect(
  self : RecordingCanvas,
  r : T0,
  paint : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_rect.invoke_void_obj_obj(
    self.0,
    r.as_rect().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_rect_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRect", b"(FFFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRect(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_rect_float_float_float_float_paint(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_rect_float_float_float_float_paint.invoke_void_f32_f32_f32_f32_obj(
    self.0,
    left,
    top,
    right,
    bottom,
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_rect_float_float_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_rect_rect_f_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRect", b"(Landroid/graphics/RectF;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRect(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] RecordingCanvas::draw_rect_rect_f_paint(
  self : RecordingCanvas,
  rect : T0,
  paint : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_rect_rect_f_paint.invoke_void_obj_obj(
    self.0,
    rect.as_rect_f().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_rect_rect_f_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRegion", b"(Landroid/graphics/Region;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRegion(android.graphics.Region,%20android.graphics.Paint)>
pub fn[T0 : IsRegion, T1 : IsPaint] RecordingCanvas::draw_region(
  self : RecordingCanvas,
  region : T0,
  paint : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_recording_canvas__draw_region.invoke_void_obj_obj(
    self.0,
    region.as_region().as_jobject(),
    paint.as_paint().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_region_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_recording_canvas__draw_render_node : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRenderNode", b"(Landroid/graphics/RenderNode;)V",
  false,
)

///|
/// Draws the specified display list onto this canvas.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRenderNode(android.graphics.RenderNode)>
pub fn[T : IsRenderNode] RecordingCanvas::draw_render_node(
  self : RecordingCanvas,
  render_node : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__draw_render_node.invoke_void_obj(
    self.0,
    render_node.as_render_node().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::draw_render_node_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_rgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRGB", b"(III)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRGB(int,%20int,%20int)>
pub fn RecordingCanvas::draw_rgb(
  self : RecordingCanvas,
  r : Int32,
  g : Int32,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_rgb.borrow_args(3)
  args.set_i32(0, r)
  args.set_i32(1, g)
  args.set_i32(2, b)
  m_recording_canvas__draw_rgb.invoke_void(self.0, args)
  m_recording_canvas__draw_rgb.release_args()
}

///|
pub fn RecordingCanvas::draw_rgb_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_round_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRoundRect", b"(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRoundRect(android.graphics.RectF,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T3 : IsPaint] RecordingCanvas::draw_round_rect(
  self : RecordingCanvas,
  rect : T0,
  rx : Float,
  ry : Float,
  paint : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_round_rect.borrow_args(4)
  let held0 = rect.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, rx)
  args.set_f32(2, ry)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_recording_canvas__draw_round_rect.invoke_void(self.0, args)
  m_recording_canvas__draw_round_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_round_rect_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_round_rect_float_float_float_float_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawRoundRect", b"(FFFFFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawRoundRect(float,%20float,%20float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_round_rect_float_float_float_float_float_float_paint(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  rx : Float,
  ry : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_round_rect_float_float_float_float_float_float_paint.borrow_args(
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
  m_recording_canvas__draw_round_rect_float_float_float_float_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_round_rect_float_float_float_float_float_float_paint.release_args()
  @JniRuntime.keepalive(held6)
}

///|
pub fn RecordingCanvas::draw_round_rect_float_float_float_float_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawText", b"(Ljava/lang/String;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawText(java.lang.String,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_text(
  self : RecordingCanvas,
  text : String,
  x : Float,
  y : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text.borrow_args(4)
  args.set_string(0, text)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_recording_canvas__draw_text.invoke_void(self.0, args)
  args.drop_locals()
  m_recording_canvas__draw_text.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn RecordingCanvas::draw_text_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_array_char_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawText", b"([CIIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawText(char[],%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_text_array_char_int_int_float_float_paint(
  self : RecordingCanvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  x : Float,
  y : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_array_char_int_int_float_float_paint.borrow_args(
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
  m_recording_canvas__draw_text_array_char_int_int_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_text_array_char_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
pub fn RecordingCanvas::draw_text_array_char_int_int_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_char_sequence_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawText", b"(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawText(java.lang.CharSequence,%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : @JavaLang.ToCharSequence, T5 : IsPaint] RecordingCanvas::draw_text_char_sequence_int_int_float_float_paint(
  self : RecordingCanvas,
  text : T0,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  paint : T5,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_char_sequence_int_int_float_float_paint.borrow_args(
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
  m_recording_canvas__draw_text_char_sequence_int_int_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_text_char_sequence_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held5)
}

///|
pub fn RecordingCanvas::draw_text_char_sequence_int_int_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_int_int_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawText", b"(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawText(java.lang.String,%20int,%20int,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_text_int_int_float_float_paint(
  self : RecordingCanvas,
  text : String,
  start : Int32,
  end : Int32,
  x : Float,
  y : Float,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_int_int_float_float_paint.borrow_args(
    6,
  )
  args.set_string(0, text)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_f32(3, x)
  args.set_f32(4, y)
  let held5 = paint.as_paint().as_jobject()
  args.set_obj(5, held5)
  m_recording_canvas__draw_text_int_int_float_float_paint.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_recording_canvas__draw_text_int_int_float_float_paint.release_args()
  @JniRuntime.keepalive(held5)
}

///|
pub fn RecordingCanvas::draw_text_int_int_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_on_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawTextOnPath", b"(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawTextOnPath(java.lang.String,%20android.graphics.Path,%20float,%20float,%20android.graphics.Paint)>
pub fn[T1 : IsPath, T4 : IsPaint] RecordingCanvas::draw_text_on_path(
  self : RecordingCanvas,
  text : String,
  path : T1,
  h_offset : Float,
  v_offset : Float,
  paint : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_on_path.borrow_args(5)
  args.set_string(0, text)
  let held1 = path.as_path().as_jobject()
  args.set_obj(1, held1)
  args.set_f32(2, h_offset)
  args.set_f32(3, v_offset)
  let held4 = paint.as_paint().as_jobject()
  args.set_obj(4, held4)
  m_recording_canvas__draw_text_on_path.invoke_void(self.0, args)
  args.drop_locals()
  m_recording_canvas__draw_text_on_path.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn RecordingCanvas::draw_text_on_path_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawTextOnPath", b"([CIILandroid/graphics/Path;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawTextOnPath(char[],%20int,%20int,%20android.graphics.Path,%20float,%20float,%20android.graphics.Paint)>
pub fn[T3 : IsPath, T6 : IsPaint] RecordingCanvas::draw_text_on_path_array_char_int_int_path_float_float_paint(
  self : RecordingCanvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  path : T3,
  h_offset : Float,
  v_offset : Float,
  paint : T6,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.borrow_args(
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
  m_recording_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_text_on_path_array_char_int_int_path_float_float_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
pub fn RecordingCanvas::draw_text_on_path_array_char_int_int_path_float_float_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawTextRun", b"(Landroid/graphics/text/MeasuredText;IIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawTextRun(android.graphics.text.MeasuredText,%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : @AndroidGraphicsText.IsMeasuredText, T8 : IsPaint] RecordingCanvas::draw_text_run(
  self : RecordingCanvas,
  measured_text : T0,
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
  let args = m_recording_canvas__draw_text_run.borrow_args(9)
  let held0 = measured_text.as_measured_text().as_jobject()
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
  m_recording_canvas__draw_text_run.invoke_void(self.0, args)
  m_recording_canvas__draw_text_run.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn RecordingCanvas::draw_text_run_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawTextRun", b"([CIIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawTextRun(char[],%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::draw_text_run_array_char_int_int_int_int_float_float_bool_paint(
  self : RecordingCanvas,
  text : @JniRuntime.JCharArray,
  index : Int32,
  count : Int32,
  context_index : Int32,
  context_count : Int32,
  x : Float,
  y : Float,
  is_rtl : Bool,
  paint : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.borrow_args(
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
  m_recording_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_text_run_array_char_int_int_int_int_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn RecordingCanvas::draw_text_run_array_char_int_int_int_int_float_float_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawTextRun", b"(Ljava/lang/CharSequence;IIIIFFZLandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawTextRun(java.lang.CharSequence,%20int,%20int,%20int,%20int,%20float,%20float,%20boolean,%20android.graphics.Paint)>
pub fn[T0 : @JavaLang.ToCharSequence, T8 : IsPaint] RecordingCanvas::draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint(
  self : RecordingCanvas,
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
  let args = m_recording_canvas__draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint.borrow_args(
    9,
  )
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
  m_recording_canvas__draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint.invoke_void(
    self.0,
    args,
  )
  m_recording_canvas__draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held8)
}

///|
pub fn RecordingCanvas::draw_text_run_char_sequence_int_int_int_int_float_float_bool_paint_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__draw_vertices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"drawVertices", b"(Landroid/graphics/Canvas$VertexMode;I[FI[FI[II[SIILandroid/graphics/Paint;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#drawVertices(android.graphics.Canvas.VertexMode,%20int,%20float[],%20int,%20float[],%20int,%20int[],%20int,%20short[],%20int,%20int,%20android.graphics.Paint)>
pub fn[T0 : IsCanvas_VertexMode, T11 : IsPaint] RecordingCanvas::draw_vertices(
  self : RecordingCanvas,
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
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recording_canvas__draw_vertices.borrow_args(12)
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
  m_recording_canvas__draw_vertices.invoke_void(self.0, args)
  m_recording_canvas__draw_vertices.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  @JniRuntime.keepalive(held11)
}

///|
pub fn RecordingCanvas::draw_vertices_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__enable_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"enableZ", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#enableZ()>
pub fn RecordingCanvas::enable_z(
  self : RecordingCanvas,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__enable_z.invoke_void_0(self.0)
}

///|
pub fn RecordingCanvas::enable_z_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"getHeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#getHeight()>
pub fn RecordingCanvas::height(
  self : RecordingCanvas,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__height.invoke_i32_0(self.0)
  value
}

///|
pub fn RecordingCanvas::height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__is_hardware_accelerated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"isHardwareAccelerated", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#isHardwareAccelerated()>
pub fn RecordingCanvas::is_hardware_accelerated(
  self : RecordingCanvas,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__is_hardware_accelerated.invoke_bool_0(self.0)
  value
}

///|
pub fn RecordingCanvas::is_hardware_accelerated_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"isOpaque", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#isOpaque()>
pub fn RecordingCanvas::is_opaque(
  self : RecordingCanvas,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__is_opaque.invoke_bool_0(self.0)
  value
}

///|
pub fn RecordingCanvas::is_opaque_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__maximum_bitmap_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"getMaximumBitmapHeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#getMaximumBitmapHeight()>
pub fn RecordingCanvas::maximum_bitmap_height(
  self : RecordingCanvas,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__maximum_bitmap_height.invoke_i32_0(self.0)
  value
}

///|
pub fn RecordingCanvas::maximum_bitmap_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__maximum_bitmap_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"getMaximumBitmapWidth", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#getMaximumBitmapWidth()>
pub fn RecordingCanvas::maximum_bitmap_width(
  self : RecordingCanvas,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__maximum_bitmap_width.invoke_i32_0(self.0)
  value
}

///|
pub fn RecordingCanvas::maximum_bitmap_width_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__set_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"setBitmap", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#setBitmap(android.graphics.Bitmap)>
pub fn[T : IsBitmap] RecordingCanvas::set_bitmap(
  self : RecordingCanvas,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__set_bitmap.invoke_void_obj(
    self.0,
    bitmap.as_bitmap().as_jobject(),
  )
}

///|
pub fn RecordingCanvas::set_bitmap_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__set_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"setDensity", b"(I)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#setDensity(int)>
pub fn RecordingCanvas::set_density(
  self : RecordingCanvas,
  density : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_recording_canvas__set_density.invoke_void_i32(self.0, density)
}

///|
pub fn RecordingCanvas::set_density_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recording_canvas__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RecordingCanvas", b"getWidth", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/RecordingCanvas#getWidth()>
pub fn RecordingCanvas::width(
  self : RecordingCanvas,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recording_canvas__width.invoke_i32_0(self.0)
  value
}

///|
pub fn RecordingCanvas::width_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecordingCanvas::cast(
  obj : T,
) -> RecordingCanvas? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the target density of the canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getDensity()>
pub fn RecordingCanvas::density(self : RecordingCanvas) -> Int32 {
  self.as_canvas().density()
}

///|
/// Saves the current matrix and clip onto a private stack.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#save()>
pub fn RecordingCanvas::save(self : RecordingCanvas) -> Int32 {
  self.as_canvas().save()
}

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(android.graphics.RectF,%20android.graphics.Paint,%20int)>
pub fn[T0 : IsRectF, T1 : IsPaint] RecordingCanvas::save_layer(
  self : RecordingCanvas,
  bounds : T0?,
  paint : T1?,
  save_flags : Int32,
) -> Int32 {
  self.as_canvas().save_layer(bounds, paint, save_flags)
}

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen rendering target.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(android.graphics.RectF,%20android.graphics.Paint)>
pub fn[T0 : IsRectF, T1 : IsPaint] RecordingCanvas::save_layer_ret_int(
  self : RecordingCanvas,
  bounds : T0?,
  paint : T1?,
) -> Int32 {
  self.as_canvas().save_layer_ret_int(bounds, paint)
}

///|
/// Helper version of saveLayer() that takes 4 values rather than a RectF.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(float,%20float,%20float,%20float,%20android.graphics.Paint,%20int)>
pub fn[T : IsPaint] RecordingCanvas::save_layer_float_float_float_float_paint_int(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T?,
  save_flags : Int32,
) -> Int32 {
  self
  .as_canvas()
  .save_layer_float_float_float_float_paint_int(
    left, top, right, bottom, paint, save_flags,
  )
}

///|
/// Convenience for `#saveLayer(RectF, Paint)` that takes the four float coordinates of the bounds rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayer(float,%20float,%20float,%20float,%20android.graphics.Paint)>
pub fn[T : IsPaint] RecordingCanvas::save_layer_float_float_float_float_paint(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  paint : T?,
) -> Int32 {
  self
  .as_canvas()
  .save_layer_float_float_float_float_paint(left, top, right, bottom, paint)
}

///|
/// This behaves the same as save(), but in addition it allocates and redirects drawing to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(android.graphics.RectF,%20int,%20int)>
pub fn[T : IsRectF] RecordingCanvas::save_layer_alpha(
  self : RecordingCanvas,
  bounds : T?,
  alpha : Int32,
  save_flags : Int32,
) -> Int32 {
  self.as_canvas().save_layer_alpha(bounds, alpha, save_flags)
}

///|
/// Convenience for `#saveLayer(RectF, Paint)` but instead of taking a entire Paint object it takes only the `alpha` parameter.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(android.graphics.RectF,%20int)>
pub fn[T : IsRectF] RecordingCanvas::save_layer_alpha_ret_int(
  self : RecordingCanvas,
  bounds : T?,
  alpha : Int32,
) -> Int32 {
  self.as_canvas().save_layer_alpha_ret_int(bounds, alpha)
}

///|
/// Helper for saveLayerAlpha() that takes 4 values instead of a RectF.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(float,%20float,%20float,%20float,%20int,%20int)>
pub fn RecordingCanvas::save_layer_alpha_float_float_float_float_int_int(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  alpha : Int32,
  save_flags : Int32,
) -> Int32 {
  self
  .as_canvas()
  .save_layer_alpha_float_float_float_float_int_int(
    left, top, right, bottom, alpha, save_flags,
  )
}

///|
/// Convenience for `#saveLayerAlpha(RectF, int)` that takes the four float coordinates of the bounds rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#saveLayerAlpha(float,%20float,%20float,%20float,%20int)>
pub fn RecordingCanvas::save_layer_alpha_float_float_float_float_int(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  alpha : Int32,
) -> Int32 {
  self
  .as_canvas()
  .save_layer_alpha_float_float_float_float_int(left, top, right, bottom, alpha)
}

///|
/// This call balances a previous call to save(), and is used to remove all modifications to the matrix/clip state since the last save call.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#restore()>
pub fn RecordingCanvas::restore(self : RecordingCanvas) -> Unit {
  self.as_canvas().restore()
}

///|
/// Returns the number of matrix/clip states on the Canvas' private stack.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getSaveCount()>
pub fn RecordingCanvas::save_count(self : RecordingCanvas) -> Int32 {
  self.as_canvas().save_count()
}

///|
/// Efficient way to pop any calls to save() that happened after the save count reached saveCount.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#restoreToCount(int)>
pub fn RecordingCanvas::restore_to_count(
  self : RecordingCanvas,
  save_count : Int32,
) -> Unit {
  self.as_canvas().restore_to_count(save_count)
}

///|
/// Preconcat the current matrix with the specified translation
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#translate(float,%20float)>
pub fn RecordingCanvas::translate(
  self : RecordingCanvas,
  dx : Float,
  dy : Float,
) -> Unit {
  self.as_canvas().translate(dx, dy)
}

///|
/// Preconcat the current matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#scale(float,%20float)>
pub fn RecordingCanvas::scale(
  self : RecordingCanvas,
  sx : Float,
  sy : Float,
) -> Unit {
  self.as_canvas().scale(sx, sy)
}

///|
/// Preconcat the current matrix with the specified scale.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#scale(float,%20float,%20float,%20float)>
pub fn RecordingCanvas::scale_float_float(
  self : RecordingCanvas,
  sx : Float,
  sy : Float,
  px : Float,
  py : Float,
) -> Unit {
  self.as_canvas().scale_float_float(sx, sy, px, py)
}

///|
/// Preconcat the current matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#rotate(float)>
pub fn RecordingCanvas::rotate(self : RecordingCanvas, degrees : Float) -> Unit {
  self.as_canvas().rotate(degrees)
}

///|
/// Preconcat the current matrix with the specified rotation.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#rotate(float,%20float,%20float)>
pub fn RecordingCanvas::rotate_float_float(
  self : RecordingCanvas,
  degrees : Float,
  px : Float,
  py : Float,
) -> Unit {
  self.as_canvas().rotate_float_float(degrees, px, py)
}

///|
/// Preconcat the current matrix with the specified skew.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#skew(float,%20float)>
pub fn RecordingCanvas::skew(
  self : RecordingCanvas,
  sx : Float,
  sy : Float,
) -> Unit {
  self.as_canvas().skew(sx, sy)
}

///|
/// Preconcat the current matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#concat(android.graphics.Matrix)>
pub fn[T : IsMatrix] RecordingCanvas::concat(
  self : RecordingCanvas,
  matrix : T?,
) -> Unit {
  self.as_canvas().concat(matrix)
}

///|
/// Preconcat the current matrix with the specified matrix.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#concat(android.graphics.Matrix44)>
pub fn[T : IsMatrix44] RecordingCanvas::concat_matrix44(
  self : RecordingCanvas,
  m : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_canvas().concat_matrix44(m)
}

///|
/// Completely replace the current matrix with the specified matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RecordingCanvas::set_matrix(
  self : RecordingCanvas,
  matrix : T?,
) -> Unit {
  self.as_canvas().set_matrix(matrix)
}

///|
/// Return, in ctm, the current transformation matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMatrix(android.graphics.Matrix)>
pub fn[T : IsMatrix] RecordingCanvas::get_matrix(
  self : RecordingCanvas,
  ctm : T,
) -> Unit {
  self.as_canvas().get_matrix(ctm)
}

///|
/// Return a new matrix with a copy of the canvas' current transformation matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getMatrix()>
pub fn RecordingCanvas::matrix(self : RecordingCanvas) -> Matrix {
  self.as_canvas().matrix()
}

///|
/// Modify the current clip with the specified rectangle.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.RectF,%20android.graphics.Region.Op)>
pub fn[T0 : IsRectF, T1 : IsRegion_Op] RecordingCanvas::clip_rect_rect_f_op(
  self : RecordingCanvas,
  rect : T0,
  op : T1,
) -> Bool {
  self.as_canvas().clip_rect_rect_f_op(rect, op)
}

///|
/// Modify the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.Rect,%20android.graphics.Region.Op)>
pub fn[T0 : IsRect, T1 : IsRegion_Op] RecordingCanvas::clip_rect_op(
  self : RecordingCanvas,
  rect : T0,
  op : T1,
) -> Bool {
  self.as_canvas().clip_rect_op(rect, op)
}

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.RectF)>
pub fn[T : IsRectF] RecordingCanvas::clip_rect_rect_f(
  self : RecordingCanvas,
  rect : T,
) -> Bool {
  self.as_canvas().clip_rect_rect_f(rect)
}

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(android.graphics.RectF)>
pub fn[T : IsRectF] RecordingCanvas::clip_out_rect_rect_f(
  self : RecordingCanvas,
  rect : T,
) -> Bool {
  self.as_canvas().clip_out_rect_rect_f(rect)
}

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(android.graphics.Rect)>
pub fn[T : IsRect] RecordingCanvas::clip_rect(
  self : RecordingCanvas,
  rect : T,
) -> Bool {
  self.as_canvas().clip_rect(rect)
}

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(android.graphics.Rect)>
pub fn[T : IsRect] RecordingCanvas::clip_out_rect(
  self : RecordingCanvas,
  rect : T,
) -> Bool {
  self.as_canvas().clip_out_rect(rect)
}

///|
/// Modify the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(float,%20float,%20float,%20float,%20android.graphics.Region.Op)>
pub fn[T : IsRegion_Op] RecordingCanvas::clip_rect_float_float_float_float_op(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  op : T,
) -> Bool {
  self
  .as_canvas()
  .clip_rect_float_float_float_float_op(left, top, right, bottom, op)
}

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(float,%20float,%20float,%20float)>
pub fn RecordingCanvas::clip_rect_float_float_float_float(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  self.as_canvas().clip_rect_float_float_float_float(left, top, right, bottom)
}

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(float,%20float,%20float,%20float)>
pub fn RecordingCanvas::clip_out_rect_float_float_float_float(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool {
  self
  .as_canvas()
  .clip_out_rect_float_float_float_float(left, top, right, bottom)
}

///|
/// Intersect the current clip with the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipRect(int,%20int,%20int,%20int)>
pub fn RecordingCanvas::clip_rect_int_int_int_int(
  self : RecordingCanvas,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  self.as_canvas().clip_rect_int_int_int_int(left, top, right, bottom)
}

///|
/// Set the clip to the difference of the current clip and the specified rectangle, which is expressed in local coordinates.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutRect(int,%20int,%20int,%20int)>
pub fn RecordingCanvas::clip_out_rect_int_int_int_int(
  self : RecordingCanvas,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Bool {
  self.as_canvas().clip_out_rect_int_int_int_int(left, top, right, bottom)
}

///|
/// Modify the current clip with the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipPath(android.graphics.Path,%20android.graphics.Region.Op)>
pub fn[T0 : IsPath, T1 : IsRegion_Op] RecordingCanvas::clip_path_op(
  self : RecordingCanvas,
  path : T0,
  op : T1,
) -> Bool {
  self.as_canvas().clip_path_op(path, op)
}

///|
/// Intersect the current clip with the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipPath(android.graphics.Path)>
pub fn[T : IsPath] RecordingCanvas::clip_path(
  self : RecordingCanvas,
  path : T,
) -> Bool {
  self.as_canvas().clip_path(path)
}

///|
/// Set the clip to the difference of the current clip and the specified path.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutPath(android.graphics.Path)>
pub fn[T : IsPath] RecordingCanvas::clip_out_path(
  self : RecordingCanvas,
  path : T,
) -> Bool {
  self.as_canvas().clip_out_path(path)
}

///|
/// Intersect the current clip with the specified shader.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipShader(android.graphics.Shader)>
pub fn[T : IsShader] RecordingCanvas::clip_shader(
  self : RecordingCanvas,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_canvas().clip_shader(shader)
}

///|
/// Set the clip to the difference of the current clip and the shader.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#clipOutShader(android.graphics.Shader)>
pub fn[T : IsShader] RecordingCanvas::clip_out_shader(
  self : RecordingCanvas,
  shader : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_canvas().clip_out_shader(shader)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getDrawFilter()>
pub fn RecordingCanvas::draw_filter(self : RecordingCanvas) -> DrawFilter? {
  self.as_canvas().draw_filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#setDrawFilter(android.graphics.DrawFilter)>
pub fn[T : IsDrawFilter] RecordingCanvas::set_draw_filter(
  self : RecordingCanvas,
  filter : T?,
) -> Unit {
  self.as_canvas().set_draw_filter(filter)
}

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.RectF,%20android.graphics.Canvas.EdgeType)>
pub fn[T0 : IsRectF, T1 : IsCanvas_EdgeType] RecordingCanvas::quick_reject_rect_f_edge_type(
  self : RecordingCanvas,
  rect : T0,
  type_ : T1,
) -> Bool {
  self.as_canvas().quick_reject_rect_f_edge_type(rect, type_)
}

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.RectF)>
pub fn[T : IsRectF] RecordingCanvas::quick_reject_rect_f(
  self : RecordingCanvas,
  rect : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_canvas().quick_reject_rect_f(rect)
}

///|
/// Return true if the specified path, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.Path,%20android.graphics.Canvas.EdgeType)>
pub fn[T0 : IsPath, T1 : IsCanvas_EdgeType] RecordingCanvas::quick_reject(
  self : RecordingCanvas,
  path : T0,
  type_ : T1,
) -> Bool {
  self.as_canvas().quick_reject(path, type_)
}

///|
/// Return true if the specified path, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(android.graphics.Path)>
pub fn[T : IsPath] RecordingCanvas::quick_reject_ret_bool(
  self : RecordingCanvas,
  path : T,
) -> Bool raise @JniRuntime.JniError {
  self.as_canvas().quick_reject_ret_bool(path)
}

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(float,%20float,%20float,%20float,%20android.graphics.Canvas.EdgeType)>
pub fn[T : IsCanvas_EdgeType] RecordingCanvas::quick_reject_float_float_float_float_edge_type(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
  type_ : T,
) -> Bool {
  self
  .as_canvas()
  .quick_reject_float_float_float_float_edge_type(
    left, top, right, bottom, type_,
  )
}

///|
/// Return true if the specified rectangle, after being transformed by the current matrix, would lie completely outside of the current clip.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#quickReject(float,%20float,%20float,%20float)>
pub fn RecordingCanvas::quick_reject_float_float_float_float(
  self : RecordingCanvas,
  left : Float,
  top : Float,
  right : Float,
  bottom : Float,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_canvas()
  .quick_reject_float_float_float_float(left, top, right, bottom)
}

///|
/// Return the bounds of the current clip (in local coordinates) in the bounds parameter, and return true if it is non-empty.
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getClipBounds(android.graphics.Rect)>
pub fn[T : IsRect] RecordingCanvas::get_clip_bounds(
  self : RecordingCanvas,
  bounds : T,
) -> Bool {
  self.as_canvas().get_clip_bounds(bounds)
}

///|
/// Retrieve the bounds of the current clip (in local coordinates).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#getClipBounds()>
pub fn RecordingCanvas::clip_bounds(self : RecordingCanvas) -> Rect {
  self.as_canvas().clip_bounds()
}

///|
/// Fill the entire canvas' bitmap (restricted to the current clip) with the specified color, using srcover porterduff mode.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Canvas#drawColor(long)>
pub fn RecordingCanvas::draw_color_long(
  self : RecordingCanvas,
  color : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_canvas().draw_color_long(color)
}
