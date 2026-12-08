///|
/// An action used to load (or reload) the layout contents.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction>
/// java: androidx.wear.protolayout.ActionBuilders$LoadAction
pub struct ActionBuilders_LoadAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction with fn from_jobject(
  obj,
) {
  ActionBuilders_LoadAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LoadAction with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$LoadAction")
}

///|
pub impl Eq for ActionBuilders_LoadAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_LoadAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_LoadAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_LoadAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_LoadAction with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_LoadAction with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_LoadAction with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_LoadAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders_LoadAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_LoadAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_LoadAction {
  fn as_action_builders_load_action(Self) -> ActionBuilders_LoadAction
}

///|
pub impl IsActionBuilders_LoadAction for ActionBuilders_LoadAction with fn as_action_builders_load_action(
  self,
) {
  self
}

///|
pub extend ActionBuilders_LoadAction with IsActionBuilders_LoadAction::{
  as_action_builders_load_action,
}

///|
pub impl IsActionBuilders_Action for ActionBuilders_LoadAction with fn as_action_builders_action(
  self,
) {
  ActionBuilders_Action::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LoadAction with IsActionBuilders_Action::{
  as_action_builders_action,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_LoadAction with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LoadAction with @JavaLang.IsObject::{as_object}

///|
let m_action_builders_load_action__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction#getFingerprint()>
pub fn ActionBuilders_LoadAction::fingerprint(
  self : ActionBuilders_LoadAction,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_load_action__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_load_action__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction", b"fromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$LoadAction;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$LoadAction;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction#fromProto(androidx.wear.protolayout.proto.ActionProto.LoadAction,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_LoadAction,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders_LoadAction::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_LoadAction {
  let args = m_action_builders_load_action__from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_load_action().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders_load_action__from_proto.invoke_static_obj(args)
  m_action_builders_load_action__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LoadAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LoadAction::from_jobject(obj)
  }
}

///|
let m_action_builders_load_action__request_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction", b"getRequestState", b"()Landroidx/wear/protolayout/StateBuilders$State;",
  false,
)

///|
/// Gets the state to load the next layout with.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction#getRequestState()>
pub fn ActionBuilders_LoadAction::request_state(
  self : ActionBuilders_LoadAction,
) -> StateBuilders_State? {
  let value = m_action_builders_load_action__request_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StateBuilders_State::from_jobject(obj))
  }
}

///|
let m_action_builders_load_action__to_action_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction", b"toActionProto", b"()Landroidx/wear/protolayout/proto/ActionProto$Action;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction#toActionProto()>
pub fn ActionBuilders_LoadAction::to_action_proto(
  self : ActionBuilders_LoadAction,
) -> @AndroidxWearProtolayoutProto.ActionProto_Action {
  let value = m_action_builders_load_action__to_action_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ActionProto_Action::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ActionProto_Action::from_jobject(obj)
  }
}

///|
let m_action_builders_load_action__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LoadAction", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LoadAction#toString()>
pub fn ActionBuilders_LoadAction::to_string_(
  self : ActionBuilders_LoadAction,
) -> String {
  let value = m_action_builders_load_action__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_LoadAction::cast(
  obj : T,
) -> ActionBuilders_LoadAction? {
  @JniRuntime.cast(obj.as_jobject())
}
