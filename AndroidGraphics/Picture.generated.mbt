///|
/// A Picture records drawing calls (via the canvas returned by beginRecording) and can then play them back into Canvas (via `Picture#draw(Canvas)` or `Canvas#drawPicture(Picture)`).For
/// Docs: <https://developer.android.com/reference/android/graphics/Picture>
/// java: android.graphics.Picture
pub struct Picture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Picture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Picture with fn from_jobject(obj) {
  Picture(obj)
}

///|
pub impl @JniRuntime.JavaObject for Picture with fn static_class_name() {
  Some(b"android/graphics/Picture")
}

///|
pub impl Eq for Picture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Picture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Picture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Picture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Picture with Eq::{equal, not_equal}

///|
pub extend Picture with Hash::{hash_combine, hash}

///|
pub extend Picture with Show::{output, to_string}

///|
pub impl @debug.Debug for Picture with fn to_repr(self) {
  @debug.Repr::opaque_("Picture", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Picture with @debug.Debug::{to_repr}

///|
pub(open) trait IsPicture {
  fn as_picture(Self) -> Picture
}

///|
pub impl IsPicture for Picture with fn as_picture(self) {
  self
}

///|
pub extend Picture with IsPicture::{as_picture}

///|
pub impl @JavaLang.IsObject for Picture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Picture with @JavaLang.IsObject::{as_object}

///|
let m_picture__begin_recording : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"beginRecording", b"(II)Landroid/graphics/Canvas;",
  false,
)

///|
/// To record a picture, call beginRecording() and then draw into the Canvas that is returned.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#beginRecording(int,%20int)>
pub fn Picture::begin_recording(
  self : Picture,
  width : Int32,
  height : Int32,
) -> Canvas {
  let value = m_picture__begin_recording.invoke_obj_i32_i32(
    self.0,
    width,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Canvas::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Canvas::from_jobject(obj)
  }
}

///|
let m_picture__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"draw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Draw this picture on the canvas.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#draw(android.graphics.Canvas)>
pub fn[T : IsCanvas] Picture::draw(self : Picture, canvas : T) -> Unit {
  m_picture__draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_picture__end_recording : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"endRecording", b"()V", false,
)

///|
/// Call endRecording when the picture is built.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#endRecording()>
pub fn Picture::end_recording(self : Picture) -> Unit {
  m_picture__end_recording.invoke_void_0(self.0)
}

///|
let m_picture__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#finalize()>
pub fn Picture::finalize(self : Picture) -> Unit raise @JniRuntime.JniError {
  m_picture__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_picture__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"getHeight", b"()I", false,
)

///|
/// Get the height of the picture as passed to beginRecording.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#getHeight()>
pub fn Picture::height(self : Picture) -> Int32 {
  let value = m_picture__height.invoke_i32_0(self.0)
  value
}

///|
let m_picture__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"<init>", b"()V", false,
)

///|
/// Creates an empty picture that is ready to record.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#Picture()>
pub fn Picture::new() -> Picture {
  let made = m_picture__new.invoke_new_0()
  match made {
    Some(obj) => Picture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Picture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture__new_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"<init>", b"(Landroid/graphics/Picture;)V", false,
)

///|
/// Create a picture by making a copy of what has already been recorded in src.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#Picture(android.graphics.Picture)>
pub fn[T : IsPicture] Picture::new_picture(src : T) -> Picture {
  let made = m_picture__new_picture.invoke_new_obj(
    src.as_picture().as_jobject(),
  )
  match made {
    Some(obj) => Picture::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Picture::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_picture__requires_hardware_acceleration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"requiresHardwareAcceleration", b"()Z", false,
)

///|
/// Indicates whether or not this Picture contains recorded commands that only work when drawn to a hardware-accelerated canvas.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#requiresHardwareAcceleration()>
pub fn Picture::requires_hardware_acceleration(
  self : Picture,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_picture__requires_hardware_acceleration.invoke_bool_0(self.0)
  value
}

///|
pub fn Picture::requires_hardware_acceleration_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_picture__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Picture", b"getWidth", b"()I", false,
)

///|
/// Get the width of the picture as passed to beginRecording.
/// Docs: <https://developer.android.com/reference/android/graphics/Picture#getWidth()>
pub fn Picture::width(self : Picture) -> Int32 {
  let value = m_picture__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Picture::cast(obj : T) -> Picture? {
  @JniRuntime.cast(obj.as_jobject())
}
