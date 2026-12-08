///|
/// Builders for triggers that can be used to start an animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders>
/// java: androidx.wear.protolayout.TriggerBuilders
pub struct TriggerBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders with fn from_jobject(obj) {
  TriggerBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TriggerBuilders")
}

///|
pub impl Eq for TriggerBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerBuilders with Eq::{equal, not_equal}

///|
pub extend TriggerBuilders with Hash::{hash_combine, hash}

///|
pub extend TriggerBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TriggerBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerBuilders {
  fn as_trigger_builders(Self) -> TriggerBuilders
}

///|
pub impl IsTriggerBuilders for TriggerBuilders with fn as_trigger_builders(self) {
  self
}

///|
pub extend TriggerBuilders with IsTriggerBuilders::{as_trigger_builders}

///|
pub impl @JavaLang.IsObject for TriggerBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TriggerBuilders with @JavaLang.IsObject::{as_object}

///|
let m_trigger_builders__create_on_condition_met_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders", b"createOnConditionMetTrigger", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/TriggerBuilders$Trigger;",
  true,
)

///|
/// Creates a `Trigger` that fires *every time* the condition switches from false to true.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders#createOnConditionMetTrigger(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsDynamicBuilders_DynamicBool] TriggerBuilders::create_on_condition_met_trigger(
  dynamic_bool : T,
) -> TriggerBuilders_Trigger {
  let value = m_trigger_builders__create_on_condition_met_trigger.invoke_static_obj_obj(
    dynamic_bool.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_Trigger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TriggerBuilders_Trigger::from_jobject(obj)
  }
}

///|
let m_trigger_builders__create_on_load_trigger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders", b"createOnLoadTrigger", b"()Landroidx/wear/protolayout/TriggerBuilders$Trigger;",
  true,
)

///|
/// Creates a `Trigger` that fires immediately when the layout is loaded / reloaded.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders#createOnLoadTrigger()>
pub fn TriggerBuilders::create_on_load_trigger() -> TriggerBuilders_Trigger {
  let value = m_trigger_builders__create_on_load_trigger.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_Trigger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TriggerBuilders_Trigger::from_jobject(obj)
  }
}

///|
let m_trigger_builders__trigger_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders", b"triggerFromProto", b"(Landroidx/wear/protolayout/proto/TriggerProto$Trigger;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/TriggerBuilders$Trigger;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders#triggerFromProto(androidx.wear.protolayout.proto.TriggerProto.Trigger,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsTriggerProto_Trigger,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] TriggerBuilders::trigger_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> TriggerBuilders_Trigger {
  let args = m_trigger_builders__trigger_from_proto.borrow_args(2)
  let held0 = proto.as_trigger_proto_trigger().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_trigger_builders__trigger_from_proto.invoke_static_obj(args)
  m_trigger_builders__trigger_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_Trigger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TriggerBuilders_Trigger::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TriggerBuilders::cast(
  obj : T,
) -> TriggerBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
