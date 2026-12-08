///|
/// Builder for `State`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State.Builder>
/// java: androidx.wear.tiles.StateBuilders$State$Builder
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
  Some(b"androidx/wear/tiles/StateBuilders$State$Builder")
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
let m_state_builders_state_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/StateBuilders$State$Builder", b"build", b"()Landroidx/wear/tiles/StateBuilders$State;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State.Builder#build()>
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
  b"androidx/wear/tiles/StateBuilders$State$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State.Builder#Builder()>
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
