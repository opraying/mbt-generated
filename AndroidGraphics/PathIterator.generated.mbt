/// PathIterator can be used to query a given `Path` object, to discover its operations and point values.
/// signature: Ljava/lang/Object;Ljava/util/Iterator<Landroid/graphics/PathIterator$Segment;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator>
/// java: android.graphics.PathIterator
pub struct PathIterator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PathIterator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PathIterator with from_jobject(obj) {
  PathIterator(obj)
}

pub impl @JniRuntime.JavaObject for PathIterator with static_class_name() {
  Some(b"android/graphics/PathIterator")
}

pub impl Eq for PathIterator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PathIterator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PathIterator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PathIterator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PathIterator with Eq::{equal, not_equal}

pub extend PathIterator with Hash::{hash_combine, hash}

pub extend PathIterator with Show::{output, to_string}

pub impl @debug.Debug for PathIterator with to_repr(self) {
  @debug.Repr::opaque_("PathIterator", @debug.Repr::literal(self.0.to_string()))
}

pub extend PathIterator with @debug.Debug::{to_repr}

pub(open) trait IsPathIterator {
  as_path_iterator(Self) -> PathIterator
}

pub impl IsPathIterator for PathIterator with as_path_iterator(self) {
  self
}

pub extend PathIterator with IsPathIterator::{as_path_iterator}

pub impl @JavaLang.IsObject for PathIterator with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PathIterator with @JavaLang.IsObject::{as_object}

pub impl @JavaUtil.IsIterator for PathIterator with as_iterator(self) {
  @JavaUtil.Iterator::from_jobject(self.0)
}

pub extend PathIterator with @JavaUtil.IsIterator::{as_iterator}

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_CLOSE>
pub const PathIterator_VERB_CLOSE : Int = 5

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_CONIC>
pub const PathIterator_VERB_CONIC : Int = 3

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_CUBIC>
pub const PathIterator_VERB_CUBIC : Int = 4

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_DONE>
pub const PathIterator_VERB_DONE : Int = 6

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_LINE>
pub const PathIterator_VERB_LINE : Int = 1

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_MOVE>
pub const PathIterator_VERB_MOVE : Int = 0

/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#VERB_QUAD>
pub const PathIterator_VERB_QUAD : Int = 2

let m_path_iterator__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PathIterator", b"hasNext", b"()Z", false)
/// Returns true if the there are more elements in this iterator to be returned.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#hasNext()>
pub fn PathIterator::has_next(self : PathIterator) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator__has_next.invoke_bool_0(self.0)
  value
}
pub fn PathIterator::has_next_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PathIterator", b"next", b"()Landroid/graphics/PathIterator$Segment;", false)
/// Returns the next `Segment` element in this iterator.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#next()>
pub fn PathIterator::next(self : PathIterator) -> PathIterator_Segment raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator__next.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PathIterator_Segment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PathIterator_Segment::from_jobject(obj)
  }
}
pub fn PathIterator::next_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path_iterator__next_array_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PathIterator", b"next", b"([FI)I", false)
/// Returns the next verb in this iterator's `Path`, and fills entries in the points array with the point data (if any) for that operation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#next(float[],%20int)>
pub fn PathIterator::next_array_float_int(self : PathIterator, points : @JniRuntime.JFloatArray, offset : Int) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_path_iterator__next_array_float_int.borrow_args(2)
  let held0 = points.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_path_iterator__next_array_float_int.invoke_i32(self.0, args)
  m_path_iterator__next_array_float_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}
pub fn PathIterator::next_array_float_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_path_iterator__peek : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/graphics/PathIterator", b"peek", b"()I", false)
/// Returns the next verb in the iteration, or `#VERB_DONE` if there are no more elements.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PathIterator#peek()>
pub fn PathIterator::peek(self : PathIterator) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_path_iterator__peek.invoke_i32_0(self.0)
  value
}
pub fn PathIterator::peek_available() -> Bool {
  @JniRuntime.api_available(34)
}

pub fn[T : @JniRuntime.JavaObject] PathIterator::cast(obj : T) -> PathIterator? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn PathIterator::remove(self : PathIterator) -> Unit {
  let super_ : @JavaUtil.Iterator[PathIterator_Segment] = @JavaUtil.Iterator::from_jobject(self.0)
  super_.remove()
}

/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] PathIterator::for_each_remaining(self : PathIterator, action : T) -> Unit {
  let super_ : @JavaUtil.Iterator[PathIterator_Segment] = @JavaUtil.Iterator::from_jobject(self.0)
  super_.for_each_remaining(action)
}

/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `PathIterator_Segment?` (`None` for Java `null`).
pub fn PathIterator::iter(self : PathIterator) -> Iter[PathIterator_Segment?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(PathIterator_Segment::from_jobject(x))
    }
  })
}

