///|
/// Builder to create `Trigger` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.Trigger.Builder>
/// java: androidx.wear.protolayout.TriggerBuilders$Trigger$Builder
pub struct TriggerBuilders_Trigger_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger_Builder with fn from_jobject(
  obj,
) {
  TriggerBuilders_Trigger_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TriggerBuilders_Trigger_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/TriggerBuilders$Trigger$Builder")
}

///|
pub impl Eq for TriggerBuilders_Trigger_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TriggerBuilders_Trigger_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TriggerBuilders_Trigger_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TriggerBuilders_Trigger_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TriggerBuilders_Trigger_Builder with Eq::{equal, not_equal}

///|
pub extend TriggerBuilders_Trigger_Builder with Hash::{hash_combine, hash}

///|
pub extend TriggerBuilders_Trigger_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TriggerBuilders_Trigger_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TriggerBuilders_Trigger_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TriggerBuilders_Trigger_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTriggerBuilders_Trigger_Builder {
  fn as_trigger_builders_trigger_builder(Self) -> TriggerBuilders_Trigger_Builder
}

///|
pub impl IsTriggerBuilders_Trigger_Builder for TriggerBuilders_Trigger_Builder with fn as_trigger_builders_trigger_builder(
  self,
) {
  self
}

///|
pub extend TriggerBuilders_Trigger_Builder with IsTriggerBuilders_Trigger_Builder::{
  as_trigger_builders_trigger_builder,
}

///|
pub impl @JavaLang.IsObject for TriggerBuilders_Trigger_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TriggerBuilders_Trigger_Builder with @JavaLang.IsObject::{as_object}

///|
let m_trigger_builders_trigger_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/TriggerBuilders$Trigger$Builder", b"build", b"()Landroidx/wear/protolayout/TriggerBuilders$Trigger;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/TriggerBuilders.Trigger.Builder#build()>
pub fn TriggerBuilders_Trigger_Builder::build(
  self : TriggerBuilders_Trigger_Builder,
) -> TriggerBuilders_Trigger {
  let value = m_trigger_builders_trigger_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TriggerBuilders_Trigger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TriggerBuilders_Trigger::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TriggerBuilders_Trigger_Builder::cast(
  obj : T,
) -> TriggerBuilders_Trigger_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.TriggerBuilders$Trigger$Builder.build`.
pub fn TriggerBuilders_Trigger_Builder::implement(
  build : () -> TriggerBuilders_Trigger raise?,
) -> TriggerBuilders_Trigger_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/TriggerBuilders$Trigger$Builder"],
    (__sig, _args) => {
      if __sig == "build()Landroidx/wear/protolayout/TriggerBuilders$Trigger;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  TriggerBuilders_Trigger_Builder::from_jobject(__proxy)
}
