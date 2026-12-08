///|
/// Docs: <https://developer.android.com/reference/android/graphics/PaintFlagsDrawFilter>
/// java: android.graphics.PaintFlagsDrawFilter
pub struct PaintFlagsDrawFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PaintFlagsDrawFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PaintFlagsDrawFilter with fn from_jobject(
  obj,
) {
  PaintFlagsDrawFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PaintFlagsDrawFilter with fn static_class_name() {
  Some(b"android/graphics/PaintFlagsDrawFilter")
}

///|
pub impl Eq for PaintFlagsDrawFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PaintFlagsDrawFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PaintFlagsDrawFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PaintFlagsDrawFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PaintFlagsDrawFilter with Eq::{equal, not_equal}

///|
pub extend PaintFlagsDrawFilter with Hash::{hash_combine, hash}

///|
pub extend PaintFlagsDrawFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for PaintFlagsDrawFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PaintFlagsDrawFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PaintFlagsDrawFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaintFlagsDrawFilter {
  fn as_paint_flags_draw_filter(Self) -> PaintFlagsDrawFilter
}

///|
pub impl IsPaintFlagsDrawFilter for PaintFlagsDrawFilter with fn as_paint_flags_draw_filter(
  self,
) {
  self
}

///|
pub extend PaintFlagsDrawFilter with IsPaintFlagsDrawFilter::{
  as_paint_flags_draw_filter,
}

///|
pub impl IsDrawFilter for PaintFlagsDrawFilter with fn as_draw_filter(self) {
  DrawFilter::from_jobject(self.0)
}

///|
pub extend PaintFlagsDrawFilter with IsDrawFilter::{as_draw_filter}

///|
pub impl @JavaLang.IsObject for PaintFlagsDrawFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PaintFlagsDrawFilter with @JavaLang.IsObject::{as_object}

///|
let m_paint_flags_draw_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PaintFlagsDrawFilter", b"<init>", b"(II)V", false,
)

///|
/// Subclass of DrawFilter that affects every paint by first clearing the specified clearBits in the paint's flags, and then setting the specified setBits in the paint's flags.
/// Docs: <https://developer.android.com/reference/android/graphics/PaintFlagsDrawFilter#PaintFlagsDrawFilter(int,%20int)>
pub fn PaintFlagsDrawFilter::new(
  clear_bits : Int32,
  set_bits : Int32,
) -> PaintFlagsDrawFilter {
  let args = m_paint_flags_draw_filter__new.borrow_args(2)
  args.set_i32(0, clear_bits)
  args.set_i32(1, set_bits)
  let made = m_paint_flags_draw_filter__new.invoke_new(args)
  m_paint_flags_draw_filter__new.release_args()
  match made {
    Some(obj) => PaintFlagsDrawFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PaintFlagsDrawFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PaintFlagsDrawFilter::cast(
  obj : T,
) -> PaintFlagsDrawFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/DrawFilter#finalize()>
pub fn PaintFlagsDrawFilter::finalize(
  self : PaintFlagsDrawFilter,
) -> Unit raise @JniRuntime.JniError {
  self.as_draw_filter().finalize()
}
