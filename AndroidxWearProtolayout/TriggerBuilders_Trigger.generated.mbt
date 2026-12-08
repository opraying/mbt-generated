///|
/// Interface defining the triggers that can be fired.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.Trigger>
/// java: androidx.wear.protolayout.TriggerBuilders$Trigger
pub struct TriggerBuilders_Trigger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger with fn from_jobject(
  obj,
) {
  TriggerBuilders_Trigger(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TriggerBuilders$Trigger")
}

///|
pub impl Eq for TriggerBuilders_Trigger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerBuilders_Trigger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerBuilders_Trigger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerBuilders_Trigger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerBuilders_Trigger with Eq::{equal, not_equal}

///|
pub extend TriggerBuilders_Trigger with Hash::{hash_combine, hash}

///|
pub extend TriggerBuilders_Trigger with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerBuilders_Trigger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TriggerBuilders_Trigger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerBuilders_Trigger with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerBuilders_Trigger {
  fn as_trigger_builders_trigger(Self) -> TriggerBuilders_Trigger
}

///|
pub impl IsTriggerBuilders_Trigger for TriggerBuilders_Trigger with fn as_trigger_builders_trigger(
  self,
) {
  self
}

///|
pub extend TriggerBuilders_Trigger with IsTriggerBuilders_Trigger::{
  as_trigger_builders_trigger,
}

///|
pub impl @JavaLang.IsObject for TriggerBuilders_Trigger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TriggerBuilders_Trigger with @JavaLang.IsObject::{as_object}

///|
let m_trigger_builders_trigger__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders$Trigger", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.Trigger#getFingerprint()>
pub fn TriggerBuilders_Trigger::fingerprint(
  self : TriggerBuilders_Trigger,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_trigger_builders_trigger__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_trigger_builders_trigger__to_trigger_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders$Trigger", b"toTriggerProto", b"()Landroidx/wear/protolayout/proto/TriggerProto$Trigger;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.Trigger#toTriggerProto()>
pub fn TriggerBuilders_Trigger::to_trigger_proto(
  self : TriggerBuilders_Trigger,
) -> @AndroidxWearProtolayoutProto.TriggerProto_Trigger {
  let value = m_trigger_builders_trigger__to_trigger_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.TriggerProto_Trigger::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.TriggerProto_Trigger::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TriggerBuilders_Trigger::cast(
  obj : T,
) -> TriggerBuilders_Trigger? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.TriggerBuilders$Trigger`.
pub fn TriggerBuilders_Trigger::implement(
  to_trigger_proto~ : () -> @AndroidxWearProtolayoutProto.TriggerProto_Trigger raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> TriggerBuilders_Trigger raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/TriggerBuilders$Trigger"],
    (__sig, _args) => {
      if __sig ==
        "toTriggerProto()Landroidx/wear/protolayout/proto/TriggerProto$Trigger;" {
        Some(to_trigger_proto().as_jobject())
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
  TriggerBuilders_Trigger::from_jobject(__proxy)
}
