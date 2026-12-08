///|
/// Represents the outcome of a successful prefetch operation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchResult>
/// java: androidx.webkit.PrefetchResult
pub struct PrefetchResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchResult with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchResult with fn from_jobject(obj) {
  PrefetchResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchResult with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchResult")
}

///|
pub impl Eq for PrefetchResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchResult with Eq::{equal, not_equal}

///|
pub extend PrefetchResult with Hash::{hash_combine, hash}

///|
pub extend PrefetchResult with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchResult {
  fn as_prefetch_result(Self) -> PrefetchResult
}

///|
pub impl IsPrefetchResult for PrefetchResult with fn as_prefetch_result(self) {
  self
}

///|
pub extend PrefetchResult with IsPrefetchResult::{as_prefetch_result}

///|
pub impl @JavaLang.IsObject for PrefetchResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchResult with @JavaLang.IsObject::{as_object}

///|
let m_prefetch_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchResult", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchResult#PrefetchResult(boolean)>
pub fn PrefetchResult::new(was_duplicate : Bool) -> PrefetchResult {
  let args = m_prefetch_result__new.borrow_args(1)
  args.set_bool(0, was_duplicate)
  let made = m_prefetch_result__new.invoke_new(args)
  m_prefetch_result__new.release_args()
  match made {
    Some(obj) => PrefetchResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_result__was_duplicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchResult", b"wasDuplicate", b"()Z", false,
)

///|
/// Returns whether the prefetch request was deduplicated against an existing entry in the prefetch cache.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchResult#wasDuplicate()>
pub fn PrefetchResult::was_duplicate(self : PrefetchResult) -> Bool {
  let value = m_prefetch_result__was_duplicate.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchResult::cast(
  obj : T,
) -> PrefetchResult? {
  @JniRuntime.cast(obj.as_jobject())
}
