///|
/// Builder to create `AndroidExtra` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidExtra.Builder>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidExtra$Builder
pub struct ActionBuilders_AndroidExtra_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra_Builder with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidExtra_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidExtra$Builder")
}

///|
pub impl Eq for ActionBuilders_AndroidExtra_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidExtra_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidExtra_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidExtra_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidExtra_Builder with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidExtra_Builder with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidExtra_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidExtra_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidExtra_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidExtra_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidExtra_Builder {
  fn as_action_builders_android_extra_builder(Self) -> ActionBuilders_AndroidExtra_Builder
}

///|
pub impl IsActionBuilders_AndroidExtra_Builder for ActionBuilders_AndroidExtra_Builder with fn as_action_builders_android_extra_builder(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidExtra_Builder with IsActionBuilders_AndroidExtra_Builder::{
  as_action_builders_android_extra_builder,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidExtra_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidExtra_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_extra_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidExtra$Builder", b"build", b"()Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidExtra.Builder#build()>
pub fn ActionBuilders_AndroidExtra_Builder::build(
  self : ActionBuilders_AndroidExtra_Builder,
) -> ActionBuilders_AndroidExtra {
  let value = m_action_builders_android_extra_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidExtra::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidExtra_Builder::cast(
  obj : T,
) -> ActionBuilders_AndroidExtra_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ActionBuilders$AndroidExtra$Builder.build`.
pub fn ActionBuilders_AndroidExtra_Builder::implement(
  build : () -> ActionBuilders_AndroidExtra raise?,
) -> ActionBuilders_AndroidExtra_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ActionBuilders$AndroidExtra$Builder"],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  ActionBuilders_AndroidExtra_Builder::from_jobject(__proxy)
}
