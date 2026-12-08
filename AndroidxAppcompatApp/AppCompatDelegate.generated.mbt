///|
/// This class represents a delegate which you can use to extend AppCompat's support to any `android.app.Activity`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate>
/// java: androidx.appcompat.app.AppCompatDelegate
pub struct AppCompatDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate with fn from_jobject(obj) {
  AppCompatDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegate with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatDelegate")
}

///|
pub impl Eq for AppCompatDelegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatDelegate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatDelegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatDelegate with Eq::{equal, not_equal}

///|
pub extend AppCompatDelegate with Hash::{hash_combine, hash}

///|
pub extend AppCompatDelegate with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatDelegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatDelegate {
  fn as_app_compat_delegate(Self) -> AppCompatDelegate
}

///|
pub impl IsAppCompatDelegate for AppCompatDelegate with fn as_app_compat_delegate(
  self,
) {
  self
}

///|
pub extend AppCompatDelegate with IsAppCompatDelegate::{as_app_compat_delegate}

///|
pub impl @JavaLang.IsObject for AppCompatDelegate with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatDelegate with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#FEATURE_ACTION_MODE_OVERLAY>
pub const AppCompatDelegate_FEATURE_ACTION_MODE_OVERLAY : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#FEATURE_SUPPORT_ACTION_BAR>
pub const AppCompatDelegate_FEATURE_SUPPORT_ACTION_BAR : Int32 = 108

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#FEATURE_SUPPORT_ACTION_BAR_OVERLAY>
pub const AppCompatDelegate_FEATURE_SUPPORT_ACTION_BAR_OVERLAY : Int32 = 109

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_AUTO>
pub const AppCompatDelegate_MODE_NIGHT_AUTO : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_AUTO_BATTERY>
pub const AppCompatDelegate_MODE_NIGHT_AUTO_BATTERY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_AUTO_TIME>
pub const AppCompatDelegate_MODE_NIGHT_AUTO_TIME : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_FOLLOW_SYSTEM>
pub const AppCompatDelegate_MODE_NIGHT_FOLLOW_SYSTEM : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_NO>
pub const AppCompatDelegate_MODE_NIGHT_NO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_UNSPECIFIED>
pub const AppCompatDelegate_MODE_NIGHT_UNSPECIFIED : Int32 = -100

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#MODE_NIGHT_YES>
pub const AppCompatDelegate_MODE_NIGHT_YES : Int32 = 2

///|
let m_app_compat_delegate__add_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"addContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Should be called instead of `Activity#addContentView(android.view.View, android.view.ViewGroup.LayoutParams)`}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatDelegate::add_content_view(
  self : AppCompatDelegate,
  v : T0,
  lp : T1,
) -> Unit {
  m_app_compat_delegate__add_content_view.invoke_void_obj_obj(
    self.0,
    v.as_view().as_jobject(),
    lp.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_delegate__application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getApplicationLocales", b"()Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Returns application locales for the calling app as a `LocaleListCompat`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getApplicationLocales()>
pub fn AppCompatDelegate::application_locales() -> @AndroidxCoreOs.LocaleListCompat {
  let value = m_app_compat_delegate__application_locales.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreOs.LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreOs.LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__apply_day_night : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"applyDayNight", b"()Z", false,
)

///|
/// Applies the currently selected night mode to this delegate's host component.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#applyDayNight()>
pub fn AppCompatDelegate::apply_day_night(self : AppCompatDelegate) -> Bool {
  let value = m_app_compat_delegate__apply_day_night.invoke_bool_0(self.0)
  value
}

///|
let m_app_compat_delegate__attach_base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"attachBaseContext", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppCompatDelegate::attach_base_context(
  self : AppCompatDelegate,
  context : T,
) -> Unit {
  m_app_compat_delegate__attach_base_context.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_app_compat_delegate__attach_base_context2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"attachBaseContext2", b"(Landroid/content/Context;)Landroid/content/Context;",
  false,
)

///|
/// Should be called from `Activity#attachBaseContext(Context)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#attachBaseContext2(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppCompatDelegate::attach_base_context2(
  self : AppCompatDelegate,
  context : T,
) -> @AndroidContent.Context {
  let value = m_app_compat_delegate__attach_base_context2.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__context_for_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getContextForDelegate", b"()Landroid/content/Context;",
  false,
)

///|
/// Returns the context for the current delegate.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getContextForDelegate()>
pub fn AppCompatDelegate::context_for_delegate(
  self : AppCompatDelegate,
) -> @AndroidContent.Context? {
  let value = m_app_compat_delegate__context_for_delegate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"create", b"(Landroid/app/Activity;Landroidx/appcompat/app/AppCompatCallback;)Landroidx/appcompat/app/AppCompatDelegate;",
  true,
)

///|
/// Create an `androidx.appcompat.app.AppCompatDelegate` to use with `activity`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#create(android.app.Activity,%20androidx.appcompat.app.AppCompatCallback)>
pub fn[T0 : @AndroidApp.IsActivity, T1 : IsAppCompatCallback] AppCompatDelegate::create(
  activity : T0,
  callback : T1?,
) -> AppCompatDelegate {
  let args = m_app_compat_delegate__create.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_compat_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_app_compat_delegate__create.invoke_static_obj(args)
  m_app_compat_delegate__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__create_context_activity_app_compat_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"create", b"(Landroid/content/Context;Landroid/app/Activity;Landroidx/appcompat/app/AppCompatCallback;)Landroidx/appcompat/app/AppCompatDelegate;",
  true,
)

///|
/// Create an `androidx.appcompat.app.AppCompatDelegate` to use with a `context` and hosted by an `Activity`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#create(android.content.Context,%20android.app.Activity,%20androidx.appcompat.app.AppCompatCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidApp.IsActivity,
  T2 : IsAppCompatCallback,
] AppCompatDelegate::create_context_activity_app_compat_callback(
  context : T0,
  activity : T1,
  callback : T2?,
) -> AppCompatDelegate {
  let args = m_app_compat_delegate__create_context_activity_app_compat_callback.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = activity.as_activity().as_jobject()
  args.set_obj(1, held1)
  let held2 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_compat_callback().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_app_compat_delegate__create_context_activity_app_compat_callback.invoke_static_obj(
    args,
  )
  m_app_compat_delegate__create_context_activity_app_compat_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__create_context_window_app_compat_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"create", b"(Landroid/content/Context;Landroid/view/Window;Landroidx/appcompat/app/AppCompatCallback;)Landroidx/appcompat/app/AppCompatDelegate;",
  true,
)

///|
/// Create an `androidx.appcompat.app.AppCompatDelegate` to use with a `context` and a `window`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#create(android.content.Context,%20android.view.Window,%20androidx.appcompat.app.AppCompatCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsWindow,
  T2 : IsAppCompatCallback,
] AppCompatDelegate::create_context_window_app_compat_callback(
  context : T0,
  window : T1,
  callback : T2?,
) -> AppCompatDelegate {
  let args = m_app_compat_delegate__create_context_window_app_compat_callback.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = window.as_window().as_jobject()
  args.set_obj(1, held1)
  let held2 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_compat_callback().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_app_compat_delegate__create_context_window_app_compat_callback.invoke_static_obj(
    args,
  )
  m_app_compat_delegate__create_context_window_app_compat_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__create_dialog_app_compat_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"create", b"(Landroid/app/Dialog;Landroidx/appcompat/app/AppCompatCallback;)Landroidx/appcompat/app/AppCompatDelegate;",
  true,
)

///|
/// Create an `androidx.appcompat.app.AppCompatDelegate` to use with `dialog`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#create(android.app.Dialog,%20androidx.appcompat.app.AppCompatCallback)>
pub fn[T0 : @AndroidApp.IsDialog, T1 : IsAppCompatCallback] AppCompatDelegate::create_dialog_app_compat_callback(
  dialog : T0,
  callback : T1?,
) -> AppCompatDelegate {
  let args = m_app_compat_delegate__create_dialog_app_compat_callback.borrow_args(
    2,
  )
  let held0 = dialog.as_dialog().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_compat_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_app_compat_delegate__create_dialog_app_compat_callback.invoke_static_obj(
    args,
  )
  m_app_compat_delegate__create_dialog_app_compat_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AppCompatDelegate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AppCompatDelegate::from_jobject(obj)
  }
}

///|
let m_app_compat_delegate__create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"createView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;",
  false,
)

///|
/// This should be called from a `android.view.LayoutInflater.Factory2 LayoutInflater.Factory2` in order to return tint-aware widgets.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#createView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet)>
pub fn[
  T0 : @AndroidView.IsView,
  T2 : @AndroidContent.IsContext,
  T3 : @AndroidUtil.IsAttributeSet,
] AppCompatDelegate::create_view(
  self : AppCompatDelegate,
  parent : T0?,
  name : String,
  context : T2,
  attrs : T3,
) -> @AndroidView.View? {
  let args = m_app_compat_delegate__create_view.borrow_args(4)
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  let value = m_app_compat_delegate__create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_app_compat_delegate__create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__default_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getDefaultNightMode", b"()I", true,
)

///|
/// Returns the default night mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getDefaultNightMode()>
pub fn AppCompatDelegate::default_night_mode() -> Int32 {
  let value = m_app_compat_delegate__default_night_mode.invoke_static_i32_0()
  value
}

///|
let m_app_compat_delegate__drawer_toggle_delegate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getDrawerToggleDelegate", b"()Landroidx/appcompat/app/ActionBarDrawerToggle$Delegate;",
  false,
)

///|
/// Returns an `ActionBarDrawerToggle.Delegate` which can be returned from your Activity if it implements `ActionBarDrawerToggle.DelegateProvider`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getDrawerToggleDelegate()>
pub fn AppCompatDelegate::drawer_toggle_delegate(
  self : AppCompatDelegate,
) -> ActionBarDrawerToggle_Delegate? {
  let value = m_app_compat_delegate__drawer_toggle_delegate.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBarDrawerToggle_Delegate::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__find_view_by_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"findViewById", b"(I)Landroid/view/View;",
  false,
)

///|
/// Finds a view that was identified by the id attribute from the XML that was processed in `#onCreate`.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#findViewById(int)>
pub fn AppCompatDelegate::find_view_by_id(
  self : AppCompatDelegate,
  id : Int32,
) -> @AndroidView.View? {
  let value = m_app_compat_delegate__find_view_by_id.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__has_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"hasWindowFeature", b"(I)Z", false,
)

///|
/// Query for the availability of a certain feature.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#hasWindowFeature(int)>
pub fn AppCompatDelegate::has_window_feature(
  self : AppCompatDelegate,
  feature_id : Int32,
) -> Bool {
  let value = m_app_compat_delegate__has_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
let m_app_compat_delegate__install_view_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"installViewFactory", b"()V", false,
)

///|
/// Installs AppCompat's `android.view.LayoutInflater` Factory so that it can replace the framework widgets with compatible tinted versions.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#installViewFactory()>
pub fn AppCompatDelegate::install_view_factory(
  self : AppCompatDelegate,
) -> Unit {
  m_app_compat_delegate__install_view_factory.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__invalidate_options_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"invalidateOptionsMenu", b"()V",
  false,
)

///|
/// Should be called from `Activity#invalidateOptionsMenu()`} or `FragmentActivity#supportInvalidateOptionsMenu()`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#invalidateOptionsMenu()>
pub fn AppCompatDelegate::invalidate_options_menu(
  self : AppCompatDelegate,
) -> Unit {
  m_app_compat_delegate__invalidate_options_menu.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__is_compat_vector_from_resources_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"isCompatVectorFromResourcesEnabled",
  b"()Z", true,
)

///|
/// Returns whether vector drawables on older platforms (< API 21) can be accessed from within resources.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#isCompatVectorFromResourcesEnabled()>
pub fn AppCompatDelegate::is_compat_vector_from_resources_enabled() -> Bool {
  let value = m_app_compat_delegate__is_compat_vector_from_resources_enabled.invoke_static_bool_0()
  value
}

///|
let m_app_compat_delegate__is_handle_native_action_modes_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"isHandleNativeActionModesEnabled",
  b"()Z", false,
)

///|
/// Returns whether AppCompat handles any native action modes itself.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#isHandleNativeActionModesEnabled()>
pub fn AppCompatDelegate::is_handle_native_action_modes_enabled(
  self : AppCompatDelegate,
) -> Bool {
  let value = m_app_compat_delegate__is_handle_native_action_modes_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_app_compat_delegate__local_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getLocalNightMode", b"()I", false,
)

///|
/// Returns the night mode previously set via `#getLocalNightMode()`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getLocalNightMode()>
pub fn AppCompatDelegate::local_night_mode(self : AppCompatDelegate) -> Int32 {
  let value = m_app_compat_delegate__local_night_mode.invoke_i32_0(self.0)
  value
}

///|
let m_app_compat_delegate__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getMenuInflater", b"()Landroid/view/MenuInflater;",
  false,
)

///|
/// Return the value of this call from your `Activity#getMenuInflater()`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getMenuInflater()>
pub fn AppCompatDelegate::menu_inflater(
  self : AppCompatDelegate,
) -> @AndroidView.MenuInflater? {
  let value = m_app_compat_delegate__menu_inflater.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuInflater::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Should be called from `Activity#onConfigurationChanged`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AppCompatDelegate::on_configuration_changed(
  self : AppCompatDelegate,
  new_config : T,
) -> Unit {
  m_app_compat_delegate__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_app_compat_delegate__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Should be called from `Activity#onCreate Activity.onCreate()`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatDelegate::on_create(
  self : AppCompatDelegate,
  saved_instance_state : T,
) -> Unit {
  m_app_compat_delegate__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_app_compat_delegate__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onDestroy", b"()V", false,
)

///|
/// Should be called from `Activity#onDestroy()`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onDestroy()>
pub fn AppCompatDelegate::on_destroy(self : AppCompatDelegate) -> Unit {
  m_app_compat_delegate__on_destroy.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__on_post_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onPostCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Should be called from `Activity#onPostCreate(android.os.Bundle)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onPostCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatDelegate::on_post_create(
  self : AppCompatDelegate,
  saved_instance_state : T,
) -> Unit {
  m_app_compat_delegate__on_post_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_app_compat_delegate__on_post_resume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onPostResume", b"()V", false,
)

///|
/// Should be called from `Activity#onPostResume()`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onPostResume()>
pub fn AppCompatDelegate::on_post_resume(self : AppCompatDelegate) -> Unit {
  m_app_compat_delegate__on_post_resume.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Allows AppCompat to save instance state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AppCompatDelegate::on_save_instance_state(
  self : AppCompatDelegate,
  out_state : T,
) -> Unit {
  m_app_compat_delegate__on_save_instance_state.invoke_void_obj(
    self.0,
    out_state.as_bundle().as_jobject(),
  )
}

///|
let m_app_compat_delegate__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onStart", b"()V", false,
)

///|
/// Should be called from `Activity#onStart()` Activity.onStart()}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onStart()>
pub fn AppCompatDelegate::on_start(self : AppCompatDelegate) -> Unit {
  m_app_compat_delegate__on_start.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"onStop", b"()V", false,
)

///|
/// Should be called from `Activity#onStop Activity.onStop()`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#onStop()>
pub fn AppCompatDelegate::on_stop(self : AppCompatDelegate) -> Unit {
  m_app_compat_delegate__on_stop.invoke_void_0(self.0)
}

///|
let m_app_compat_delegate__request_window_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"requestWindowFeature", b"(I)Z",
  false,
)

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#requestWindowFeature(int)>
pub fn AppCompatDelegate::request_window_feature(
  self : AppCompatDelegate,
  feature_id : Int32,
) -> Bool {
  let value = m_app_compat_delegate__request_window_feature.invoke_bool_i32(
    self.0,
    feature_id,
  )
  value
}

///|
let m_app_compat_delegate__set_application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setApplicationLocales", b"(Landroidx/core/os/LocaleListCompat;)V",
  true,
)

///|
/// Sets the current locales for the calling app.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setApplicationLocales(androidx.core.os.LocaleListCompat)>
pub fn[T : @AndroidxCoreOs.IsLocaleListCompat] AppCompatDelegate::set_application_locales(
  locales : T,
) -> Unit {
  m_app_compat_delegate__set_application_locales.invoke_static_void_obj(
    locales.as_locale_list_compat().as_jobject(),
  )
}

///|
let m_app_compat_delegate__set_compat_vector_from_resources_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setCompatVectorFromResourcesEnabled",
  b"(Z)V", true,
)

///|
/// Sets whether vector drawables on older platforms (< API 21) can be used within `android.graphics.drawable.DrawableContainer` resources.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setCompatVectorFromResourcesEnabled(boolean)>
pub fn AppCompatDelegate::set_compat_vector_from_resources_enabled(
  enabled : Bool,
) -> Unit {
  let args = m_app_compat_delegate__set_compat_vector_from_resources_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  m_app_compat_delegate__set_compat_vector_from_resources_enabled.invoke_static_void(
    args,
  )
  m_app_compat_delegate__set_compat_vector_from_resources_enabled.release_args()
}

///|
let m_app_compat_delegate__set_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setContentView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Should be called instead of `Activity#setContentView(android.view.View)`}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] AppCompatDelegate::set_content_view(
  self : AppCompatDelegate,
  v : T,
) -> Unit {
  m_app_compat_delegate__set_content_view.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_app_compat_delegate__set_content_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setContentView", b"(I)V", false,
)

///|
/// Should be called instead of `Activity#setContentView(int)`}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setContentView(int)>
pub fn AppCompatDelegate::set_content_view_int(
  self : AppCompatDelegate,
  res_id : Int32,
) -> Unit {
  m_app_compat_delegate__set_content_view_int.invoke_void_i32(self.0, res_id)
}

///|
let m_app_compat_delegate__set_content_view_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setContentView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Should be called instead of `Activity#setContentView(android.view.View, android.view.ViewGroup.LayoutParams)`}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AppCompatDelegate::set_content_view_layout_params(
  self : AppCompatDelegate,
  v : T0,
  lp : T1,
) -> Unit {
  m_app_compat_delegate__set_content_view_layout_params.invoke_void_obj_obj(
    self.0,
    v.as_view().as_jobject(),
    lp.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_app_compat_delegate__set_default_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setDefaultNightMode", b"(I)V", true,
)

///|
/// Sets the default night mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setDefaultNightMode(int)>
pub fn AppCompatDelegate::set_default_night_mode(mode : Int32) -> Unit {
  m_app_compat_delegate__set_default_night_mode.invoke_static_void_i32(mode)
}

///|
let m_app_compat_delegate__set_handle_native_action_modes_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setHandleNativeActionModesEnabled",
  b"(Z)V", false,
)

///|
/// Whether AppCompat handles any native action modes itself.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setHandleNativeActionModesEnabled(boolean)>
pub fn AppCompatDelegate::set_handle_native_action_modes_enabled(
  self : AppCompatDelegate,
  enabled : Bool,
) -> Unit {
  m_app_compat_delegate__set_handle_native_action_modes_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_app_compat_delegate__set_local_night_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setLocalNightMode", b"(I)V", false,
)

///|
/// Override the night mode used for this delegate's host component.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setLocalNightMode(int)>
pub fn AppCompatDelegate::set_local_night_mode(
  self : AppCompatDelegate,
  mode : Int32,
) -> Unit {
  m_app_compat_delegate__set_local_night_mode.invoke_void_i32(self.0, mode)
}

///|
let m_app_compat_delegate__set_on_back_invoked_dispatcher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setOnBackInvokedDispatcher", b"(Landroid/window/OnBackInvokedDispatcher;)V",
  false,
)

///|
/// Sets the `OnBackInvokedDispatcher` for handling system back for Android SDK 33 and above.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setOnBackInvokedDispatcher(android.window.OnBackInvokedDispatcher)>
pub fn[T : @AndroidWindow.IsOnBackInvokedDispatcher] AppCompatDelegate::set_on_back_invoked_dispatcher(
  self : AppCompatDelegate,
  dispatcher : T?,
) -> Unit {
  let held0 = match dispatcher {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_on_back_invoked_dispatcher().as_jobject()
  }
  m_app_compat_delegate__set_on_back_invoked_dispatcher.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_app_compat_delegate__set_support_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setSupportActionBar", b"(Landroidx/appcompat/widget/Toolbar;)V",
  false,
)

///|
/// Set a `Toolbar` to act as the `ActionBar` for this delegate.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setSupportActionBar(androidx.appcompat.widget.Toolbar)>
pub fn[T : @AndroidxAppcompatWidget.IsToolbar] AppCompatDelegate::set_support_action_bar(
  self : AppCompatDelegate,
  toolbar : T?,
) -> Unit {
  let held0 = match toolbar {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_toolbar().as_jobject()
  }
  m_app_compat_delegate__set_support_action_bar.invoke_void_obj(self.0, held0)
}

///|
let m_app_compat_delegate__set_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setTheme", b"(I)V", false,
)

///|
/// This should be called from `Activity#setTheme(int)` to notify AppCompat of what the current theme resource id is.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setTheme(int)>
pub fn AppCompatDelegate::set_theme(
  self : AppCompatDelegate,
  theme_res_id : Int32,
) -> Unit {
  m_app_compat_delegate__set_theme.invoke_void_i32(self.0, theme_res_id)
}

///|
let m_app_compat_delegate__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Should be called from `Activity#onTitleChanged(CharSequence, int)`}
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AppCompatDelegate::set_title(
  self : AppCompatDelegate,
  title : T,
) -> Unit {
  m_app_compat_delegate__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_app_compat_delegate__start_support_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"startSupportActionMode", b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Start an action mode.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#startSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AppCompatDelegate::start_support_action_mode(
  self : AppCompatDelegate,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_app_compat_delegate__start_support_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
let m_app_compat_delegate__support_action_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegate", b"getSupportActionBar", b"()Landroidx/appcompat/app/ActionBar;",
  false,
)

///|
/// Support library version of `Activity#getActionBar`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegate#getSupportActionBar()>
pub fn AppCompatDelegate::support_action_bar(
  self : AppCompatDelegate,
) -> ActionBar? {
  let value = m_app_compat_delegate__support_action_bar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatDelegate::cast(
  obj : T,
) -> AppCompatDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
