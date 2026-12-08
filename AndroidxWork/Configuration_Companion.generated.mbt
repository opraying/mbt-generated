///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Companion>
/// java: androidx.work.Configuration$Companion
pub struct Configuration_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Configuration_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Companion with fn from_jobject(
  obj,
) {
  Configuration_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Companion with fn static_class_name() {
  Some(b"androidx/work/Configuration$Companion")
}

///|
pub impl Eq for Configuration_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Configuration_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Configuration_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Configuration_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Configuration_Companion with Eq::{equal, not_equal}

///|
pub extend Configuration_Companion with Hash::{hash_combine, hash}

///|
pub extend Configuration_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Configuration_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Configuration_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Configuration_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfiguration_Companion {
  fn as_configuration_companion(Self) -> Configuration_Companion
}

///|
pub impl IsConfiguration_Companion for Configuration_Companion with fn as_configuration_companion(
  self,
) {
  self
}

///|
pub extend Configuration_Companion with IsConfiguration_Companion::{
  as_configuration_companion,
}

///|
pub impl @JavaLang.IsObject for Configuration_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Configuration_Companion with @JavaLang.IsObject::{as_object}

///|
let m_configuration_companion__calculate_executor_parallelism_limit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Companion", b"calculateExecutorParallelismLimit",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Companion#calculateExecutorParallelismLimit()>
pub fn Configuration_Companion::calculate_executor_parallelism_limit(
  self : Configuration_Companion,
) -> Int32 {
  let value = m_configuration_companion__calculate_executor_parallelism_limit.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Configuration_Companion::cast(
  obj : T,
) -> Configuration_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
