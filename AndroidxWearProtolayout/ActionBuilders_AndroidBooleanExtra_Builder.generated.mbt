///|
/// Builder for `AndroidBooleanExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidBooleanExtra.Builder>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidBooleanExtra$Builder
pub struct ActionBuilders_AndroidBooleanExtra_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra_Builder with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidBooleanExtra_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra$Builder")
}

///|
pub impl Eq for ActionBuilders_AndroidBooleanExtra_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidBooleanExtra_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidBooleanExtra_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActionBuilders_AndroidBooleanExtra_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidBooleanExtra_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActionBuilders_AndroidBooleanExtra_Builder {
  fn as_action_builders_android_boolean_extra_builder(Self) -> ActionBuilders_AndroidBooleanExtra_Builder
}

///|
pub impl IsActionBuilders_AndroidBooleanExtra_Builder for ActionBuilders_AndroidBooleanExtra_Builder with fn as_action_builders_android_boolean_extra_builder(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with IsActionBuilders_AndroidBooleanExtra_Builder::{
  as_action_builders_android_boolean_extra_builder,
}

///|
pub impl IsActionBuilders_AndroidExtra_Builder for ActionBuilders_AndroidBooleanExtra_Builder with fn as_action_builders_android_extra_builder(
  self,
) {
  ActionBuilders_AndroidExtra_Builder::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with IsActionBuilders_AndroidExtra_Builder::{
  as_action_builders_android_extra_builder,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidBooleanExtra_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidBooleanExtra_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_boolean_extra_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra$Builder", b"build",
  b"()Landroidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidBooleanExtra.Builder#build()>
pub fn ActionBuilders_AndroidBooleanExtra_Builder::build(
  self : ActionBuilders_AndroidBooleanExtra_Builder,
) -> ActionBuilders_AndroidBooleanExtra {
  let value = m_action_builders_android_boolean_extra_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidBooleanExtra::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidBooleanExtra::from_jobject(obj)
  }
}

///|
let m_action_builders_android_boolean_extra_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidBooleanExtra.Builder#Builder()>
pub fn ActionBuilders_AndroidBooleanExtra_Builder::new() -> ActionBuilders_AndroidBooleanExtra_Builder {
  let made = m_action_builders_android_boolean_extra_builder__new.invoke_new_0()
  match made {
    Some(obj) => ActionBuilders_AndroidBooleanExtra_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidBooleanExtra_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_builders_android_boolean_extra_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra$Builder", b"setValue",
  b"(Z)Landroidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra$Builder;", false,
)

///|
/// Sets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidBooleanExtra.Builder#setValue(boolean)>
pub fn ActionBuilders_AndroidBooleanExtra_Builder::set_value(
  self : ActionBuilders_AndroidBooleanExtra_Builder,
  value : Bool,
) -> ActionBuilders_AndroidBooleanExtra_Builder {
  let args = m_action_builders_android_boolean_extra_builder__set_value.borrow_args(
    1,
  )
  args.set_bool(0, value)
  let value = m_action_builders_android_boolean_extra_builder__set_value.invoke_obj(
    self.0,
    args,
  )
  m_action_builders_android_boolean_extra_builder__set_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidBooleanExtra_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidBooleanExtra_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidBooleanExtra_Builder::cast(
  obj : T,
) -> ActionBuilders_AndroidBooleanExtra_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
