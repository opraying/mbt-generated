///|
/// Condition scope to allow binding the true value in a onConditional expression, yielding a resulting Dynamic value.`RawT` is the native Java type that can be used when constructing a
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;RawT:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.IfTrueScope>
/// java: androidx.wear.protolayout.expression.ConditionScopes$IfTrueScope
pub struct ConditionScopes_IfTrueScope[T, TRawT](@JniRuntime.JObject)

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_IfTrueScope[
  T,
  TRawT,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_IfTrueScope[
  T,
  TRawT,
] with fn from_jobject(obj) {
  ConditionScopes_IfTrueScope(obj)
}

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_IfTrueScope[
  T,
  TRawT,
] with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/ConditionScopes$IfTrueScope")
}

///|
pub impl[T, TRawT] Eq for ConditionScopes_IfTrueScope[T, TRawT] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T, TRawT] Hash for ConditionScopes_IfTrueScope[T, TRawT] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, TRawT] Show for ConditionScopes_IfTrueScope[T, TRawT] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConditionScopes_IfTrueScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConditionScopes_IfTrueScope with Eq::{equal, not_equal}

///|
pub extend ConditionScopes_IfTrueScope with Hash::{hash_combine, hash}

///|
pub extend ConditionScopes_IfTrueScope with Show::{output, to_string}

///|
pub impl[T, TRawT] @debug.Debug for ConditionScopes_IfTrueScope[T, TRawT] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConditionScopes_IfTrueScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConditionScopes_IfTrueScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsConditionScopes_IfTrueScope {
  fn as_condition_scopes_if_true_scope(Self) -> ConditionScopes_IfTrueScope[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, TRawT] IsConditionScopes_IfTrueScope for ConditionScopes_IfTrueScope[
  T,
  TRawT,
] with fn as_condition_scopes_if_true_scope(self) {
  ConditionScopes_IfTrueScope::from_jobject(self.0)
}

///|
pub extend ConditionScopes_IfTrueScope with IsConditionScopes_IfTrueScope::{
  as_condition_scopes_if_true_scope,
}

///|
pub impl[T, TRawT] @JavaLang.IsObject for ConditionScopes_IfTrueScope[T, TRawT] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConditionScopes_IfTrueScope with @JavaLang.IsObject::{as_object}

///|
let m_condition_scopes_if_true_scope__else_use : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/ConditionScopes$IfTrueScope", b"elseUse",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;",
  false,
)

///|
/// Sets the value to use as the value when false in a conditional expression.
/// signature: (TT;)TT;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.IfTrueScope#elseUse(androidx.wear.protolayout.expression.DynamicBuilders.DynamicType)>
pub fn[T : @JniRuntime.JavaObject, TRawT] ConditionScopes_IfTrueScope::else_use(
  self : ConditionScopes_IfTrueScope[T, TRawT],
  value_when_false : T,
) -> T? {
  let value = m_condition_scopes_if_true_scope__else_use.invoke_obj_obj(
    self.0,
    value_when_false.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_condition_scopes_if_true_scope__else_use_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/ConditionScopes$IfTrueScope", b"elseUse",
  b"(Ljava/lang/Object;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;",
  false,
)

///|
/// Sets the value to use as the value when false in a conditional expression.
/// signature: (TRawT;)TT;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.IfTrueScope#elseUse(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, TRawT : @JniRuntime.JavaObject] ConditionScopes_IfTrueScope::else_use_object(
  self : ConditionScopes_IfTrueScope[T, TRawT],
  value_when_false : TRawT,
) -> T? {
  let value = m_condition_scopes_if_true_scope__else_use_object.invoke_obj_obj(
    self.0,
    value_when_false.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T, TRawT] ConditionScopes_IfTrueScope::cast(
  obj : W,
) -> ConditionScopes_IfTrueScope[T, TRawT]? {
  @JniRuntime.cast(obj.as_jobject())
}
