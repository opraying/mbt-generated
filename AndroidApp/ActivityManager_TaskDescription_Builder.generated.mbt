///|
/// Provides a convenient way to set the fields of a `TaskDescription` when creating a new instance.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder>
/// java: android.app.ActivityManager$TaskDescription$Builder
pub struct ActivityManager_TaskDescription_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription_Builder with fn from_jobject(
  obj,
) {
  ActivityManager_TaskDescription_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManager_TaskDescription_Builder with fn static_class_name() {
  Some(b"android/app/ActivityManager$TaskDescription$Builder")
}

///|
pub impl Eq for ActivityManager_TaskDescription_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManager_TaskDescription_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManager_TaskDescription_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManager_TaskDescription_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManager_TaskDescription_Builder with Eq::{equal, not_equal}

///|
pub extend ActivityManager_TaskDescription_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityManager_TaskDescription_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityManager_TaskDescription_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityManager_TaskDescription_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManager_TaskDescription_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManager_TaskDescription_Builder {
  fn as_activity_manager_task_description_builder(Self) -> ActivityManager_TaskDescription_Builder
}

///|
pub impl IsActivityManager_TaskDescription_Builder for ActivityManager_TaskDescription_Builder with fn as_activity_manager_task_description_builder(
  self,
) {
  self
}

///|
pub extend ActivityManager_TaskDescription_Builder with IsActivityManager_TaskDescription_Builder::{
  as_activity_manager_task_description_builder,
}

///|
pub impl @JavaLang.IsObject for ActivityManager_TaskDescription_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManager_TaskDescription_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_manager_task_description_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"build", b"()Landroid/app/ActivityManager$TaskDescription;",
  false,
)

///|
/// Build the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#build()>
pub fn ActivityManager_TaskDescription_Builder::build(
  self : ActivityManager_TaskDescription_Builder,
) -> ActivityManager_TaskDescription raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityManager_TaskDescription::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#Builder()>
pub fn ActivityManager_TaskDescription_Builder::new() -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_activity_manager_task_description_builder__new.invoke_new_0()
  match made {
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setBackgroundColor",
  b"(I)Landroid/app/ActivityManager$TaskDescription$Builder;", false,
)

///|
/// Set the background color to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setBackgroundColor(int)>
pub fn ActivityManager_TaskDescription_Builder::set_background_color(
  self : ActivityManager_TaskDescription_Builder,
  color : Int32,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__set_background_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_background_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setIcon", b"(I)Landroid/app/ActivityManager$TaskDescription$Builder;",
  false,
)

///|
/// Set the drawable resource of the icon to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setIcon(int)>
pub fn ActivityManager_TaskDescription_Builder::set_icon(
  self : ActivityManager_TaskDescription_Builder,
  icon_res : Int32,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__set_icon.invoke_obj_i32(
    self.0,
    icon_res,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_icon_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setLabel", b"(Ljava/lang/String;)Landroid/app/ActivityManager$TaskDescription$Builder;",
  false,
)

///|
/// Set the label to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setLabel(java.lang.String)>
pub fn ActivityManager_TaskDescription_Builder::set_label(
  self : ActivityManager_TaskDescription_Builder,
  label : String?,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_activity_manager_task_description_builder__set_label.borrow_args(
    1,
  )
  args.set_string_opt(0, label)
  let value = m_activity_manager_task_description_builder__set_label.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_activity_manager_task_description_builder__set_label.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_label_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setNavigationBarColor",
  b"(I)Landroid/app/ActivityManager$TaskDescription$Builder;", false,
)

///|
/// Set the navigation bar color to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setNavigationBarColor(int)>
pub fn ActivityManager_TaskDescription_Builder::set_navigation_bar_color(
  self : ActivityManager_TaskDescription_Builder,
  color : Int32,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__set_navigation_bar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_navigation_bar_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_primary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setPrimaryColor", b"(I)Landroid/app/ActivityManager$TaskDescription$Builder;",
  false,
)

///|
/// Set the primary color to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setPrimaryColor(int)>
pub fn ActivityManager_TaskDescription_Builder::set_primary_color(
  self : ActivityManager_TaskDescription_Builder,
  color : Int32,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__set_primary_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_primary_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_manager_task_description_builder__set_status_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityManager$TaskDescription$Builder", b"setStatusBarColor", b"(I)Landroid/app/ActivityManager$TaskDescription$Builder;",
  false,
)

///|
/// Set the status bar color to use in the TaskDescription.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityManager.TaskDescription.Builder#setStatusBarColor(int)>
pub fn ActivityManager_TaskDescription_Builder::set_status_bar_color(
  self : ActivityManager_TaskDescription_Builder,
  color : Int32,
) -> ActivityManager_TaskDescription_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_manager_task_description_builder__set_status_bar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityManager_TaskDescription_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActivityManager_TaskDescription_Builder::from_jobject(obj)
  }
}

///|
pub fn ActivityManager_TaskDescription_Builder::set_status_bar_color_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManager_TaskDescription_Builder::cast(
  obj : T,
) -> ActivityManager_TaskDescription_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
