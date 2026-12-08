///|
/// Docs: <https://developer.android.com/reference/android/graphics/RegionIterator>
/// java: android.graphics.RegionIterator
pub struct RegionIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RegionIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RegionIterator with fn from_jobject(obj) {
  RegionIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RegionIterator with fn static_class_name() {
  Some(b"android/graphics/RegionIterator")
}

///|
pub impl Eq for RegionIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RegionIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RegionIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RegionIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RegionIterator with Eq::{equal, not_equal}

///|
pub extend RegionIterator with Hash::{hash_combine, hash}

///|
pub extend RegionIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for RegionIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RegionIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RegionIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRegionIterator {
  fn as_region_iterator(Self) -> RegionIterator
}

///|
pub impl IsRegionIterator for RegionIterator with fn as_region_iterator(self) {
  self
}

///|
pub extend RegionIterator with IsRegionIterator::{as_region_iterator}

///|
pub impl @JavaLang.IsObject for RegionIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RegionIterator with @JavaLang.IsObject::{as_object}

///|
let m_region_iterator__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RegionIterator", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/RegionIterator#finalize()>
pub fn RegionIterator::finalize(
  self : RegionIterator,
) -> Unit raise @JniRuntime.JniError {
  m_region_iterator__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_region_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RegionIterator", b"<init>", b"(Landroid/graphics/Region;)V",
  false,
)

///|
/// Construct an iterator for all of the rectangles in a region.
/// Docs: <https://developer.android.com/reference/android/graphics/RegionIterator#RegionIterator(android.graphics.Region)>
pub fn[T : IsRegion] RegionIterator::new(region : T) -> RegionIterator {
  let made = m_region_iterator__new.invoke_new_obj(
    region.as_region().as_jobject(),
  )
  match made {
    Some(obj) => RegionIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RegionIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_region_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/RegionIterator", b"next", b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Return the next rectangle in the region.
/// Docs: <https://developer.android.com/reference/android/graphics/RegionIterator#next(android.graphics.Rect)>
pub fn[T : IsRect] RegionIterator::next(self : RegionIterator, r : T) -> Bool {
  let value = m_region_iterator__next.invoke_bool_obj(
    self.0,
    r.as_rect().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RegionIterator::cast(
  obj : T,
) -> RegionIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
