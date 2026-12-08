///|
/// An action used to launch another activity on the system.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction>
/// java: androidx.wear.protolayout.ActionBuilders$LaunchAction
pub struct ActionBuilders_LaunchAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LaunchAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LaunchAction with fn from_jobject(
  obj,
) {
  ActionBuilders_LaunchAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_LaunchAction with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$LaunchAction")
}

///|
pub impl Eq for ActionBuilders_LaunchAction with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_LaunchAction with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_LaunchAction with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_LaunchAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_LaunchAction with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_LaunchAction with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_LaunchAction with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_LaunchAction with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders_LaunchAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_LaunchAction with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_LaunchAction {
  fn as_action_builders_launch_action(Self) -> ActionBuilders_LaunchAction
}

///|
pub impl IsActionBuilders_LaunchAction for ActionBuilders_LaunchAction with fn as_action_builders_launch_action(
  self,
) {
  self
}

///|
pub extend ActionBuilders_LaunchAction with IsActionBuilders_LaunchAction::{
  as_action_builders_launch_action,
}

///|
pub impl IsActionBuilders_Action for ActionBuilders_LaunchAction with fn as_action_builders_action(
  self,
) {
  ActionBuilders_Action::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LaunchAction with IsActionBuilders_Action::{
  as_action_builders_action,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_LaunchAction with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_LaunchAction with @JavaLang.IsObject::{as_object}

///|
let m_action_builders_launch_action__android_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LaunchAction", b"getAndroidActivity",
  b"()Landroidx/wear/protolayout/ActionBuilders$AndroidActivity;", false,
)

///|
/// Gets an action to launch an Android activity.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction#getAndroidActivity()>
pub fn ActionBuilders_LaunchAction::android_activity(
  self : ActionBuilders_LaunchAction,
) -> ActionBuilders_AndroidActivity? {
  let value = m_action_builders_launch_action__android_activity.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBuilders_AndroidActivity::from_jobject(obj))
  }
}

///|
let m_action_builders_launch_action__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LaunchAction", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction#getFingerprint()>
pub fn ActionBuilders_LaunchAction::fingerprint(
  self : ActionBuilders_LaunchAction,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_launch_action__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_launch_action__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LaunchAction", b"fromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$LaunchAction;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$LaunchAction;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction#fromProto(androidx.wear.protolayout.proto.ActionProto.LaunchAction,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_LaunchAction,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders_LaunchAction::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_LaunchAction {
  let args = m_action_builders_launch_action__from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_launch_action().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders_launch_action__from_proto.invoke_static_obj(
    args,
  )
  m_action_builders_launch_action__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LaunchAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LaunchAction::from_jobject(obj)
  }
}

///|
let m_action_builders_launch_action__to_action_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LaunchAction", b"toActionProto", b"()Landroidx/wear/protolayout/proto/ActionProto$Action;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction#toActionProto()>
pub fn ActionBuilders_LaunchAction::to_action_proto(
  self : ActionBuilders_LaunchAction,
) -> @AndroidxWearProtolayoutProto.ActionProto_Action {
  let value = m_action_builders_launch_action__to_action_proto.invoke_obj_0(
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
let m_action_builders_launch_action__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$LaunchAction", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.LaunchAction#toString()>
pub fn ActionBuilders_LaunchAction::to_string_(
  self : ActionBuilders_LaunchAction,
) -> String {
  let value = m_action_builders_launch_action__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_LaunchAction::cast(
  obj : T,
) -> ActionBuilders_LaunchAction? {
  @JniRuntime.cast(obj.as_jobject())
}
