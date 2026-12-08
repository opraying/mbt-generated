///|
/// Interface defining an action that can be used by a layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.Action>
/// java: androidx.wear.protolayout.ActionBuilders$Action
pub struct ActionBuilders_Action(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_Action with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_Action with fn from_jobject(
  obj,
) {
  ActionBuilders_Action(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_Action with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$Action")
}

///|
pub impl Eq for ActionBuilders_Action with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_Action with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_Action with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_Action with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_Action with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_Action with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_Action with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_Action with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders_Action",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_Action with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_Action {
  fn as_action_builders_action(Self) -> ActionBuilders_Action
}

///|
pub impl IsActionBuilders_Action for ActionBuilders_Action with fn as_action_builders_action(
  self,
) {
  self
}

///|
pub extend ActionBuilders_Action with IsActionBuilders_Action::{
  as_action_builders_action,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_Action with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_Action with @JavaLang.IsObject::{as_object}

///|
let m_action_builders_action__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$Action", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.Action#getFingerprint()>
pub fn ActionBuilders_Action::fingerprint(
  self : ActionBuilders_Action,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_action__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_action__to_action_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$Action", b"toActionProto", b"()Landroidx/wear/protolayout/proto/ActionProto$Action;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.Action#toActionProto()>
pub fn ActionBuilders_Action::to_action_proto(
  self : ActionBuilders_Action,
) -> @AndroidxWearProtolayoutProto.ActionProto_Action {
  let value = m_action_builders_action__to_action_proto.invoke_obj_0(self.0)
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
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_Action::cast(
  obj : T,
) -> ActionBuilders_Action? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ActionBuilders$Action`.
pub fn ActionBuilders_Action::implement(
  to_action_proto~ : () -> @AndroidxWearProtolayoutProto.ActionProto_Action raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> ActionBuilders_Action raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ActionBuilders$Action"],
    (__sig, _args) => {
      if __sig ==
        "toActionProto()Landroidx/wear/protolayout/proto/ActionProto$Action;" {
        Some(to_action_proto().as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  ActionBuilders_Action::from_jobject(__proxy)
}
