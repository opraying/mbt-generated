///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BufferFillPolicy>
/// java: androidx.core.os.BufferFillPolicy
pub struct BufferFillPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferFillPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferFillPolicy with fn from_jobject(obj) {
  BufferFillPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferFillPolicy with fn static_class_name() {
  Some(b"androidx/core/os/BufferFillPolicy")
}

///|
pub impl Eq for BufferFillPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferFillPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferFillPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferFillPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferFillPolicy with Eq::{equal, not_equal}

///|
pub extend BufferFillPolicy with Hash::{hash_combine, hash}

///|
pub extend BufferFillPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferFillPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferFillPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferFillPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferFillPolicy {
  fn as_buffer_fill_policy(Self) -> BufferFillPolicy
}

///|
pub impl IsBufferFillPolicy for BufferFillPolicy with fn as_buffer_fill_policy(
  self,
) {
  self
}

///|
pub extend BufferFillPolicy with IsBufferFillPolicy::{as_buffer_fill_policy}

///|
pub impl @JavaLang.IsObject for BufferFillPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferFillPolicy with @JavaLang.IsObject::{as_object}

///|
let f_buffer_fill_policy__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BufferFillPolicy", b"Companion", b"Landroidx/core/os/BufferFillPolicy$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BufferFillPolicy#Companion>
pub fn BufferFillPolicy::get_companion() -> BufferFillPolicy_Companion {
  match f_buffer_fill_policy__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BufferFillPolicy_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BufferFillPolicy_Companion::from_jobject(obj)
  }
}

///|
let f_buffer_fill_policy__discard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BufferFillPolicy", b"DISCARD", b"Landroidx/core/os/BufferFillPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BufferFillPolicy#DISCARD>
pub fn BufferFillPolicy::get_discard() -> BufferFillPolicy {
  match f_buffer_fill_policy__discard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BufferFillPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BufferFillPolicy::from_jobject(obj)
  }
}

///|
let f_buffer_fill_policy__ring_buffer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/os/BufferFillPolicy", b"RING_BUFFER", b"Landroidx/core/os/BufferFillPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BufferFillPolicy#RING_BUFFER>
pub fn BufferFillPolicy::get_ring_buffer() -> BufferFillPolicy {
  match f_buffer_fill_policy__ring_buffer.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BufferFillPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BufferFillPolicy::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferFillPolicy::cast(
  obj : T,
) -> BufferFillPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}
