///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie>
/// java: android.graphics.Movie
pub struct Movie(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Movie with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Movie with fn from_jobject(obj) {
  Movie(obj)
}

///|
pub impl @JniRuntime.JavaObject for Movie with fn static_class_name() {
  Some(b"android/graphics/Movie")
}

///|
pub impl Eq for Movie with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Movie with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Movie with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Movie with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Movie with Eq::{equal, not_equal}

///|
pub extend Movie with Hash::{hash_combine, hash}

///|
pub extend Movie with Show::{output, to_string}

///|
pub impl @debug.Debug for Movie with fn to_repr(self) {
  @debug.Repr::opaque_("Movie", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Movie with @debug.Debug::{to_repr}

///|
pub(open) trait IsMovie {
  fn as_movie(Self) -> Movie
}

///|
pub impl IsMovie for Movie with fn as_movie(self) {
  self
}

///|
pub extend Movie with IsMovie::{as_movie}

///|
pub impl @JavaLang.IsObject for Movie with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Movie with @JavaLang.IsObject::{as_object}

///|
let m_movie__decode_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"decodeByteArray", b"([BII)Landroid/graphics/Movie;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#decodeByteArray(byte[],%20int,%20int)>
pub fn Movie::decode_byte_array(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Movie? {
  let args = m_movie__decode_byte_array.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_movie__decode_byte_array.invoke_static_obj(args)
  m_movie__decode_byte_array.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Movie::from_jobject(obj))
  }
}

///|
let m_movie__decode_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"decodeFile", b"(Ljava/lang/String;)Landroid/graphics/Movie;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#decodeFile(java.lang.String)>
pub fn Movie::decode_file(path_name : String) -> Movie? {
  let args = m_movie__decode_file.borrow_args(1)
  args.set_string(0, path_name)
  let value = m_movie__decode_file.invoke_static_obj(args)
  args.drop_locals()
  m_movie__decode_file.release_args()
  match value {
    None => None
    Some(obj) => Some(Movie::from_jobject(obj))
  }
}

///|
let m_movie__decode_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"decodeStream", b"(Ljava/io/InputStream;)Landroid/graphics/Movie;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#decodeStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Movie::decode_stream(is_ : T) -> Movie? {
  let value = m_movie__decode_stream.invoke_static_obj_obj(
    is_.as_input_stream().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Movie::from_jobject(obj))
  }
}

///|
let m_movie__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"draw", b"(Landroid/graphics/Canvas;FF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#draw(android.graphics.Canvas,%20float,%20float)>
pub fn[T : IsCanvas] Movie::draw(
  self : Movie,
  canvas : T,
  x : Float,
  y : Float,
) -> Unit {
  let args = m_movie__draw.borrow_args(3)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  m_movie__draw.invoke_void(self.0, args)
  m_movie__draw.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_movie__draw_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"draw", b"(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#draw(android.graphics.Canvas,%20float,%20float,%20android.graphics.Paint)>
pub fn[T0 : IsCanvas, T3 : IsPaint] Movie::draw_paint(
  self : Movie,
  canvas : T0,
  x : Float,
  y : Float,
  paint : T3,
) -> Unit {
  let args = m_movie__draw_paint.borrow_args(4)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, x)
  args.set_f32(2, y)
  let held3 = paint.as_paint().as_jobject()
  args.set_obj(3, held3)
  m_movie__draw_paint.invoke_void(self.0, args)
  m_movie__draw_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
}

///|
let m_movie__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"duration", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#duration()>
pub fn Movie::duration(self : Movie) -> Int32 {
  let value = m_movie__duration.invoke_i32_0(self.0)
  value
}

///|
let m_movie__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#finalize()>
pub fn Movie::finalize(self : Movie) -> Unit raise @JniRuntime.JniError {
  m_movie__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_movie__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"height", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#height()>
pub fn Movie::height(self : Movie) -> Int32 {
  let value = m_movie__height.invoke_i32_0(self.0)
  value
}

///|
let m_movie__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"isOpaque", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#isOpaque()>
pub fn Movie::is_opaque(self : Movie) -> Bool {
  let value = m_movie__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_movie__set_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"setTime", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#setTime(int)>
pub fn Movie::set_time(self : Movie, relative_milliseconds : Int32) -> Bool {
  let value = m_movie__set_time.invoke_bool_i32(self.0, relative_milliseconds)
  value
}

///|
let m_movie__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Movie", b"width", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Movie#width()>
pub fn Movie::width(self : Movie) -> Int32 {
  let value = m_movie__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Movie::cast(obj : T) -> Movie? {
  @JniRuntime.cast(obj.as_jobject())
}
