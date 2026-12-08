///|
/// Builder for `AndroidIntExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidIntExtra.Builder>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidIntExtra$Builder
pub struct ActionBuilders_AndroidIntExtra_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidIntExtra_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidIntExtra_Builder with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidIntExtra_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidIntExtra_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidIntExtra$Builder")
}

///|
pub impl Eq for ActionBuilders_AndroidIntExtra_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidIntExtra_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidIntExtra_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidIntExtra_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidIntExtra_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidIntExtra_Builder {
  fn as_action_builders_android_int_extra_builder(Self) -> ActionBuilders_AndroidIntExtra_Builder
}

///|
pub impl IsActionBuilders_AndroidIntExtra_Builder for ActionBuilders_AndroidIntExtra_Builder with fn as_action_builders_android_int_extra_builder(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with IsActionBuilders_AndroidIntExtra_Builder::{
  as_action_builders_android_int_extra_builder,
}

///|
pub impl IsActionBuilders_AndroidExtra_Builder for ActionBuilders_AndroidIntExtra_Builder with fn as_action_builders_android_extra_builder(
  self,
) {
  ActionBuilders_AndroidExtra_Builder::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with IsActionBuilders_AndroidExtra_Builder::{
  as_action_builders_android_extra_builder,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidIntExtra_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidIntExtra_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_int_extra_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidIntExtra$Builder", b"build",
  b"()Landroidx/wear/protolayout/ActionBuilders$AndroidIntExtra;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidIntExtra.Builder#build()>
pub fn ActionBuilders_AndroidIntExtra_Builder::build(
  self : ActionBuilders_AndroidIntExtra_Builder,
) -> ActionBuilders_AndroidIntExtra {
  let value = m_action_builders_android_int_extra_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidIntExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidIntExtra::from_jobject(obj)
  }
}

///|
let m_action_builders_android_int_extra_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidIntExtra$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidIntExtra.Builder#Builder()>
pub fn ActionBuilders_AndroidIntExtra_Builder::new() -> ActionBuilders_AndroidIntExtra_Builder {
  let made = m_action_builders_android_int_extra_builder__new.invoke_new_0()
  match made {
    Some(obj) => ActionBuilders_AndroidIntExtra_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidIntExtra_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_builders_android_int_extra_builder__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidIntExtra$Builder", b"setValue",
  b"(I)Landroidx/wear/protolayout/ActionBuilders$AndroidIntExtra$Builder;", false,
)

///|
/// Sets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidIntExtra.Builder#setValue(int)>
pub fn ActionBuilders_AndroidIntExtra_Builder::set_value(
  self : ActionBuilders_AndroidIntExtra_Builder,
  value : Int32,
) -> ActionBuilders_AndroidIntExtra_Builder {
  let value = m_action_builders_android_int_extra_builder__set_value.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidIntExtra_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidIntExtra_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidIntExtra_Builder::cast(
  obj : T,
) -> ActionBuilders_AndroidIntExtra_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
