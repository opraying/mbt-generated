///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager>
/// java: androidx.appcompat.widget.AppCompatDrawableManager
pub struct AppCompatDrawableManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatDrawableManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDrawableManager with fn from_jobject(
  obj,
) {
  AppCompatDrawableManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDrawableManager with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatDrawableManager")
}

///|
pub impl Eq for AppCompatDrawableManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatDrawableManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatDrawableManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatDrawableManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatDrawableManager with Eq::{equal, not_equal}

///|
pub extend AppCompatDrawableManager with Hash::{hash_combine, hash}

///|
pub extend AppCompatDrawableManager with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatDrawableManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatDrawableManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatDrawableManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatDrawableManager {
  fn as_app_compat_drawable_manager(Self) -> AppCompatDrawableManager
}

///|
pub impl IsAppCompatDrawableManager for AppCompatDrawableManager with fn as_app_compat_drawable_manager(
  self,
) {
  self
}

///|
pub extend AppCompatDrawableManager with IsAppCompatDrawableManager::{
  as_app_compat_drawable_manager,
}

///|
pub impl @JavaLang.IsObject for AppCompatDrawableManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatDrawableManager with @JavaLang.IsObject::{as_object}

///|
let m_app_compat_drawable_manager__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"get", b"()Landroidx/appcompat/widget/AppCompatDrawableManager;",
  true,
)

///|
/// Returns the singleton instance of this class.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#get()>
pub fn AppCompatDrawableManager::get() -> AppCompatDrawableManager? {
  let value = m_app_compat_drawable_manager__get.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(AppCompatDrawableManager::from_jobject(obj))
  }
}

///|
let m_app_compat_drawable_manager__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"getDrawable", b"(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#getDrawable(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AppCompatDrawableManager::get_drawable(
  self : AppCompatDrawableManager,
  context : T,
  res_id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_app_compat_drawable_manager__get_drawable.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_app_compat_drawable_manager__get_drawable.invoke_obj(
    self.0,
    args,
  )
  m_app_compat_drawable_manager__get_drawable.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_app_compat_drawable_manager__get_porter_duff_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"getPorterDuffColorFilter",
  b"(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#getPorterDuffColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AppCompatDrawableManager::get_porter_duff_color_filter(
  color : Int32,
  mode : T,
) -> @AndroidGraphics.PorterDuffColorFilter? {
  let args = m_app_compat_drawable_manager__get_porter_duff_color_filter.borrow_args(
    2,
  )
  args.set_i32(0, color)
  let held1 = mode.as_porter_duff_mode().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_drawable_manager__get_porter_duff_color_filter.invoke_static_obj(
    args,
  )
  m_app_compat_drawable_manager__get_porter_duff_color_filter.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuffColorFilter::from_jobject(obj))
  }
}

///|
let m_app_compat_drawable_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#AppCompatDrawableManager()>
pub fn AppCompatDrawableManager::new() -> AppCompatDrawableManager {
  let made = m_app_compat_drawable_manager__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatDrawableManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatDrawableManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_drawable_manager__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"onConfigurationChanged",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#onConfigurationChanged(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AppCompatDrawableManager::on_configuration_changed(
  self : AppCompatDrawableManager,
  context : T,
) -> Unit {
  m_app_compat_drawable_manager__on_configuration_changed.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_app_compat_drawable_manager__preload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatDrawableManager", b"preload", b"()V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatDrawableManager#preload()>
pub fn AppCompatDrawableManager::preload() -> Unit {
  m_app_compat_drawable_manager__preload.invoke_static_void_0()
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatDrawableManager::cast(
  obj : T,
) -> AppCompatDrawableManager? {
  @JniRuntime.cast(obj.as_jobject())
}
