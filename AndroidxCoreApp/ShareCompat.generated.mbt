///|
/// Extra helper functionality for sharing data between activities.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat>
/// java: androidx.core.app.ShareCompat
pub struct ShareCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat with fn from_jobject(obj) {
  ShareCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareCompat with fn static_class_name() {
  Some(b"androidx/core/app/ShareCompat")
}

///|
pub impl Eq for ShareCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareCompat with Eq::{equal, not_equal}

///|
pub extend ShareCompat with Hash::{hash_combine, hash}

///|
pub extend ShareCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareCompat with fn to_repr(self) {
  @debug.Repr::opaque_("ShareCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShareCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareCompat {
  fn as_share_compat(Self) -> ShareCompat
}

///|
pub impl IsShareCompat for ShareCompat with fn as_share_compat(self) {
  self
}

///|
pub extend ShareCompat with IsShareCompat::{as_share_compat}

///|
pub impl @JavaLang.IsObject for ShareCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShareCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#EXTRA_CALLING_ACTIVITY>
pub const ShareCompat_EXTRA_CALLING_ACTIVITY : String = "androidx.core.app.EXTRA_CALLING_ACTIVITY"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#EXTRA_CALLING_ACTIVITY_INTEROP>
pub const ShareCompat_EXTRA_CALLING_ACTIVITY_INTEROP : String = "android.support.v4.app.EXTRA_CALLING_ACTIVITY"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#EXTRA_CALLING_PACKAGE>
pub const ShareCompat_EXTRA_CALLING_PACKAGE : String = "androidx.core.app.EXTRA_CALLING_PACKAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#EXTRA_CALLING_PACKAGE_INTEROP>
pub const ShareCompat_EXTRA_CALLING_PACKAGE_INTEROP : String = "android.support.v4.app.EXTRA_CALLING_PACKAGE"

///|
let m_share_compat__configure_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat", b"configureMenuItem", b"(Landroid/view/MenuItem;Landroidx/core/app/ShareCompat$IntentBuilder;)V",
  true,
)

///|
/// Configure a `MenuItem` to act as a sharing action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#configureMenuItem(android.view.MenuItem,%20androidx.core.app.ShareCompat.IntentBuilder)>
pub fn[T0 : @AndroidView.IsMenuItem, T1 : IsShareCompat_IntentBuilder] ShareCompat::configure_menu_item(
  item : T0,
  share_intent : T1,
) -> Unit {
  let args = m_share_compat__configure_menu_item.borrow_args(2)
  let held0 = item.as_menu_item().as_jobject()
  args.set_obj(0, held0)
  let held1 = share_intent.as_share_compat_intent_builder().as_jobject()
  args.set_obj(1, held1)
  m_share_compat__configure_menu_item.invoke_static_void(args)
  m_share_compat__configure_menu_item.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_share_compat__configure_menu_item_menu_int_intent_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat", b"configureMenuItem", b"(Landroid/view/Menu;ILandroidx/core/app/ShareCompat$IntentBuilder;)V",
  true,
)

///|
/// Configure a menu item to act as a sharing action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#configureMenuItem(android.view.Menu,%20int,%20androidx.core.app.ShareCompat.IntentBuilder)>
pub fn[T0 : @AndroidView.IsMenu, T2 : IsShareCompat_IntentBuilder] ShareCompat::configure_menu_item_menu_int_intent_builder(
  menu : T0,
  menu_item_id : Int32,
  share_intent : T2,
) -> Unit {
  let args = m_share_compat__configure_menu_item_menu_int_intent_builder.borrow_args(
    3,
  )
  let held0 = menu.as_menu().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, menu_item_id)
  let held2 = share_intent.as_share_compat_intent_builder().as_jobject()
  args.set_obj(2, held2)
  m_share_compat__configure_menu_item_menu_int_intent_builder.invoke_static_void(
    args,
  )
  m_share_compat__configure_menu_item_menu_int_intent_builder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_share_compat__get_calling_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat", b"getCallingActivity", b"(Landroid/app/Activity;)Landroid/content/ComponentName;",
  true,
)

///|
/// Retrieve the ComponentName of the activity that launched calledActivity from a share intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#getCallingActivity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ShareCompat::get_calling_activity(
  called_activity : T,
) -> @AndroidContent.ComponentName? {
  let value = m_share_compat__get_calling_activity.invoke_static_obj_obj(
    called_activity.as_activity().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_share_compat__get_calling_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ShareCompat", b"getCallingPackage", b"(Landroid/app/Activity;)Ljava/lang/String;",
  true,
)

///|
/// Retrieve the name of the package that launched calledActivity from a share intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ShareCompat#getCallingPackage(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] ShareCompat::get_calling_package(
  called_activity : T,
) -> String? {
  let value = m_share_compat__get_calling_package.invoke_static_string_obj(
    called_activity.as_activity().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ShareCompat::cast(obj : T) -> ShareCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
