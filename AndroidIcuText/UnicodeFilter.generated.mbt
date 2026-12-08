///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeFilter>
/// java: android.icu.text.UnicodeFilter
pub struct UnicodeFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeFilter with fn from_jobject(obj) {
  UnicodeFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeFilter with fn static_class_name() {
  Some(b"android/icu/text/UnicodeFilter")
}

///|
pub impl Eq for UnicodeFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeFilter with Eq::{equal, not_equal}

///|
pub extend UnicodeFilter with Hash::{hash_combine, hash}

///|
pub extend UnicodeFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeFilter {
  fn as_unicode_filter(Self) -> UnicodeFilter
}

///|
pub impl IsUnicodeFilter for UnicodeFilter with fn as_unicode_filter(self) {
  self
}

///|
pub extend UnicodeFilter with IsUnicodeFilter::{as_unicode_filter}

///|
pub impl IsUnicodeMatcher for UnicodeFilter with fn as_unicode_matcher(self) {
  UnicodeMatcher::from_jobject(self.0)
}

///|
pub extend UnicodeFilter with IsUnicodeMatcher::{as_unicode_matcher}

///|
pub impl @JavaLang.IsObject for UnicodeFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeFilter with @JavaLang.IsObject::{as_object}

///|
let m_unicode_filter__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeFilter", b"contains", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeFilter#contains(int)>
pub fn UnicodeFilter::contains(self : UnicodeFilter, key : Int32) -> Bool {
  let value = m_unicode_filter__contains.invoke_bool_i32(self.0, key)
  value
}

///|
let m_unicode_filter__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeFilter", b"matches", b"(Landroid/icu/text/Replaceable;[IIZ)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeFilter#matches(android.icu.text.Replaceable,%20int[],%20int,%20boolean)>
pub fn[T : IsReplaceable] UnicodeFilter::matches(
  self : UnicodeFilter,
  text : T,
  offset : @JniRuntime.JIntArray,
  limit : Int32,
  incremental : Bool,
) -> Int32 {
  let args = m_unicode_filter__matches.borrow_args(4)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = offset.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, limit)
  args.set_bool(3, incremental)
  let value = m_unicode_filter__matches.invoke_i32(self.0, args)
  m_unicode_filter__matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeFilter::cast(
  obj : T,
) -> UnicodeFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#toPattern(boolean)>
pub fn UnicodeFilter::to_pattern(self : UnicodeFilter, arg0 : Bool) -> String? {
  self.as_unicode_matcher().to_pattern(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#matchesIndexValue(int)>
pub fn UnicodeFilter::matches_index_value(
  self : UnicodeFilter,
  arg0 : Int32,
) -> Bool {
  self.as_unicode_matcher().matches_index_value(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeMatcher#addMatchSetTo(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeFilter::add_match_set_to(
  self : UnicodeFilter,
  arg0 : T,
) -> Unit {
  self.as_unicode_matcher().add_match_set_to(arg0)
}
