///|
/// NavUtils provides helper functionality for applications implementing recommended Android UI navigation patterns.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils>
/// java: androidx.core.app.NavUtils
pub struct NavUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavUtils with fn from_jobject(obj) {
  NavUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavUtils with fn static_class_name() {
  Some(b"androidx/core/app/NavUtils")
}

///|
pub impl Eq for NavUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavUtils with Eq::{equal, not_equal}

///|
pub extend NavUtils with Hash::{hash_combine, hash}

///|
pub extend NavUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for NavUtils with fn to_repr(self) {
  @debug.Repr::opaque_("NavUtils", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NavUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavUtils {
  fn as_nav_utils(Self) -> NavUtils
}

///|
pub impl IsNavUtils for NavUtils with fn as_nav_utils(self) {
  self
}

///|
pub extend NavUtils with IsNavUtils::{as_nav_utils}

///|
pub impl @JavaLang.IsObject for NavUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavUtils with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#PARENT_ACTIVITY>
pub const NavUtils_PARENT_ACTIVITY : String = "android.support.PARENT_ACTIVITY"

///|
let m_nav_utils__get_parent_activity_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"getParentActivityIntent", b"(Landroid/app/Activity;)Landroid/content/Intent;",
  true,
)

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by sourceActivity's `#PARENT_ACTIVITY` &lt;meta-data&gt; element in the application's manifest.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#getParentActivityIntent(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] NavUtils::get_parent_activity_intent(
  source_activity : T,
) -> @AndroidContent.Intent? {
  let value = m_nav_utils__get_parent_activity_intent.invoke_static_obj_obj(
    source_activity.as_activity().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_nav_utils__get_parent_activity_intent_context_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"getParentActivityIntent", b"(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;",
  true,
)

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by sourceActivityClass's `#PARENT_ACTIVITY` &lt;meta-data&gt; element in the application's manifest.
/// signature: (Landroid/content/Context;Ljava/lang/Class<*>;)Landroid/content/Intent;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#getParentActivityIntent(android.content.Context,%20java.lang.Class)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaLang.IsClass] NavUtils::get_parent_activity_intent_context_class(
  context : T0,
  source_activity_class : T1,
) -> @AndroidContent.Intent? raise @JniRuntime.JniError {
  let args = m_nav_utils__get_parent_activity_intent_context_class.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = source_activity_class.as_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_nav_utils__get_parent_activity_intent_context_class.invoke_static_obj(
    args,
  )
  m_nav_utils__get_parent_activity_intent_context_class.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_nav_utils__get_parent_activity_intent_context_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"getParentActivityIntent", b"(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/Intent;",
  true,
)

///|
/// Obtain an `Intent` that will launch an explicit target activity specified by sourceActivityClass's `#PARENT_ACTIVITY` &lt;meta-data&gt; element in the application's manifest.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#getParentActivityIntent(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] NavUtils::get_parent_activity_intent_context_component_name(
  context : T0,
  component_name : T1,
) -> @AndroidContent.Intent? raise @JniRuntime.JniError {
  let args = m_nav_utils__get_parent_activity_intent_context_component_name.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = component_name.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let value = m_nav_utils__get_parent_activity_intent_context_component_name.invoke_static_obj(
    args,
  )
  m_nav_utils__get_parent_activity_intent_context_component_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_nav_utils__get_parent_activity_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"getParentActivityName", b"(Landroid/app/Activity;)Ljava/lang/String;",
  true,
)

///|
/// Return the fully qualified class name of sourceActivity's parent activity as specified by a `#PARENT_ACTIVITY` &lt;meta-data&gt; element within the activity element in the application's
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#getParentActivityName(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] NavUtils::get_parent_activity_name(
  source_activity : T,
) -> String? {
  let value = m_nav_utils__get_parent_activity_name.invoke_static_string_obj(
    source_activity.as_activity().as_jobject(),
  )
  value
}

///|
let m_nav_utils__get_parent_activity_name_context_component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"getParentActivityName", b"(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;",
  true,
)

///|
/// Return the fully qualified class name of a source activity's parent activity as specified by a `#PARENT_ACTIVITY` &lt;meta-data&gt; element within the activity element in the application's
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#getParentActivityName(android.content.Context,%20android.content.ComponentName)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContent.IsComponentName] NavUtils::get_parent_activity_name_context_component_name(
  context : T0,
  component_name : T1,
) -> String? raise @JniRuntime.JniError {
  let args = m_nav_utils__get_parent_activity_name_context_component_name.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = component_name.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let value = m_nav_utils__get_parent_activity_name_context_component_name.invoke_static_string(
    args,
  )
  m_nav_utils__get_parent_activity_name_context_component_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_nav_utils__navigate_up_from_same_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"navigateUpFromSameTask", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Convenience method that is equivalent to calling `#navigateUpTo(Activity, Intent) navigateUpTo`(sourceActivity, `#getParentActivityIntent(Activity) getParentActivityIntent` (sourceActivity)).
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#navigateUpFromSameTask(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] NavUtils::navigate_up_from_same_task(
  source_activity : T,
) -> Unit {
  m_nav_utils__navigate_up_from_same_task.invoke_static_void_obj(
    source_activity.as_activity().as_jobject(),
  )
}

///|
let m_nav_utils__navigate_up_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"navigateUpTo", b"(Landroid/app/Activity;Landroid/content/Intent;)V",
  true,
)

///|
/// Navigate from sourceActivity to the activity specified by upIntent, finishing sourceActivity in the process.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#navigateUpTo(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] NavUtils::navigate_up_to(
  source_activity : T0,
  up_intent : T1,
) -> Unit {
  let args = m_nav_utils__navigate_up_to.borrow_args(2)
  let held0 = source_activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = up_intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  m_nav_utils__navigate_up_to.invoke_static_void(args)
  m_nav_utils__navigate_up_to.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nav_utils__should_up_recreate_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NavUtils", b"shouldUpRecreateTask", b"(Landroid/app/Activity;Landroid/content/Intent;)Z",
  true,
)

///|
/// Returns true if sourceActivity should recreate the task when navigating 'up' by using targetIntent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NavUtils#shouldUpRecreateTask(android.app.Activity,%20android.content.Intent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidContent.IsIntent] NavUtils::should_up_recreate_task(
  source_activity : T0,
  target_intent : T1,
) -> Bool {
  let args = m_nav_utils__should_up_recreate_task.borrow_args(2)
  let held0 = source_activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = target_intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_nav_utils__should_up_recreate_task.invoke_static_bool(args)
  m_nav_utils__should_up_recreate_task.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NavUtils::cast(obj : T) -> NavUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
