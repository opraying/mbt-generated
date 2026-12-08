///|
/// Intermediate scopes used inside of `onCondition` expressions.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes>
/// java: androidx.wear.protolayout.expression.ConditionScopes
pub struct ConditionScopes(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConditionScopes with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConditionScopes with fn from_jobject(obj) {
  ConditionScopes(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConditionScopes with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/ConditionScopes")
}

///|
pub impl Eq for ConditionScopes with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConditionScopes with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConditionScopes with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConditionScopes with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConditionScopes with Eq::{equal, not_equal}

///|
pub extend ConditionScopes with Hash::{hash_combine, hash}

///|
pub extend ConditionScopes with Show::{output, to_string}

///|
pub impl @debug.Debug for ConditionScopes with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConditionScopes",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConditionScopes with @debug.Debug::{to_repr}

///|
pub(open) trait IsConditionScopes {
  fn as_condition_scopes(Self) -> ConditionScopes
}

///|
pub impl IsConditionScopes for ConditionScopes with fn as_condition_scopes(self) {
  self
}

///|
pub extend ConditionScopes with IsConditionScopes::{as_condition_scopes}

///|
pub impl @JavaLang.IsObject for ConditionScopes with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConditionScopes with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ConditionScopes::cast(
  obj : T,
) -> ConditionScopes? {
  @JniRuntime.cast(obj.as_jobject())
}
