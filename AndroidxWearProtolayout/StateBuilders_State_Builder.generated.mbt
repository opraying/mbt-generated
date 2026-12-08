///|
/// Builder for `State`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/StateBuilders.State.Builder>
/// java: androidx.wear.protolayout.StateBuilders$State$Builder
pub struct StateBuilders_State_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State_Builder with fn from_jobject(
  obj,
) {
  StateBuilders_State_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/StateBuilders$State$Builder")
}

///|
pub impl Eq for StateBuilders_State_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateBuilders_State_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateBuilders_State_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateBuilders_State_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateBuilders_State_Builder with Eq::{equal, not_equal}

///|
pub extend StateBuilders_State_Builder with Hash::{hash_combine, hash}

///|
pub extend StateBuilders_State_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StateBuilders_State_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateBuilders_State_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateBuilders_State_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateBuilders_State_Builder {
  fn as_state_builders_state_builder(Self) -> StateBuilders_State_Builder
}

///|
pub impl IsStateBuilders_State_Builder for StateBuilders_State_Builder with fn as_state_builders_state_builder(
  self,
) {
  self
}

///|
pub extend StateBuilders_State_Builder with IsStateBuilders_State_Builder::{
  as_state_builders_state_builder,
}

///|
pub impl @JavaLang.IsObject for StateBuilders_State_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateBuilders_State_Builder with @JavaLang.IsObject::{as_object}

///|
let m_state_builders_state_builder__add_key_to_value_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/StateBuilders$State$Builder", b"addKeyToValueMapping",
  b"(Landroidx/wear/protolayout/expression/AppDataKey;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;)Landroidx/wear/protolayout/StateBuilders$State$Builder;",
  false,
)

///|
/// Adds an entry into any shared state between the provider and renderer.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>(Landroidx/wear/protolayout/expression/AppDataKey<TT;>;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<TT;>;)Landroidx/wear/protolayout/StateBuilders$State$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/StateBuilders.State.Builder#addKeyToValueMapping(androidx.wear.protolayout.expression.AppDataKey,%20androidx.wear.protolayout.expression.DynamicDataBuilders.DynamicDataValue)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpression.IsAppDataKey,
  T1 : @AndroidxWearProtolayoutExpression.IsDynamicDataBuilders_DynamicDataValue,
] StateBuilders_State_Builder::add_key_to_value_mapping(
  self : StateBuilders_State_Builder,
  source_key : T0,
  value : T1,
) -> StateBuilders_State_Builder {
  let value = m_state_builders_state_builder__add_key_to_value_mapping.invoke_obj_obj_obj(
    self.0,
    source_key.as_app_data_key().as_jobject(),
    value.as_dynamic_data_builders_dynamic_data_value().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StateBuilders_State_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StateBuilders_State_Builder::from_jobject(obj)
  }
}

///|
let m_state_builders_state_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/StateBuilders$State$Builder", b"build", b"()Landroidx/wear/protolayout/StateBuilders$State;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/StateBuilders.State.Builder#build()>
pub fn StateBuilders_State_Builder::build(
  self : StateBuilders_State_Builder,
) -> StateBuilders_State {
  let value = m_state_builders_state_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StateBuilders_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StateBuilders_State::from_jobject(obj)
  }
}

///|
let m_state_builders_state_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/StateBuilders$State$Builder", b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/StateBuilders.State.Builder#Builder()>
pub fn StateBuilders_State_Builder::new() -> StateBuilders_State_Builder {
  let made = m_state_builders_state_builder__new.invoke_new_0()
  match made {
    Some(obj) => StateBuilders_State_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StateBuilders_State_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StateBuilders_State_Builder::cast(
  obj : T,
) -> StateBuilders_State_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
