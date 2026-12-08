///|
/// Helper for accessing features in `android.app.Activity`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat>
/// java: androidx.core.app.ActivityCompat
pub struct ActivityCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat with fn from_jobject(obj) {
  ActivityCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat with fn static_class_name() {
  Some(b"androidx/core/app/ActivityCompat")
}

///|
pub impl Eq for ActivityCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityCompat with Eq::{equal, not_equal}

///|
pub extend ActivityCompat with Hash::{hash_combine, hash}

///|
pub extend ActivityCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityCompat {
  fn as_activity_compat(Self) -> ActivityCompat
}

///|
pub impl IsActivityCompat for ActivityCompat with fn as_activity_compat(self) {
  self
}

///|
pub extend ActivityCompat with IsActivityCompat::{as_activity_compat}

///|
pub impl @AndroidxCoreContent.IsContextCompat for ActivityCompat with fn as_context_compat(
  self,
) {
  @AndroidxCoreContent.ContextCompat::from_jobject(self.0)
}

///|
pub extend ActivityCompat with @AndroidxCoreContent.IsContextCompat::{
  as_context_compat,
}

///|
pub impl @JavaLang.IsObject for ActivityCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityCompat with @JavaLang.IsObject::{as_object}

///|
let m_activity_compat__finish_affinity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"finishAffinity", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Finish this activity, and tries to finish all activities immediately below it in the current task that have the same affinity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#finishAffinity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::finish_affinity(
  activity : T,
) -> Unit {
  m_activity_compat__finish_affinity.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
let m_activity_compat__finish_after_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"finishAfterTransition", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Reverses the Activity Scene entry Transition and triggers the calling Activity to reverse its exit Transition.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#finishAfterTransition(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::finish_after_transition(
  activity : T,
) -> Unit {
  m_activity_compat__finish_after_transition.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
let m_activity_compat__get_referrer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"getReferrer", b"(Landroid/app/Activity;)Landroid/net/Uri;",
  true,
)

///|
/// Return information about who launched this activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#getReferrer(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::get_referrer(
  activity : T,
) -> @AndroidNet.Uri? {
  let value = m_activity_compat__get_referrer.invoke_static_obj_obj(
    activity.as_activity().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_activity_compat__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"invalidateOptionsMenu", b"(Landroid/app/Activity;)Z",
  true,
)

///|
/// Invalidate the activity's options menu, if able.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#invalidateOptionsMenu(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::invalidate_options_menu(
  activity : T,
) -> Bool {
  let value = m_activity_compat__invalidate_options_menu.invoke_static_bool_obj(
    activity.as_activity().as_jobject(),
  )
  value
}

///|
let m_activity_compat__is_launched_from_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"isLaunchedFromBubble", b"(Landroid/app/Activity;)Z",
  true,
)

///|
/// Indicates whether this activity is launched from a bubble.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#isLaunchedFromBubble(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::is_launched_from_bubble(
  activity : T,
) -> Bool {
  let value = m_activity_compat__is_launched_from_bubble.invoke_static_bool_obj(
    activity.as_activity().as_jobject(),
  )
  value
}

///|
let m_activity_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"<init>", b"()V", false,
)

///|
/// This class should not be instantiated, but the constructor must be visible for the class to be extended (as in support-v13).
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#ActivityCompat()>
pub fn ActivityCompat::new() -> ActivityCompat {
  let made = m_activity_compat__new.invoke_new_0()
  match made {
    Some(obj) => ActivityCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_compat__permission_compat_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"getPermissionCompatDelegate", b"()Landroidx/core/app/ActivityCompat$PermissionCompatDelegate;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#getPermissionCompatDelegate()>
pub fn ActivityCompat::permission_compat_delegate() -> ActivityCompat_PermissionCompatDelegate? {
  let value = m_activity_compat__permission_compat_delegate.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) =>
      Some(ActivityCompat_PermissionCompatDelegate::from_jobject(obj))
  }
}

///|
let m_activity_compat__postpone_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"postponeEnterTransition", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#postponeEnterTransition(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::postpone_enter_transition(
  activity : T,
) -> Unit {
  m_activity_compat__postpone_enter_transition.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
let m_activity_compat__recreate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"recreate", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Cause the given Activity to be recreated with a new instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#recreate(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::recreate(
  activity : T,
) -> Unit {
  m_activity_compat__recreate.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
let m_activity_compat__request_drag_and_drop_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"requestDragAndDropPermissions", b"(Landroid/app/Activity;Landroid/view/DragEvent;)Landroidx/core/view/DragAndDropPermissionsCompat;",
  true,
)

///|
/// Create `DragAndDropPermissionsCompat` object bound to this activity and controlling the access permissions for content URIs associated with the `android.view.DragEvent`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#requestDragAndDropPermissions(android.app.Activity,%20android.view.DragEvent)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : @AndroidView.IsDragEvent] ActivityCompat::request_drag_and_drop_permissions(
  activity : T0,
  drag_event : T1,
) -> @AndroidxCoreView.DragAndDropPermissionsCompat? {
  let args = m_activity_compat__request_drag_and_drop_permissions.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = drag_event.as_drag_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_activity_compat__request_drag_and_drop_permissions.invoke_static_obj(
    args,
  )
  m_activity_compat__request_drag_and_drop_permissions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreView.DragAndDropPermissionsCompat::from_jobject(obj))
  }
}

///|
let m_activity_compat__request_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"requestPermissions", b"(Landroid/app/Activity;[Ljava/lang/String;I)V",
  true,
)

///|
/// Requests permissions to be granted to this application.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#requestPermissions(android.app.Activity,%20java.lang.String[],%20int)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::request_permissions(
  activity : T,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Unit {
  let args = m_activity_compat__request_permissions.borrow_args(3)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  m_activity_compat__request_permissions.invoke_static_void(args)
  m_activity_compat__request_permissions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity_compat__require_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"requireViewById", b"(Landroid/app/Activity;I)Landroid/view/View;",
  true,
)

///|
/// Finds a view that was identified by the `android:id` XML attribute that was processed in `Activity#onCreate`, or throws an IllegalArgumentException if the ID is invalid, or there is
/// signature: <T:Landroid/view/View;>(Landroid/app/Activity;I)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#requireViewById(android.app.Activity,%20int)>
pub fn[W : @AndroidApp.IsActivity] ActivityCompat::require_view_by_id(
  activity : W,
  id : Int32,
) -> @AndroidView.View {
  let args = m_activity_compat__require_view_by_id.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_activity_compat__require_view_by_id.invoke_static_obj(args)
  m_activity_compat__require_view_by_id.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_activity_compat__set_enter_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"setEnterSharedElementCallback", b"(Landroid/app/Activity;Landroidx/core/app/SharedElementCallback;)V",
  true,
)

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#setEnterSharedElementCallback(android.app.Activity,%20androidx.core.app.SharedElementCallback)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : IsSharedElementCallback] ActivityCompat::set_enter_shared_element_callback(
  activity : T0,
  callback : T1?,
) -> Unit {
  let args = m_activity_compat__set_enter_shared_element_callback.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_shared_element_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_activity_compat__set_enter_shared_element_callback.invoke_static_void(args)
  m_activity_compat__set_enter_shared_element_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity_compat__set_exit_shared_element_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"setExitSharedElementCallback", b"(Landroid/app/Activity;Landroidx/core/app/SharedElementCallback;)V",
  true,
)

///|
/// When `android.app.ActivityOptions#makeSceneTransitionAnimation(Activity,` android.view.View, String)} was used to start an Activity, callback will be called to handle shared elements
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#setExitSharedElementCallback(android.app.Activity,%20androidx.core.app.SharedElementCallback)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : IsSharedElementCallback] ActivityCompat::set_exit_shared_element_callback(
  activity : T0,
  callback : T1?,
) -> Unit {
  let args = m_activity_compat__set_exit_shared_element_callback.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_shared_element_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_activity_compat__set_exit_shared_element_callback.invoke_static_void(args)
  m_activity_compat__set_exit_shared_element_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity_compat__set_locus_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"setLocusContext", b"(Landroid/app/Activity;Landroidx/core/content/LocusIdCompat;Landroid/os/Bundle;)V",
  true,
)

///|
/// Sets the `LocusIdCompat` for this activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#setLocusContext(android.app.Activity,%20androidx.core.content.LocusIdCompat,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidxCoreContent.IsLocusIdCompat,
  T2 : @AndroidOs.IsBundle,
] ActivityCompat::set_locus_context(
  activity : T0,
  locus_id : T1?,
  bundle : T2?,
) -> Unit {
  let args = m_activity_compat__set_locus_context.borrow_args(3)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match locus_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locus_id_compat().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match bundle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_activity_compat__set_locus_context.invoke_static_void(args)
  m_activity_compat__set_locus_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_activity_compat__set_permission_compat_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"setPermissionCompatDelegate", b"(Landroidx/core/app/ActivityCompat$PermissionCompatDelegate;)V",
  true,
)

///|
/// Sets the permission delegate for `ActivityCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#setPermissionCompatDelegate(androidx.core.app.ActivityCompat.PermissionCompatDelegate)>
pub fn[T : IsActivityCompat_PermissionCompatDelegate] ActivityCompat::set_permission_compat_delegate(
  delegate : T,
) -> Unit {
  m_activity_compat__set_permission_compat_delegate.invoke_static_void_obj(
    delegate.as_activity_compat_permission_compat_delegate().as_jobject(),
  )
}

///|
let m_activity_compat__should_show_request_permission_rationale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"shouldShowRequestPermissionRationale", b"(Landroid/app/Activity;Ljava/lang/String;)Z",
  true,
)

///|
/// Gets whether you should show UI with rationale before requesting a permission.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#shouldShowRequestPermissionRationale(android.app.Activity,%20java.lang.String)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::should_show_request_permission_rationale(
  activity : T,
  permission : String,
) -> Bool {
  let args = m_activity_compat__should_show_request_permission_rationale.borrow_args(
    2,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  let value = m_activity_compat__should_show_request_permission_rationale.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_activity_compat__should_show_request_permission_rationale.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_activity_compat__start_activity_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"startActivityForResult", b"(Landroid/app/Activity;Landroid/content/Intent;ILandroid/os/Bundle;)V",
  true,
)

///|
/// Start new activity with options, if able, for which you would like a result when it finished.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#startActivityForResult(android.app.Activity,%20android.content.Intent,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsIntent,
  T3 : @AndroidOs.IsBundle,
] ActivityCompat::start_activity_for_result(
  activity : T0,
  intent : T1,
  request_code : Int32,
  options : T3?,
) -> Unit {
  let args = m_activity_compat__start_activity_for_result.borrow_args(4)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_activity_compat__start_activity_for_result.invoke_static_void(args)
  m_activity_compat__start_activity_for_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_activity_compat__start_intent_sender_for_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"startIntentSenderForResult", b"(Landroid/app/Activity;Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V",
  true,
)

///|
/// Start new IntentSender with options, if able, for which you would like a result when it finished.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#startIntentSenderForResult(android.app.Activity,%20android.content.IntentSender,%20int,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidContent.IsIntentSender,
  T3 : @AndroidContent.IsIntent,
  T7 : @AndroidOs.IsBundle,
] ActivityCompat::start_intent_sender_for_result(
  activity : T0,
  intent : T1,
  request_code : Int32,
  fill_in_intent : T3?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T7?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_activity_compat__start_intent_sender_for_result.borrow_args(8)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent_sender().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let held3 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, flags_mask)
  args.set_i32(5, flags_values)
  args.set_i32(6, extra_flags)
  let held7 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_activity_compat__start_intent_sender_for_result.invoke_static_void(args)
  m_activity_compat__start_intent_sender_for_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held7)
  @JniRuntime.check_jni()
}

///|
let m_activity_compat__start_postponed_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat", b"startPostponedEnterTransition", b"(Landroid/app/Activity;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat#startPostponedEnterTransition(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat::start_postponed_enter_transition(
  activity : T,
) -> Unit {
  m_activity_compat__start_postponed_enter_transition.invoke_static_void_obj(
    activity.as_activity().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityCompat::cast(
  obj : T,
) -> ActivityCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
