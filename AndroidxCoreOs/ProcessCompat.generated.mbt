///|
/// Helper for accessing features in `Process`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProcessCompat>
/// java: androidx.core.os.ProcessCompat
pub struct ProcessCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessCompat with fn from_jobject(obj) {
  ProcessCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessCompat with fn static_class_name() {
  Some(b"androidx/core/os/ProcessCompat")
}

///|
pub impl Eq for ProcessCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessCompat with Eq::{equal, not_equal}

///|
pub extend ProcessCompat with Hash::{hash_combine, hash}

///|
pub extend ProcessCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessCompat {
  fn as_process_compat(Self) -> ProcessCompat
}

///|
pub impl IsProcessCompat for ProcessCompat with fn as_process_compat(self) {
  self
}

///|
pub extend ProcessCompat with IsProcessCompat::{as_process_compat}

///|
pub impl @JavaLang.IsObject for ProcessCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProcessCompat with @JavaLang.IsObject::{as_object}

///|
let m_process_compat__is_application_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProcessCompat", b"isApplicationUid", b"(I)Z", true,
)

///|
/// Returns whether the given `uid` belongs to an application.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProcessCompat#isApplicationUid(int)>
pub fn ProcessCompat::is_application_uid(uid : Int32) -> Bool {
  let args = m_process_compat__is_application_uid.borrow_args(1)
  args.set_i32(0, uid)
  let value = m_process_compat__is_application_uid.invoke_static_bool(args)
  m_process_compat__is_application_uid.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessCompat::cast(
  obj : T,
) -> ProcessCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
