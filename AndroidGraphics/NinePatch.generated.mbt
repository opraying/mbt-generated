///|
/// The NinePatch class permits drawing a bitmap in nine or more sections.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch>
/// java: android.graphics.NinePatch
pub struct NinePatch(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NinePatch with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NinePatch with fn from_jobject(obj) {
  NinePatch(obj)
}

///|
pub impl @JniRuntime.JavaObject for NinePatch with fn static_class_name() {
  Some(b"android/graphics/NinePatch")
}

///|
pub impl Eq for NinePatch with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NinePatch with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NinePatch with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NinePatch with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NinePatch with Eq::{equal, not_equal}

///|
pub extend NinePatch with Hash::{hash_combine, hash}

///|
pub extend NinePatch with Show::{output, to_string}

///|
pub impl @debug.Debug for NinePatch with fn to_repr(self) {
  @debug.Repr::opaque_("NinePatch", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NinePatch with @debug.Debug::{to_repr}

///|
pub(open) trait IsNinePatch {
  fn as_nine_patch(Self) -> NinePatch
}

///|
pub impl IsNinePatch for NinePatch with fn as_nine_patch(self) {
  self
}

///|
pub extend NinePatch with IsNinePatch::{as_nine_patch}

///|
pub impl @JavaLang.IsObject for NinePatch with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NinePatch with @JavaLang.IsObject::{as_object}

///|
let m_nine_patch__bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getBitmap", b"()Landroid/graphics/Bitmap;", false,
)

///|
/// Returns the bitmap used to draw this NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getBitmap()>
pub fn NinePatch::bitmap(self : NinePatch) -> Bitmap? {
  let value = m_nine_patch__bitmap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_nine_patch__density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getDensity", b"()I", false,
)

///|
/// Return the underlying bitmap's density, as per `Bitmap#getDensity() Bitmap.getDensity()`.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getDensity()>
pub fn NinePatch::density(self : NinePatch) -> Int32 {
  let value = m_nine_patch__density.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"draw", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Draws the NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#draw(android.graphics.Canvas,%20android.graphics.Rect)>
pub fn[T0 : IsCanvas, T1 : IsRect] NinePatch::draw(
  self : NinePatch,
  canvas : T0,
  location : T1,
) -> Unit {
  m_nine_patch__draw.invoke_void_obj_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
    location.as_rect().as_jobject(),
  )
}

///|
let m_nine_patch__draw_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"draw", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Landroid/graphics/Paint;)V",
  false,
)

///|
/// Draws the NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#draw(android.graphics.Canvas,%20android.graphics.Rect,%20android.graphics.Paint)>
pub fn[T0 : IsCanvas, T1 : IsRect, T2 : IsPaint] NinePatch::draw_paint(
  self : NinePatch,
  canvas : T0,
  location : T1,
  paint : T2,
) -> Unit {
  let args = m_nine_patch__draw_paint.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = location.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  m_nine_patch__draw_paint.invoke_void(self.0, args)
  m_nine_patch__draw_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_nine_patch__draw_rect_f : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"draw", b"(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V",
  false,
)

///|
/// Draws the NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#draw(android.graphics.Canvas,%20android.graphics.RectF)>
pub fn[T0 : IsCanvas, T1 : IsRectF] NinePatch::draw_rect_f(
  self : NinePatch,
  canvas : T0,
  location : T1,
) -> Unit {
  m_nine_patch__draw_rect_f.invoke_void_obj_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
    location.as_rect_f().as_jobject(),
  )
}

///|
let m_nine_patch__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#finalize()>
pub fn NinePatch::finalize(self : NinePatch) -> Unit raise @JniRuntime.JniError {
  m_nine_patch__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_nine_patch__get_transparent_region : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getTransparentRegion", b"(Landroid/graphics/Rect;)Landroid/graphics/Region;",
  false,
)

///|
/// Returns a `Region` representing the parts of the NinePatch that are completely transparent.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getTransparentRegion(android.graphics.Rect)>
pub fn[T : IsRect] NinePatch::get_transparent_region(
  self : NinePatch,
  bounds : T,
) -> Region? {
  let value = m_nine_patch__get_transparent_region.invoke_obj_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Region::from_jobject(obj))
  }
}

///|
let m_nine_patch__has_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"hasAlpha", b"()Z", false,
)

///|
/// Indicates whether this NinePatch contains transparent or translucent pixels.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#hasAlpha()>
pub fn NinePatch::has_alpha(self : NinePatch) -> Bool {
  let value = m_nine_patch__has_alpha.invoke_bool_0(self.0)
  value
}

///|
let m_nine_patch__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getHeight", b"()I", false,
)

///|
/// Returns the intrinsic height, in pixels, of this NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getHeight()>
pub fn NinePatch::height(self : NinePatch) -> Int32 {
  let value = m_nine_patch__height.invoke_i32_0(self.0)
  value
}

///|
let m_nine_patch__is_nine_patch_chunk : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"isNinePatchChunk", b"([B)Z", true,
)

///|
/// Verifies that the specified byte array is a valid 9-patch data chunk.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#isNinePatchChunk(byte[])>
pub fn NinePatch::is_nine_patch_chunk(chunk : @JniRuntime.JByteArray) -> Bool {
  let value = m_nine_patch__is_nine_patch_chunk.invoke_static_bool_obj(
    chunk.as_jobject(),
  )
  value
}

///|
let m_nine_patch__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this NinePatch object if one was specified when calling the constructor.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getName()>
pub fn NinePatch::name(self : NinePatch) -> String? {
  let value = m_nine_patch__name.invoke_string_0(self.0)
  value
}

///|
let m_nine_patch__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"<init>", b"(Landroid/graphics/Bitmap;[BLjava/lang/String;)V",
  false,
)

///|
/// Create a drawable projection from a bitmap to nine patches.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#NinePatch(android.graphics.Bitmap,%20byte[],%20java.lang.String)>
pub fn[T : IsBitmap] NinePatch::new(
  bitmap : T,
  chunk : @JniRuntime.JByteArray,
  src_name : String,
) -> NinePatch {
  let args = m_nine_patch__new.borrow_args(3)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = chunk.as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, src_name)
  let made = m_nine_patch__new.invoke_new(args)
  args.drop_locals()
  m_nine_patch__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NinePatch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch__new_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"<init>", b"(Landroid/graphics/Bitmap;[B)V", false,
)

///|
/// Create a drawable projection from a bitmap to nine patches.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#NinePatch(android.graphics.Bitmap,%20byte[])>
pub fn[T : IsBitmap] NinePatch::new_ret_void(
  bitmap : T,
  chunk : @JniRuntime.JByteArray,
) -> NinePatch {
  let args = m_nine_patch__new_ret_void.borrow_args(2)
  let held0 = bitmap.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  let held1 = chunk.as_jobject()
  args.set_obj(1, held1)
  let made = m_nine_patch__new_ret_void.invoke_new(args)
  m_nine_patch__new_ret_void.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NinePatch::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NinePatch::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nine_patch__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getPaint", b"()Landroid/graphics/Paint;", false,
)

///|
/// Returns the paint used to draw this NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getPaint()>
pub fn NinePatch::paint(self : NinePatch) -> Paint? {
  let value = m_nine_patch__paint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Paint::from_jobject(obj))
  }
}

///|
let m_nine_patch__set_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"setPaint", b"(Landroid/graphics/Paint;)V", false,
)

///|
/// Sets the paint to use when drawing the NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#setPaint(android.graphics.Paint)>
pub fn[T : IsPaint] NinePatch::set_paint(self : NinePatch, p : T) -> Unit {
  m_nine_patch__set_paint.invoke_void_obj(self.0, p.as_paint().as_jobject())
}

///|
let m_nine_patch__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/NinePatch", b"getWidth", b"()I", false,
)

///|
/// Returns the intrinsic width, in pixels, of this NinePatch.
/// Docs: <https://developer.android.com/reference/android/graphics/NinePatch#getWidth()>
pub fn NinePatch::width(self : NinePatch) -> Int32 {
  let value = m_nine_patch__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NinePatch::cast(obj : T) -> NinePatch? {
  @JniRuntime.cast(obj.as_jobject())
}
