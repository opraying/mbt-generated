///|
/// Condition scope to allow binding the true value in a onConditional expression.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;RawT:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.ConditionScope>
/// java: androidx.wear.protolayout.expression.ConditionScopes$ConditionScope
pub struct ConditionScopes_ConditionScope[T, TRawT](@JniRuntime.JObject)

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_ConditionScope[
  T,
  TRawT,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_ConditionScope[
  T,
  TRawT,
] with fn from_jobject(obj) {
  ConditionScopes_ConditionScope(obj)
}

///|
pub impl[T, TRawT] @JniRuntime.JavaObject for ConditionScopes_ConditionScope[
  T,
  TRawT,
] with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/ConditionScopes$ConditionScope")
}

///|
pub impl[T, TRawT] Eq for ConditionScopes_ConditionScope[T, TRawT] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T, TRawT] Hash for ConditionScopes_ConditionScope[T, TRawT] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, TRawT] Show for ConditionScopes_ConditionScope[T, TRawT] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConditionScopes_ConditionScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConditionScopes_ConditionScope with Eq::{equal, not_equal}

///|
pub extend ConditionScopes_ConditionScope with Hash::{hash_combine, hash}

///|
pub extend ConditionScopes_ConditionScope with Show::{output, to_string}

///|
pub impl[T, TRawT] @debug.Debug for ConditionScopes_ConditionScope[T, TRawT] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConditionScopes_ConditionScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConditionScopes_ConditionScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsConditionScopes_ConditionScope {
  fn as_condition_scopes_condition_scope(Self) -> ConditionScopes_ConditionScope[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, TRawT] IsConditionScopes_ConditionScope for ConditionScopes_ConditionScope[
  T,
  TRawT,
] with fn as_condition_scopes_condition_scope(self) {
  ConditionScopes_ConditionScope::from_jobject(self.0)
}

///|
pub extend ConditionScopes_ConditionScope with IsConditionScopes_ConditionScope::{
  as_condition_scopes_condition_scope,
}

///|
pub impl[T, TRawT] @JavaLang.IsObject for ConditionScopes_ConditionScope[
  T,
  TRawT,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConditionScopes_ConditionScope with @JavaLang.IsObject::{as_object}

///|
let m_condition_scopes_condition_scope__use_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/ConditionScopes$ConditionScope", b"use",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;)Landroidx/wear/protolayout/expression/ConditionScopes$IfTrueScope;",
  false,
)

///|
/// Sets the value to use as the value when true in a conditional expression.
/// signature: (TT;)Landroidx/wear/protolayout/expression/ConditionScopes$IfTrueScope<TT;TRawT;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.ConditionScope#use(androidx.wear.protolayout.expression.DynamicBuilders.DynamicType)>
pub fn[T : @JniRuntime.JavaObject, TRawT] ConditionScopes_ConditionScope::use_(
  self : ConditionScopes_ConditionScope[T, TRawT],
  value_when_true : T,
) -> ConditionScopes_IfTrueScope[T, TRawT] {
  let value = m_condition_scopes_condition_scope__use_.invoke_obj_obj(
    self.0,
    value_when_true.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConditionScopes_IfTrueScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConditionScopes_IfTrueScope::from_jobject(obj)
  }
}

///|
let m_condition_scopes_condition_scope__use_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/ConditionScopes$ConditionScope", b"use",
  b"(Ljava/lang/Object;)Landroidx/wear/protolayout/expression/ConditionScopes$IfTrueScope;",
  false,
)

///|
/// Sets the value to use as the value when true in a conditional expression.
/// signature: (TRawT;)Landroidx/wear/protolayout/expression/ConditionScopes$IfTrueScope<TT;TRawT;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/ConditionScopes.ConditionScope#use(java.lang.Object)>
pub fn[T, TRawT : @JniRuntime.JavaObject] ConditionScopes_ConditionScope::use_object(
  self : ConditionScopes_ConditionScope[T, TRawT],
  value_when_true : TRawT,
) -> ConditionScopes_IfTrueScope[T, TRawT] {
  let value = m_condition_scopes_condition_scope__use_object.invoke_obj_obj(
    self.0,
    value_when_true.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConditionScopes_IfTrueScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConditionScopes_IfTrueScope::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T, TRawT] ConditionScopes_ConditionScope::cast(
  obj : W,
) -> ConditionScopes_ConditionScope[T, TRawT]? {
  @JniRuntime.cast(obj.as_jobject())
}
