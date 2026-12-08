///|
/// Helper class for building an options Bundle that can be used with `android.content.Context#startActivity(android.content.Intent, android.os.Bundle)` Context.startActivity(Intent, Bundle)}
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions>
/// java: android.app.ActivityOptions
pub struct ActivityOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityOptions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptions with fn from_jobject(obj) {
  ActivityOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptions with fn static_class_name() {
  Some(b"android/app/ActivityOptions")
}

///|
pub impl Eq for ActivityOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityOptions with Eq::{equal, not_equal}

///|
pub extend ActivityOptions with Hash::{hash_combine, hash}

///|
pub extend ActivityOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityOptions {
  fn as_activity_options(Self) -> ActivityOptions
}

///|
pub impl IsActivityOptions for ActivityOptions with fn as_activity_options(self) {
  self
}

///|
pub extend ActivityOptions with IsActivityOptions::{as_activity_options}

///|
pub impl @JavaLang.IsObject for ActivityOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityOptions with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#EXTRA_USAGE_TIME_REPORT>
pub const ActivityOptions_EXTRA_USAGE_TIME_REPORT : String = "android.activity.usage_time"

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#EXTRA_USAGE_TIME_REPORT_PACKAGES>
pub const ActivityOptions_EXTRA_USAGE_TIME_REPORT_PACKAGES : String = "android.usage_time_packages"

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#MODE_BACKGROUND_ACTIVITY_START_ALLOWED>
pub const ActivityOptions_MODE_BACKGROUND_ACTIVITY_START_ALLOWED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#MODE_BACKGROUND_ACTIVITY_START_DENIED>
pub const ActivityOptions_MODE_BACKGROUND_ACTIVITY_START_DENIED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#MODE_BACKGROUND_ACTIVITY_START_SYSTEM_DEFINED>
pub const ActivityOptions_MODE_BACKGROUND_ACTIVITY_START_SYSTEM_DEFINED : Int32 = 0

///|
let m_activity_options__is_pending_intent_background_activity_launch_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"isPendingIntentBackgroundActivityLaunchAllowed",
  b"()Z", false,
)

///|
/// Get PendingIntent activity is allowed to be started in the background if the caller can start background activities.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#isPendingIntentBackgroundActivityLaunchAllowed()>
pub fn ActivityOptions::is_pending_intent_background_activity_launch_allowed(
  self : ActivityOptions,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_options__is_pending_intent_background_activity_launch_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ActivityOptions::is_pending_intent_background_activity_launch_allowed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__is_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"isShareIdentityEnabled", b"()Z", false,
)

///|
/// Returns whether the launching app has opted-in to sharing its identity with the launched activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#isShareIdentityEnabled()>
pub fn ActivityOptions::is_share_identity_enabled(
  self : ActivityOptions,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity_options__is_share_identity_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ActivityOptions::is_share_identity_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__launch_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getLaunchBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the bounds that should be used to launch the activity.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getLaunchBounds()>
pub fn ActivityOptions::launch_bounds(
  self : ActivityOptions,
) -> @AndroidGraphics.Rect? {
  let value = m_activity_options__launch_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_activity_options__launch_display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getLaunchDisplayId", b"()I", false,
)

///|
/// Gets the id of the display where activity should be launched.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getLaunchDisplayId()>
pub fn ActivityOptions::launch_display_id(self : ActivityOptions) -> Int32 {
  let value = m_activity_options__launch_display_id.invoke_i32_0(self.0)
  value
}

///|
let m_activity_options__lock_task_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getLockTaskMode", b"()Z", false,
)

///|
/// Gets whether the activity is to be launched into LockTask mode.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getLockTaskMode()>
pub fn ActivityOptions::lock_task_mode(
  self : ActivityOptions,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_activity_options__lock_task_mode.invoke_bool_0(self.0)
  value
}

///|
pub fn ActivityOptions::lock_task_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity_options__make_basic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeBasic", b"()Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create a basic ActivityOptions that has no special animation associated with it.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeBasic()>
pub fn ActivityOptions::make_basic() -> ActivityOptions? {
  let value = m_activity_options__make_basic.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_clip_reveal_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeClipRevealAnimation", b"(Landroid/view/View;IIII)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where the new activity is revealed from a small originating area of the screen to its final full representation.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeClipRevealAnimation(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ActivityOptions::make_clip_reveal_animation(
  source : T,
  start_x : Int32,
  start_y : Int32,
  width : Int32,
  height : Int32,
) -> ActivityOptions? {
  let args = m_activity_options__make_clip_reveal_animation.borrow_args(5)
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_x)
  args.set_i32(2, start_y)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let value = m_activity_options__make_clip_reveal_animation.invoke_static_obj(
    args,
  )
  m_activity_options__make_clip_reveal_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_custom_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeCustomAnimation", b"(Landroid/content/Context;II)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions specifying a custom animation to run when the activity is displayed.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeCustomAnimation(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] ActivityOptions::make_custom_animation(
  context : T,
  enter_res_id : Int32,
  exit_res_id : Int32,
) -> ActivityOptions? {
  let args = m_activity_options__make_custom_animation.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, enter_res_id)
  args.set_i32(2, exit_res_id)
  let value = m_activity_options__make_custom_animation.invoke_static_obj(args)
  m_activity_options__make_custom_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_custom_animation_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeCustomAnimation", b"(Landroid/content/Context;III)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions specifying a custom animation to run when the activity is displayed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeCustomAnimation(android.content.Context,%20int,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] ActivityOptions::make_custom_animation_int(
  context : T,
  enter_res_id : Int32,
  exit_res_id : Int32,
  background_color : Int32,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_activity_options__make_custom_animation_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, enter_res_id)
  args.set_i32(2, exit_res_id)
  args.set_i32(3, background_color)
  let value = m_activity_options__make_custom_animation_int.invoke_static_obj(
    args,
  )
  m_activity_options__make_custom_animation_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::make_custom_animation_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__make_launch_into_pip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeLaunchIntoPip", b"(Landroid/app/PictureInPictureParams;)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Creates an `ActivityOptions` instance that launch into picture-in-picture.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeLaunchIntoPip(android.app.PictureInPictureParams)>
pub fn[T : IsPictureInPictureParams] ActivityOptions::make_launch_into_pip(
  picture_in_picture_params : T,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_options__make_launch_into_pip.invoke_static_obj_obj(
    picture_in_picture_params.as_picture_in_picture_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::make_launch_into_pip_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__make_scale_up_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeScaleUpAnimation", b"(Landroid/view/View;IIII)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where the new activity is scaled from a small originating area of the screen to its final full representation.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeScaleUpAnimation(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ActivityOptions::make_scale_up_animation(
  source : T,
  start_x : Int32,
  start_y : Int32,
  width : Int32,
  height : Int32,
) -> ActivityOptions? {
  let args = m_activity_options__make_scale_up_animation.borrow_args(5)
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_x)
  args.set_i32(2, start_y)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let value = m_activity_options__make_scale_up_animation.invoke_static_obj(
    args,
  )
  m_activity_options__make_scale_up_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_scene_transition_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeSceneTransitionAnimation", b"(Landroid/app/Activity;[Landroid/util/Pair;)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions to transition between Activities using cross-Activity scene animations.
/// signature: (Landroid/app/Activity;[Landroid/util/Pair<Landroid/view/View;Ljava/lang/String;>;)Landroid/app/ActivityOptions;
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeSceneTransitionAnimation(android.app.Activity,%20android.util.Pair[])>
pub fn[T : IsActivity] ActivityOptions::make_scene_transition_animation(
  activity : T,
  shared_elements : @JniRuntime.JObjectArray[
    @AndroidUtil.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> ActivityOptions? {
  let args = m_activity_options__make_scene_transition_animation.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_elements.as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_options__make_scene_transition_animation.invoke_static_obj(
    args,
  )
  m_activity_options__make_scene_transition_animation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_scene_transition_animation_view_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeSceneTransitionAnimation", b"(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions to transition between Activities using cross-Activity scene animations.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeSceneTransitionAnimation(android.app.Activity,%20android.view.View,%20java.lang.String)>
pub fn[T0 : IsActivity, T1 : @AndroidView.IsView] ActivityOptions::make_scene_transition_animation_view_string(
  activity : T0,
  shared_element : T1,
  shared_element_name : String,
) -> ActivityOptions? {
  let args = m_activity_options__make_scene_transition_animation_view_string.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_element.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, shared_element_name)
  let value = m_activity_options__make_scene_transition_animation_view_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_activity_options__make_scene_transition_animation_view_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_task_launch_behind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeTaskLaunchBehind", b"()Landroid/app/ActivityOptions;",
  true,
)

///|
/// If set along with Intent.FLAG_ACTIVITY_NEW_DOCUMENT then the task being launched will not be presented to the user but will instead be only available through the recents task list.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeTaskLaunchBehind()>
pub fn ActivityOptions::make_task_launch_behind() -> ActivityOptions? {
  let value = m_activity_options__make_task_launch_behind.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__make_thumbnail_scale_up_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"makeThumbnailScaleUpAnimation", b"(Landroid/view/View;Landroid/graphics/Bitmap;II)Landroid/app/ActivityOptions;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where a thumbnail is scaled from a given position to the new activity window that is being started.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#makeThumbnailScaleUpAnimation(android.view.View,%20android.graphics.Bitmap,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsBitmap] ActivityOptions::make_thumbnail_scale_up_animation(
  source : T0,
  thumbnail : T1,
  start_x : Int32,
  start_y : Int32,
) -> ActivityOptions? {
  let args = m_activity_options__make_thumbnail_scale_up_animation.borrow_args(
    4,
  )
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = thumbnail.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start_x)
  args.set_i32(3, start_y)
  let value = m_activity_options__make_thumbnail_scale_up_animation.invoke_static_obj(
    args,
  )
  m_activity_options__make_thumbnail_scale_up_animation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__pending_intent_background_activity_start_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getPendingIntentBackgroundActivityStartMode",
  b"()I", false,
)

///|
/// Get the mode for allowing or denying the senders privileges to start background activities to the PendingIntent.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getPendingIntentBackgroundActivityStartMode()>
pub fn ActivityOptions::pending_intent_background_activity_start_mode(
  self : ActivityOptions,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity_options__pending_intent_background_activity_start_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ActivityOptions::pending_intent_background_activity_start_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__pending_intent_creator_background_activity_start_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getPendingIntentCreatorBackgroundActivityStartMode",
  b"()I", false,
)

///|
/// Returns the mode to start background activities granted by the creator of the `PendingIntent`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getPendingIntentCreatorBackgroundActivityStartMode()>
pub fn ActivityOptions::pending_intent_creator_background_activity_start_mode(
  self : ActivityOptions,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity_options__pending_intent_creator_background_activity_start_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ActivityOptions::pending_intent_creator_background_activity_start_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__request_usage_time_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"requestUsageTimeReport", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Ask the system track that time the user spends in the app being launched, and report it back once done.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#requestUsageTimeReport(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] ActivityOptions::request_usage_time_report(
  self : ActivityOptions,
  receiver : T,
) -> Unit {
  m_activity_options__request_usage_time_report.invoke_void_obj(
    self.0,
    receiver.as_pending_intent().as_jobject(),
  )
}

///|
let m_activity_options__set_app_verification_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setAppVerificationBundle", b"(Landroid/os/Bundle;)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Set the `Bundle` that is provided to the app installer for additional verification if the call to `Context#startActivity` results in an app being installed.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setAppVerificationBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ActivityOptions::set_app_verification_bundle(
  self : ActivityOptions,
  bundle : T,
) -> ActivityOptions? {
  let value = m_activity_options__set_app_verification_bundle.invoke_obj_obj(
    self.0,
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__set_launch_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setLaunchBounds", b"(Landroid/graphics/Rect;)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Sets the bounds (window size and position) that the activity should be launched in.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setLaunchBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ActivityOptions::set_launch_bounds(
  self : ActivityOptions,
  screen_space_pixel_rect : T?,
) -> ActivityOptions? {
  let held0 = match screen_space_pixel_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_activity_options__set_launch_bounds.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__set_launch_display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setLaunchDisplayId", b"(I)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Sets the id of the display where the activity should be launched.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setLaunchDisplayId(int)>
pub fn ActivityOptions::set_launch_display_id(
  self : ActivityOptions,
  launch_display_id : Int32,
) -> ActivityOptions? {
  let value = m_activity_options__set_launch_display_id.invoke_obj_i32(
    self.0,
    launch_display_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
let m_activity_options__set_lock_task_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setLockTaskEnabled", b"(Z)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Sets whether the activity is to be launched into LockTask mode.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setLockTaskEnabled(boolean)>
pub fn ActivityOptions::set_lock_task_enabled(
  self : ActivityOptions,
  lock_task_mode : Bool,
) -> ActivityOptions? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_activity_options__set_lock_task_enabled.borrow_args(1)
  args.set_bool(0, lock_task_mode)
  let value = m_activity_options__set_lock_task_enabled.invoke_obj(self.0, args)
  m_activity_options__set_lock_task_enabled.release_args()
  match value {
    None => None
    Some(obj) => Some(ActivityOptions::from_jobject(obj))
  }
}

///|
pub fn ActivityOptions::set_lock_task_enabled_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_activity_options__set_pending_intent_background_activity_launch_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setPendingIntentBackgroundActivityLaunchAllowed",
  b"(Z)V", false,
)

///|
/// Set PendingIntent activity is allowed to be started in the background if the caller can start background activities.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setPendingIntentBackgroundActivityLaunchAllowed(boolean)>
pub fn ActivityOptions::set_pending_intent_background_activity_launch_allowed(
  self : ActivityOptions,
  allowed : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_activity_options__set_pending_intent_background_activity_launch_allowed.invoke_void_bool(
    self.0,
    allowed,
  )
}

///|
pub fn ActivityOptions::set_pending_intent_background_activity_launch_allowed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__set_pending_intent_background_activity_start_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setPendingIntentBackgroundActivityStartMode",
  b"(I)Landroid/app/ActivityOptions;", false,
)

///|
/// Sets the mode for allowing or denying the senders privileges to start background activities to the PendingIntent.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setPendingIntentBackgroundActivityStartMode(int)>
pub fn ActivityOptions::set_pending_intent_background_activity_start_mode(
  self : ActivityOptions,
  state : Int32,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity_options__set_pending_intent_background_activity_start_mode.invoke_obj_i32(
    self.0,
    state,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::set_pending_intent_background_activity_start_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__set_pending_intent_creator_background_activity_start_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setPendingIntentCreatorBackgroundActivityStartMode",
  b"(I)Landroid/app/ActivityOptions;", false,
)

///|
/// Allow a `PendingIntent` to use the privilege of its creator to start background activities.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setPendingIntentCreatorBackgroundActivityStartMode(int)>
pub fn ActivityOptions::set_pending_intent_creator_background_activity_start_mode(
  self : ActivityOptions,
  mode : Int32,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_activity_options__set_pending_intent_creator_background_activity_start_mode.invoke_obj_i32(
    self.0,
    mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::set_pending_intent_creator_background_activity_start_mode_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__set_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setShareIdentityEnabled", b"(Z)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Sets whether the identity of the launching app should be shared with the activity.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setShareIdentityEnabled(boolean)>
pub fn ActivityOptions::set_share_identity_enabled(
  self : ActivityOptions,
  share_identity : Bool,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_activity_options__set_share_identity_enabled.borrow_args(1)
  args.set_bool(0, share_identity)
  let value = m_activity_options__set_share_identity_enabled.invoke_obj(
    self.0,
    args,
  )
  m_activity_options__set_share_identity_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::set_share_identity_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_activity_options__set_splash_screen_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"setSplashScreenStyle", b"(I)Landroid/app/ActivityOptions;",
  false,
)

///|
/// Sets the preferred splash screen style of the opening activities.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#setSplashScreenStyle(int)>
pub fn ActivityOptions::set_splash_screen_style(
  self : ActivityOptions,
  style : Int32,
) -> ActivityOptions raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_options__set_splash_screen_style.invoke_obj_i32(
    self.0,
    style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptions::from_jobject(obj)
  }
}

///|
pub fn ActivityOptions::set_splash_screen_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__splash_screen_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"getSplashScreenStyle", b"()I", false,
)

///|
/// Gets the style can be used for cold-launching an activity.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#getSplashScreenStyle()>
pub fn ActivityOptions::splash_screen_style(
  self : ActivityOptions,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_activity_options__splash_screen_style.invoke_i32_0(self.0)
  value
}

///|
pub fn ActivityOptions::splash_screen_style_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_activity_options__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"toBundle", b"()Landroid/os/Bundle;", false,
)

///|
/// Returns the created options as a Bundle, which can be passed to `android.content.Context#startActivity(android.content.Intent, android.os.Bundle)` Context.startActivity(Intent, Bundle)}
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#toBundle()>
pub fn ActivityOptions::to_bundle(self : ActivityOptions) -> @AndroidOs.Bundle? {
  let value = m_activity_options__to_bundle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_activity_options__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#toString()>
pub fn ActivityOptions::to_string_(self : ActivityOptions) -> String? {
  let value = m_activity_options__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_activity_options__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ActivityOptions", b"update", b"(Landroid/app/ActivityOptions;)V",
  false,
)

///|
/// Update the current values in this ActivityOptions from those supplied in otherOptions.
/// Docs: <https://developer.android.com/reference/android/app/ActivityOptions#update(android.app.ActivityOptions)>
pub fn[T : IsActivityOptions] ActivityOptions::update(
  self : ActivityOptions,
  other_options : T,
) -> Unit {
  m_activity_options__update.invoke_void_obj(
    self.0,
    other_options.as_activity_options().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityOptions::cast(
  obj : T,
) -> ActivityOptions? {
  @JniRuntime.cast(obj.as_jobject())
}
