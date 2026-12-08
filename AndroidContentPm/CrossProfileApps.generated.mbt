///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps>
/// java: android.content.pm.CrossProfileApps
pub struct CrossProfileApps(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CrossProfileApps with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CrossProfileApps with fn from_jobject(obj) {
  CrossProfileApps(obj)
}

///|
pub impl @JniRuntime.JavaObject for CrossProfileApps with fn static_class_name() {
  Some(b"android/content/pm/CrossProfileApps")
}

///|
pub impl Eq for CrossProfileApps with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CrossProfileApps with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CrossProfileApps with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CrossProfileApps with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CrossProfileApps with Eq::{equal, not_equal}

///|
pub extend CrossProfileApps with Hash::{hash_combine, hash}

///|
pub extend CrossProfileApps with Show::{output, to_string}

///|
pub impl @debug.Debug for CrossProfileApps with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CrossProfileApps",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CrossProfileApps with @debug.Debug::{to_repr}

///|
pub(open) trait IsCrossProfileApps {
  fn as_cross_profile_apps(Self) -> CrossProfileApps
}

///|
pub impl IsCrossProfileApps for CrossProfileApps with fn as_cross_profile_apps(
  self,
) {
  self
}

///|
pub extend CrossProfileApps with IsCrossProfileApps::{as_cross_profile_apps}

///|
pub impl @JavaLang.IsObject for CrossProfileApps with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CrossProfileApps with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#ACTION_CAN_INTERACT_ACROSS_PROFILES_CHANGED>
pub const CrossProfileApps_ACTION_CAN_INTERACT_ACROSS_PROFILES_CHANGED : String = "android.content.pm.action.CAN_INTERACT_ACROSS_PROFILES_CHANGED"

///|
let m_cross_profile_apps__can_interact_across_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"canInteractAcrossProfiles", b"()Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#canInteractAcrossProfiles()>
pub fn CrossProfileApps::can_interact_across_profiles(
  self : CrossProfileApps,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_cross_profile_apps__can_interact_across_profiles.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn CrossProfileApps::can_interact_across_profiles_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_cross_profile_apps__can_request_interact_across_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"canRequestInteractAcrossProfiles", b"()Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#canRequestInteractAcrossProfiles()>
pub fn CrossProfileApps::can_request_interact_across_profiles(
  self : CrossProfileApps,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_cross_profile_apps__can_request_interact_across_profiles.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn CrossProfileApps::can_request_interact_across_profiles_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_cross_profile_apps__create_request_interact_across_profiles_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"createRequestInteractAcrossProfilesIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#createRequestInteractAcrossProfilesIntent()>
pub fn CrossProfileApps::create_request_interact_across_profiles_intent(
  self : CrossProfileApps,
) -> @AndroidContent.Intent raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_cross_profile_apps__create_request_interact_across_profiles_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
pub fn CrossProfileApps::create_request_interact_across_profiles_intent_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_cross_profile_apps__get_profile_switching_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"getProfileSwitchingIconDrawable", b"(Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#getProfileSwitchingIconDrawable(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] CrossProfileApps::get_profile_switching_icon_drawable(
  self : CrossProfileApps,
  user_handle : T,
) -> @AndroidGraphicsDrawable.Drawable raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_cross_profile_apps__get_profile_switching_icon_drawable.invoke_obj_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsDrawable.Drawable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsDrawable.Drawable::from_jobject(obj)
  }
}

///|
pub fn CrossProfileApps::get_profile_switching_icon_drawable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_cross_profile_apps__get_profile_switching_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"getProfileSwitchingLabel", b"(Landroid/os/UserHandle;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#getProfileSwitchingLabel(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] CrossProfileApps::get_profile_switching_label(
  self : CrossProfileApps,
  user_handle : T,
) -> @JavaLang.CharSequence raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_cross_profile_apps__get_profile_switching_label.invoke_obj_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn CrossProfileApps::get_profile_switching_label_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_cross_profile_apps__is_managed_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"isManagedProfile", b"(Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#isManagedProfile(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] CrossProfileApps::is_managed_profile(
  self : CrossProfileApps,
  user_handle : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_cross_profile_apps__is_managed_profile.invoke_bool_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  value
}

///|
pub fn CrossProfileApps::is_managed_profile_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_cross_profile_apps__is_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"isProfile", b"(Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#isProfile(android.os.UserHandle)>
pub fn[T : @AndroidOs.IsUserHandle] CrossProfileApps::is_profile(
  self : CrossProfileApps,
  user_handle : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_cross_profile_apps__is_profile.invoke_bool_obj(
    self.0,
    user_handle.as_user_handle().as_jobject(),
  )
  value
}

///|
pub fn CrossProfileApps::is_profile_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_cross_profile_apps__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"startActivity", b"(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/app/Activity;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#startActivity(android.content.Intent,%20android.os.UserHandle,%20android.app.Activity)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] CrossProfileApps::start_activity(
  self : CrossProfileApps,
  intent : T0,
  target_user : T1,
  calling_activity : @JniRuntime.JObject?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_cross_profile_apps__start_activity.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target_user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match calling_activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  m_cross_profile_apps__start_activity.invoke_void(self.0, args)
  m_cross_profile_apps__start_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn CrossProfileApps::start_activity_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_cross_profile_apps__start_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"startActivity", b"(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#startActivity(android.content.Intent,%20android.os.UserHandle,%20android.app.Activity,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidOs.IsBundle,
] CrossProfileApps::start_activity_bundle(
  self : CrossProfileApps,
  intent : T0,
  target_user : T1,
  calling_activity : @JniRuntime.JObject?,
  options : T3?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_cross_profile_apps__start_activity_bundle.borrow_args(4)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = target_user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match calling_activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_cross_profile_apps__start_activity_bundle.invoke_void(self.0, args)
  m_cross_profile_apps__start_activity_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn CrossProfileApps::start_activity_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_cross_profile_apps__start_main_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"startMainActivity", b"(Landroid/content/ComponentName;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#startMainActivity(android.content.ComponentName,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @AndroidOs.IsUserHandle] CrossProfileApps::start_main_activity(
  self : CrossProfileApps,
  component : T0,
  target_user : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_cross_profile_apps__start_main_activity.invoke_void_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    target_user.as_user_handle().as_jobject(),
  )
}

///|
pub fn CrossProfileApps::start_main_activity_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_cross_profile_apps__start_main_activity_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"startMainActivity", b"(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/app/Activity;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#startMainActivity(android.content.ComponentName,%20android.os.UserHandle,%20android.app.Activity,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsComponentName,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidOs.IsBundle,
] CrossProfileApps::start_main_activity_activity_bundle(
  self : CrossProfileApps,
  component : T0,
  target_user : T1,
  calling_activity : @JniRuntime.JObject?,
  options : T3?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cross_profile_apps__start_main_activity_activity_bundle.borrow_args(
    4,
  )
  let held0 = component.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = target_user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match calling_activity {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_cross_profile_apps__start_main_activity_activity_bundle.invoke_void(
    self.0,
    args,
  )
  m_cross_profile_apps__start_main_activity_activity_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn CrossProfileApps::start_main_activity_activity_bundle_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_cross_profile_apps__target_user_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CrossProfileApps", b"getTargetUserProfiles", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroid/os/UserHandle;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CrossProfileApps#getTargetUserProfiles()>
pub fn CrossProfileApps::target_user_profiles(
  self : CrossProfileApps,
) -> @JavaUtil.List[@AndroidOs.UserHandle] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_cross_profile_apps__target_user_profiles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CrossProfileApps::target_user_profiles_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] CrossProfileApps::cast(
  obj : T,
) -> CrossProfileApps? {
  @JniRuntime.cast(obj.as_jobject())
}
