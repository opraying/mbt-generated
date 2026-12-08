///|
/// A builder for the Highlights.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights.Builder>
/// java: android.text.Highlights$Builder
pub struct Highlights_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Highlights_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Highlights_Builder with fn from_jobject(obj) {
  Highlights_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Highlights_Builder with fn static_class_name() {
  Some(b"android/text/Highlights$Builder")
}

///|
pub impl Eq for Highlights_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Highlights_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Highlights_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Highlights_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Highlights_Builder with Eq::{equal, not_equal}

///|
pub extend Highlights_Builder with Hash::{hash_combine, hash}

///|
pub extend Highlights_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Highlights_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Highlights_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Highlights_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsHighlights_Builder {
  fn as_highlights_builder(Self) -> Highlights_Builder
}

///|
pub impl IsHighlights_Builder for Highlights_Builder with fn as_highlights_builder(
  self,
) {
  self
}

///|
pub extend Highlights_Builder with IsHighlights_Builder::{as_highlights_builder}

///|
pub impl @JavaLang.IsObject for Highlights_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Highlights_Builder with @JavaLang.IsObject::{as_object}

///|
let m_highlights_builder__add_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights$Builder", b"addRange", b"(Landroid/graphics/Paint;II)Landroid/text/Highlights$Builder;",
  false,
)

///|
/// Add single range highlight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights.Builder#addRange(android.graphics.Paint,%20int,%20int)>
pub fn[T : @AndroidGraphics.IsPaint] Highlights_Builder::add_range(
  self : Highlights_Builder,
  paint : T,
  start : Int32,
  end : Int32,
) -> Highlights_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_highlights_builder__add_range.borrow_args(3)
  let held0 = paint.as_paint().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_highlights_builder__add_range.invoke_obj(self.0, args)
  m_highlights_builder__add_range.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Highlights_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Highlights_Builder::from_jobject(obj)
  }
}

///|
pub fn Highlights_Builder::add_range_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_highlights_builder__add_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights$Builder", b"addRanges", b"(Landroid/graphics/Paint;[I)Landroid/text/Highlights$Builder;",
  false,
)

///|
/// Add multiple ranges highlight.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights.Builder#addRanges(android.graphics.Paint,%20int[])>
pub fn[T : @AndroidGraphics.IsPaint] Highlights_Builder::add_ranges(
  self : Highlights_Builder,
  paint : T,
  ranges : @JniRuntime.JIntArray,
) -> Highlights_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_highlights_builder__add_ranges.invoke_obj_obj_obj(
    self.0,
    paint.as_paint().as_jobject(),
    ranges.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Highlights_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Highlights_Builder::from_jobject(obj)
  }
}

///|
pub fn Highlights_Builder::add_ranges_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_highlights_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights$Builder", b"build", b"()Landroid/text/Highlights;", false,
)

///|
/// Build a new Highlights instance.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights.Builder#build()>
pub fn Highlights_Builder::build(
  self : Highlights_Builder,
) -> Highlights raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_highlights_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Highlights::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Highlights::from_jobject(obj)
  }
}

///|
pub fn Highlights_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_highlights_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Highlights$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Highlights.Builder#Builder()>
pub fn Highlights_Builder::new() -> Highlights_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_highlights_builder__new.invoke_new_0()
  match made {
    Some(obj) => Highlights_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Highlights_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Highlights_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Highlights_Builder::cast(
  obj : T,
) -> Highlights_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
