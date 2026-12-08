///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Companion>
/// java: androidx.activity.ImmLeaksCleaner$Companion
pub struct ImmLeaksCleaner_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Companion with fn from_jobject(
  obj,
) {
  ImmLeaksCleaner_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ImmLeaksCleaner_Companion with fn static_class_name() {
  Some(b"androidx/activity/ImmLeaksCleaner$Companion")
}

///|
pub impl Eq for ImmLeaksCleaner_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ImmLeaksCleaner_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ImmLeaksCleaner_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ImmLeaksCleaner_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ImmLeaksCleaner_Companion with Eq::{equal, not_equal}

///|
pub extend ImmLeaksCleaner_Companion with Hash::{hash_combine, hash}

///|
pub extend ImmLeaksCleaner_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ImmLeaksCleaner_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ImmLeaksCleaner_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ImmLeaksCleaner_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsImmLeaksCleaner_Companion {
  fn as_imm_leaks_cleaner_companion(Self) -> ImmLeaksCleaner_Companion
}

///|
pub impl IsImmLeaksCleaner_Companion for ImmLeaksCleaner_Companion with fn as_imm_leaks_cleaner_companion(
  self,
) {
  self
}

///|
pub extend ImmLeaksCleaner_Companion with IsImmLeaksCleaner_Companion::{
  as_imm_leaks_cleaner_companion,
}

///|
pub impl @JavaLang.IsObject for ImmLeaksCleaner_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ImmLeaksCleaner_Companion with @JavaLang.IsObject::{as_object}

///|
let m_imm_leaks_cleaner_companion__cleaner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ImmLeaksCleaner$Companion", b"getCleaner", b"()Landroidx/activity/ImmLeaksCleaner$Cleaner;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ImmLeaksCleaner.Companion#getCleaner()>
pub fn ImmLeaksCleaner_Companion::cleaner(
  self : ImmLeaksCleaner_Companion,
) -> ImmLeaksCleaner_Cleaner {
  let value = m_imm_leaks_cleaner_companion__cleaner.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ImmLeaksCleaner_Cleaner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ImmLeaksCleaner_Cleaner::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ImmLeaksCleaner_Companion::cast(
  obj : T,
) -> ImmLeaksCleaner_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
