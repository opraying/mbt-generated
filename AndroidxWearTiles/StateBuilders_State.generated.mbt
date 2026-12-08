///|
/// `State` information.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State>
/// java: androidx.wear.tiles.StateBuilders$State
pub struct StateBuilders_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State with fn from_jobject(
  obj,
) {
  StateBuilders_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateBuilders_State with fn static_class_name() {
  Some(b"androidx/wear/tiles/StateBuilders$State")
}

///|
pub impl Eq for StateBuilders_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateBuilders_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateBuilders_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateBuilders_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateBuilders_State with Eq::{equal, not_equal}

///|
pub extend StateBuilders_State with Hash::{hash_combine, hash}

///|
pub extend StateBuilders_State with Show::{output, to_string}

///|
pub impl @debug.Debug for StateBuilders_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateBuilders_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateBuilders_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateBuilders_State {
  fn as_state_builders_state(Self) -> StateBuilders_State
}

///|
pub impl IsStateBuilders_State for StateBuilders_State with fn as_state_builders_state(
  self,
) {
  self
}

///|
pub extend StateBuilders_State with IsStateBuilders_State::{
  as_state_builders_state,
}

///|
pub impl @JavaLang.IsObject for StateBuilders_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateBuilders_State with @JavaLang.IsObject::{as_object}

///|
let m_state_builders_state__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/StateBuilders$State", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State#getFingerprint()>
pub fn StateBuilders_State::fingerprint(
  self : StateBuilders_State,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_state_builders_state__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_state_builders_state__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/StateBuilders$State", b"fromProto", b"(Landroidx/wear/protolayout/proto/StateProto$State;)Landroidx/wear/tiles/StateBuilders$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State#fromProto(androidx.wear.protolayout.proto.StateProto.State)>
pub fn[T : @AndroidxWearProtolayoutProto.IsStateProto_State] StateBuilders_State::from_proto(
  proto : T,
) -> StateBuilders_State {
  let value = m_state_builders_state__from_proto.invoke_static_obj_obj(
    proto.as_state_proto_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StateBuilders_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StateBuilders_State::from_jobject(obj)
  }
}

///|
let m_state_builders_state__last_clickable_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/StateBuilders$State", b"getLastClickableId", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the ID of the clickable that was last clicked.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State#getLastClickableId()>
pub fn StateBuilders_State::last_clickable_id(
  self : StateBuilders_State,
) -> String {
  let value = m_state_builders_state__last_clickable_id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_state_builders_state__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/StateBuilders$State", b"toProto", b"()Landroidx/wear/protolayout/proto/StateProto$State;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/StateBuilders.State#toProto()>
pub fn StateBuilders_State::to_proto(
  self : StateBuilders_State,
) -> @AndroidxWearProtolayoutProto.StateProto_State {
  let value = m_state_builders_state__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.StateProto_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.StateProto_State::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StateBuilders_State::cast(
  obj : T,
) -> StateBuilders_State? {
  @JniRuntime.cast(obj.as_jobject())
}
