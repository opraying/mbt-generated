///|
/// Helper for accessing features in `android.app.ActivityOptions` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat>
/// java: androidx.core.app.ActivityOptionsCompat
pub struct ActivityOptionsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat with fn from_jobject(
  obj,
) {
  ActivityOptionsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityOptionsCompat with fn static_class_name() {
  Some(b"androidx/core/app/ActivityOptionsCompat")
}

///|
pub impl Eq for ActivityOptionsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityOptionsCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityOptionsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityOptionsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityOptionsCompat with Eq::{equal, not_equal}

///|
pub extend ActivityOptionsCompat with Hash::{hash_combine, hash}

///|
pub extend ActivityOptionsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityOptionsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityOptionsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityOptionsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityOptionsCompat {
  fn as_activity_options_compat(Self) -> ActivityOptionsCompat
}

///|
pub impl IsActivityOptionsCompat for ActivityOptionsCompat with fn as_activity_options_compat(
  self,
) {
  self
}

///|
pub extend ActivityOptionsCompat with IsActivityOptionsCompat::{
  as_activity_options_compat,
}

///|
pub impl @JavaLang.IsObject for ActivityOptionsCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityOptionsCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#EXTRA_USAGE_TIME_REPORT>
pub const ActivityOptionsCompat_EXTRA_USAGE_TIME_REPORT : String = "android.activity.usage_time"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#EXTRA_USAGE_TIME_REPORT_PACKAGES>
pub const ActivityOptionsCompat_EXTRA_USAGE_TIME_REPORT_PACKAGES : String = "android.usage_time_packages"

///|
let m_activity_options_compat__launch_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"getLaunchBounds", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the bounds that should be used to launch the activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#getLaunchBounds()>
pub fn ActivityOptionsCompat::launch_bounds(
  self : ActivityOptionsCompat,
) -> @AndroidGraphics.Rect? {
  let value = m_activity_options_compat__launch_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
let m_activity_options_compat__launch_display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"getLaunchDisplayId", b"()I", false,
)

///|
/// Gets the id of the display where activity should be launched.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#getLaunchDisplayId()>
pub fn ActivityOptionsCompat::launch_display_id(
  self : ActivityOptionsCompat,
) -> Int32 {
  let value = m_activity_options_compat__launch_display_id.invoke_i32_0(self.0)
  value
}

///|
let m_activity_options_compat__make_basic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeBasic", b"()Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create a basic ActivityOptions that has no special animation associated with it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeBasic()>
pub fn ActivityOptionsCompat::make_basic() -> ActivityOptionsCompat {
  let value = m_activity_options_compat__make_basic.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_clip_reveal_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeClipRevealAnimation", b"(Landroid/view/View;IIII)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where the new activity is revealed from a small originating area of the screen to its final full representation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeClipRevealAnimation(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ActivityOptionsCompat::make_clip_reveal_animation(
  source : T,
  start_x : Int32,
  start_y : Int32,
  width : Int32,
  height : Int32,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_clip_reveal_animation.borrow_args(
    5,
  )
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_x)
  args.set_i32(2, start_y)
  args.set_i32(3, width)
  args.set_i32(4, height)
  let value = m_activity_options_compat__make_clip_reveal_animation.invoke_static_obj(
    args,
  )
  m_activity_options_compat__make_clip_reveal_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_custom_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeCustomAnimation", b"(Landroid/content/Context;II)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions specifying a custom animation to run when the activity is displayed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeCustomAnimation(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] ActivityOptionsCompat::make_custom_animation(
  context : T,
  enter_res_id : Int32,
  exit_res_id : Int32,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_custom_animation.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, enter_res_id)
  args.set_i32(2, exit_res_id)
  let value = m_activity_options_compat__make_custom_animation.invoke_static_obj(
    args,
  )
  m_activity_options_compat__make_custom_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_scale_up_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeScaleUpAnimation", b"(Landroid/view/View;IIII)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where the new activity is scaled from a small originating area of the screen to its final full representation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeScaleUpAnimation(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ActivityOptionsCompat::make_scale_up_animation(
  source : T,
  start_x : Int32,
  start_y : Int32,
  start_width : Int32,
  start_height : Int32,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_scale_up_animation.borrow_args(5)
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start_x)
  args.set_i32(2, start_y)
  args.set_i32(3, start_width)
  args.set_i32(4, start_height)
  let value = m_activity_options_compat__make_scale_up_animation.invoke_static_obj(
    args,
  )
  m_activity_options_compat__make_scale_up_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_scene_transition_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeSceneTransitionAnimation", b"(Landroid/app/Activity;[Landroidx/core/util/Pair;)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions to transition between Activities using cross-Activity scene animations.
/// signature: (Landroid/app/Activity;[Landroidx/core/util/Pair<Landroid/view/View;Ljava/lang/String;>;)Landroidx/core/app/ActivityOptionsCompat;
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeSceneTransitionAnimation(android.app.Activity,%20androidx.core.util.Pair[])>
pub fn[T : @AndroidApp.IsActivity] ActivityOptionsCompat::make_scene_transition_animation(
  activity : T,
  shared_elements : @JniRuntime.JObjectArray[
    @AndroidxCoreUtil.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ]?,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_scene_transition_animation.borrow_args(
    2,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match shared_elements {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_activity_options_compat__make_scene_transition_animation.invoke_static_obj(
    args,
  )
  m_activity_options_compat__make_scene_transition_animation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_scene_transition_animation_view_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeSceneTransitionAnimation", b"(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions to transition between Activities using cross-Activity scene animations.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeSceneTransitionAnimation(android.app.Activity,%20android.view.View,%20java.lang.String)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidView.IsView] ActivityOptionsCompat::make_scene_transition_animation_view_string(
  activity : T0,
  shared_element : T1,
  shared_element_name : String,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_scene_transition_animation_view_string.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = shared_element.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, shared_element_name)
  let value = m_activity_options_compat__make_scene_transition_animation_view_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_activity_options_compat__make_scene_transition_animation_view_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_task_launch_behind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeTaskLaunchBehind", b"()Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// If set along with Intent.FLAG_ACTIVITY_NEW_DOCUMENT then the task being launched will not be presented to the user but will instead be only available through the recents task list.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeTaskLaunchBehind()>
pub fn ActivityOptionsCompat::make_task_launch_behind() -> ActivityOptionsCompat {
  let value = m_activity_options_compat__make_task_launch_behind.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__make_thumbnail_scale_up_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"makeThumbnailScaleUpAnimation", b"(Landroid/view/View;Landroid/graphics/Bitmap;II)Landroidx/core/app/ActivityOptionsCompat;",
  true,
)

///|
/// Create an ActivityOptions specifying an animation where a thumbnail is scaled from a given position to the new activity window that is being started.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#makeThumbnailScaleUpAnimation(android.view.View,%20android.graphics.Bitmap,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsBitmap] ActivityOptionsCompat::make_thumbnail_scale_up_animation(
  source : T0,
  thumbnail : T1,
  start_x : Int32,
  start_y : Int32,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__make_thumbnail_scale_up_animation.borrow_args(
    4,
  )
  let held0 = source.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = thumbnail.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start_x)
  args.set_i32(3, start_y)
  let value = m_activity_options_compat__make_thumbnail_scale_up_animation.invoke_static_obj(
    args,
  )
  m_activity_options_compat__make_thumbnail_scale_up_animation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#ActivityOptionsCompat()>
pub fn ActivityOptionsCompat::new() -> ActivityOptionsCompat {
  let made = m_activity_options_compat__new.invoke_new_0()
  match made {
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_options_compat__request_usage_time_report : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"requestUsageTimeReport", b"(Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Ask the the system track that time the user spends in the app being launched, and report it back once done.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#requestUsageTimeReport(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] ActivityOptionsCompat::request_usage_time_report(
  self : ActivityOptionsCompat,
  receiver : T,
) -> Unit {
  m_activity_options_compat__request_usage_time_report.invoke_void_obj(
    self.0,
    receiver.as_pending_intent().as_jobject(),
  )
}

///|
let m_activity_options_compat__set_launch_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"setLaunchBounds", b"(Landroid/graphics/Rect;)Landroidx/core/app/ActivityOptionsCompat;",
  false,
)

///|
/// Sets the bounds (window size) that the activity should be launched in.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#setLaunchBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] ActivityOptionsCompat::set_launch_bounds(
  self : ActivityOptionsCompat,
  screen_space_pixel_rect : T?,
) -> ActivityOptionsCompat {
  let held0 = match screen_space_pixel_rect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  let value = m_activity_options_compat__set_launch_bounds.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__set_launch_display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"setLaunchDisplayId", b"(I)Landroidx/core/app/ActivityOptionsCompat;",
  false,
)

///|
/// Sets the id of the display where the activity should be launched.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#setLaunchDisplayId(int)>
pub fn ActivityOptionsCompat::set_launch_display_id(
  self : ActivityOptionsCompat,
  launch_display_id : Int32,
) -> ActivityOptionsCompat {
  let value = m_activity_options_compat__set_launch_display_id.invoke_obj_i32(
    self.0,
    launch_display_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__set_pending_intent_background_activity_start_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"setPendingIntentBackgroundActivityStartMode",
  b"(I)Landroidx/core/app/ActivityOptionsCompat;", false,
)

///|
/// Sets the mode for allowing or denying the senders privileges to start background activities to the PendingIntent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#setPendingIntentBackgroundActivityStartMode(int)>
pub fn ActivityOptionsCompat::set_pending_intent_background_activity_start_mode(
  self : ActivityOptionsCompat,
  state : Int32,
) -> ActivityOptionsCompat {
  let value = m_activity_options_compat__set_pending_intent_background_activity_start_mode.invoke_obj_i32(
    self.0,
    state,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__set_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"setShareIdentityEnabled", b"(Z)Landroidx/core/app/ActivityOptionsCompat;",
  false,
)

///|
/// Sets whether the identity of the launching app should be shared with the activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#setShareIdentityEnabled(boolean)>
pub fn ActivityOptionsCompat::set_share_identity_enabled(
  self : ActivityOptionsCompat,
  share_identity : Bool,
) -> ActivityOptionsCompat {
  let args = m_activity_options_compat__set_share_identity_enabled.borrow_args(
    1,
  )
  args.set_bool(0, share_identity)
  let value = m_activity_options_compat__set_share_identity_enabled.invoke_obj(
    self.0,
    args,
  )
  m_activity_options_compat__set_share_identity_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActivityOptionsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityOptionsCompat::from_jobject(obj)
  }
}

///|
let m_activity_options_compat__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"toBundle", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Returns the created options as a Bundle, which can be passed to `androidx.core.content.ContextCompat#startActivity(Context, android.content.Intent, Bundle)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#toBundle()>
pub fn ActivityOptionsCompat::to_bundle(
  self : ActivityOptionsCompat,
) -> @AndroidOs.Bundle? {
  let value = m_activity_options_compat__to_bundle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_activity_options_compat__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityOptionsCompat", b"update", b"(Landroidx/core/app/ActivityOptionsCompat;)V",
  false,
)

///|
/// Update the current values in this ActivityOptions from those supplied in otherOptions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityOptionsCompat#update(androidx.core.app.ActivityOptionsCompat)>
pub fn[T : IsActivityOptionsCompat] ActivityOptionsCompat::update(
  self : ActivityOptionsCompat,
  other_options : T,
) -> Unit {
  m_activity_options_compat__update.invoke_void_obj(
    self.0,
    other_options.as_activity_options_compat().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityOptionsCompat::cast(
  obj : T,
) -> ActivityOptionsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
