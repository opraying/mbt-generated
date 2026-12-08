///|
/// Builder for `AndroidActivity`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidActivity$Builder
pub struct ActionBuilders_AndroidActivity_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity_Builder with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidActivity_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder")
}

///|
pub impl Eq for ActionBuilders_AndroidActivity_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidActivity_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidActivity_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidActivity_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidActivity_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidActivity_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidActivity_Builder {
  fn as_action_builders_android_activity_builder(Self) -> ActionBuilders_AndroidActivity_Builder
}

///|
pub impl IsActionBuilders_AndroidActivity_Builder for ActionBuilders_AndroidActivity_Builder with fn as_action_builders_android_activity_builder(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with IsActionBuilders_AndroidActivity_Builder::{
  as_action_builders_android_activity_builder,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidActivity_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidActivity_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_activity_builder__add_key_to_extra_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder", b"addKeyToExtraMapping",
  b"(Ljava/lang/String;Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;)Landroidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder;",
  false,
)

///|
/// Adds an entry into the extras to be included in the intent.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder#addKeyToExtraMapping(java.lang.String,%20androidx.wear.protolayout.ActionBuilders.AndroidExtra)>
pub fn[T : IsActionBuilders_AndroidExtra] ActionBuilders_AndroidActivity_Builder::add_key_to_extra_mapping(
  self : ActionBuilders_AndroidActivity_Builder,
  key : String,
  extra : T,
) -> ActionBuilders_AndroidActivity_Builder {
  let args = m_action_builders_android_activity_builder__add_key_to_extra_mapping.borrow_args(
    2,
  )
  args.set_string(0, key)
  let held1 = extra.as_action_builders_android_extra().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_builders_android_activity_builder__add_key_to_extra_mapping.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_action_builders_android_activity_builder__add_key_to_extra_mapping.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidActivity_Builder::from_jobject(obj)
  }
}

///|
let m_action_builders_android_activity_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder", b"build",
  b"()Landroidx/wear/protolayout/ActionBuilders$AndroidActivity;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder#build()>
pub fn ActionBuilders_AndroidActivity_Builder::build(
  self : ActionBuilders_AndroidActivity_Builder,
) -> ActionBuilders_AndroidActivity {
  let value = m_action_builders_android_activity_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidActivity::from_jobject(obj)
  }
}

///|
let m_action_builders_android_activity_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder#Builder()>
pub fn ActionBuilders_AndroidActivity_Builder::new() -> ActionBuilders_AndroidActivity_Builder {
  let made = m_action_builders_android_activity_builder__new.invoke_new_0()
  match made {
    Some(obj) => ActionBuilders_AndroidActivity_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_builders_android_activity_builder__set_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder", b"setClassName",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder;",
  false,
)

///|
/// Sets the fully qualified class name (including the package) to send the intent to, for example, "com.example.weather.WeatherOverviewActivity".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder#setClassName(java.lang.String)>
pub fn ActionBuilders_AndroidActivity_Builder::set_class_name(
  self : ActionBuilders_AndroidActivity_Builder,
  class_name : String,
) -> ActionBuilders_AndroidActivity_Builder {
  let args = m_action_builders_android_activity_builder__set_class_name.borrow_args(
    1,
  )
  args.set_string(0, class_name)
  let value = m_action_builders_android_activity_builder__set_class_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_action_builders_android_activity_builder__set_class_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidActivity_Builder::from_jobject(obj)
  }
}

///|
let m_action_builders_android_activity_builder__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder", b"setPackageName",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/ActionBuilders$AndroidActivity$Builder;",
  false,
)

///|
/// Sets the package name to send the intent to, for example, "com.example.weather".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity.Builder#setPackageName(java.lang.String)>
pub fn ActionBuilders_AndroidActivity_Builder::set_package_name(
  self : ActionBuilders_AndroidActivity_Builder,
  package_name : String,
) -> ActionBuilders_AndroidActivity_Builder {
  let args = m_action_builders_android_activity_builder__set_package_name.borrow_args(
    1,
  )
  args.set_string(0, package_name)
  let value = m_action_builders_android_activity_builder__set_package_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_action_builders_android_activity_builder__set_package_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidActivity_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidActivity_Builder::cast(
  obj : T,
) -> ActionBuilders_AndroidActivity_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
