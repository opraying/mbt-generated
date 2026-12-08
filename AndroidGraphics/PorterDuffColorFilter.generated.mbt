///|
/// A color filter that can be used to tint the source pixels using a single color and a specific `PorterDuff Porter-Duff composite mode`.
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffColorFilter>
/// java: android.graphics.PorterDuffColorFilter
pub struct PorterDuffColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PorterDuffColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffColorFilter with fn from_jobject(
  obj,
) {
  PorterDuffColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffColorFilter with fn static_class_name() {
  Some(b"android/graphics/PorterDuffColorFilter")
}

///|
pub impl Eq for PorterDuffColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PorterDuffColorFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PorterDuffColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PorterDuffColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PorterDuffColorFilter with Eq::{equal, not_equal}

///|
pub extend PorterDuffColorFilter with Hash::{hash_combine, hash}

///|
pub extend PorterDuffColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for PorterDuffColorFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PorterDuffColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PorterDuffColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPorterDuffColorFilter {
  fn as_porter_duff_color_filter(Self) -> PorterDuffColorFilter
}

///|
pub impl IsPorterDuffColorFilter for PorterDuffColorFilter with fn as_porter_duff_color_filter(
  self,
) {
  self
}

///|
pub extend PorterDuffColorFilter with IsPorterDuffColorFilter::{
  as_porter_duff_color_filter,
}

///|
pub impl IsColorFilter for PorterDuffColorFilter with fn as_color_filter(self) {
  ColorFilter::from_jobject(self.0)
}

///|
pub extend PorterDuffColorFilter with IsColorFilter::{as_color_filter}

///|
pub impl @JavaLang.IsObject for PorterDuffColorFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PorterDuffColorFilter with @JavaLang.IsObject::{as_object}

///|
let m_porter_duff_color_filter__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuffColorFilter", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffColorFilter#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PorterDuffColorFilter::equals(
  self : PorterDuffColorFilter,
  object : T,
) -> Bool {
  let value = m_porter_duff_color_filter__equals.invoke_bool_obj(
    self.0,
    object.as_object().as_jobject(),
  )
  value
}

///|
let m_porter_duff_color_filter__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuffColorFilter", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffColorFilter#hashCode()>
pub fn PorterDuffColorFilter::hash_code(self : PorterDuffColorFilter) -> Int32 {
  let value = m_porter_duff_color_filter__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_porter_duff_color_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PorterDuffColorFilter", b"<init>", b"(ILandroid/graphics/PorterDuff$Mode;)V",
  false,
)

///|
/// Create a color filter that uses the specified color and Porter-Duff mode.
/// Docs: <https://developer.android.com/reference/android/graphics/PorterDuffColorFilter#PorterDuffColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : IsPorterDuff_Mode] PorterDuffColorFilter::new(
  color : Int32,
  mode : T,
) -> PorterDuffColorFilter {
  let args = m_porter_duff_color_filter__new.borrow_args(2)
  args.set_i32(0, color)
  let held1 = mode.as_porter_duff_mode().as_jobject()
  args.set_obj(1, held1)
  let made = m_porter_duff_color_filter__new.invoke_new(args)
  m_porter_duff_color_filter__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PorterDuffColorFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PorterDuffColorFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PorterDuffColorFilter::cast(
  obj : T,
) -> PorterDuffColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
