///|
/// Specific flags used for bindService() call, which encapsulates a 64 bits long integer.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context.BindServiceFlags>
/// java: android.content.Context$BindServiceFlags
pub struct Context_BindServiceFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Context_BindServiceFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Context_BindServiceFlags with fn from_jobject(
  obj,
) {
  Context_BindServiceFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for Context_BindServiceFlags with fn static_class_name() {
  Some(b"android/content/Context$BindServiceFlags")
}

///|
pub impl Eq for Context_BindServiceFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Context_BindServiceFlags with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Context_BindServiceFlags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Context_BindServiceFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Context_BindServiceFlags with Eq::{equal, not_equal}

///|
pub extend Context_BindServiceFlags with Hash::{hash_combine, hash}

///|
pub extend Context_BindServiceFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for Context_BindServiceFlags with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Context_BindServiceFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Context_BindServiceFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsContext_BindServiceFlags {
  fn as_context_bind_service_flags(Self) -> Context_BindServiceFlags
}

///|
pub impl IsContext_BindServiceFlags for Context_BindServiceFlags with fn as_context_bind_service_flags(
  self,
) {
  self
}

///|
pub extend Context_BindServiceFlags with IsContext_BindServiceFlags::{
  as_context_bind_service_flags,
}

///|
pub impl @JavaLang.IsObject for Context_BindServiceFlags with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Context_BindServiceFlags with @JavaLang.IsObject::{as_object}

///|
let m_context_bind_service_flags__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Context$BindServiceFlags", b"of", b"(J)Landroid/content/Context$BindServiceFlags;",
  true,
)

///|
/// Build `BindServiceFlags` from BIND_* FLAGS.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context.BindServiceFlags#of(long)>
pub fn Context_BindServiceFlags::of(
  value : Int64,
) -> Context_BindServiceFlags raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_bind_service_flags__of.borrow_args(1)
  args.set_i64(0, value)
  let value = m_context_bind_service_flags__of.invoke_static_obj(args)
  m_context_bind_service_flags__of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Context_BindServiceFlags::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context_BindServiceFlags::from_jobject(obj)
  }
}

///|
pub fn Context_BindServiceFlags::of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Context_BindServiceFlags::cast(
  obj : T,
) -> Context_BindServiceFlags? {
  @JniRuntime.cast(obj.as_jobject())
}
