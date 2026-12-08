///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources>
/// java: androidx.appcompat.widget.VectorEnabledTintResources
pub struct VectorEnabledTintResources(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VectorEnabledTintResources with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VectorEnabledTintResources with fn from_jobject(
  obj,
) {
  VectorEnabledTintResources(obj)
}

///|
pub impl @JniRuntime.JavaObject for VectorEnabledTintResources with fn static_class_name() {
  Some(b"androidx/appcompat/widget/VectorEnabledTintResources")
}

///|
pub impl Eq for VectorEnabledTintResources with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VectorEnabledTintResources with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VectorEnabledTintResources with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VectorEnabledTintResources with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VectorEnabledTintResources with Eq::{equal, not_equal}

///|
pub extend VectorEnabledTintResources with Hash::{hash_combine, hash}

///|
pub extend VectorEnabledTintResources with Show::{output, to_string}

///|
pub impl @debug.Debug for VectorEnabledTintResources with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VectorEnabledTintResources",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VectorEnabledTintResources with @debug.Debug::{to_repr}

///|
pub(open) trait IsVectorEnabledTintResources {
  fn as_vector_enabled_tint_resources(Self) -> VectorEnabledTintResources
}

///|
pub impl IsVectorEnabledTintResources for VectorEnabledTintResources with fn as_vector_enabled_tint_resources(
  self,
) {
  self
}

///|
pub extend VectorEnabledTintResources with IsVectorEnabledTintResources::{
  as_vector_enabled_tint_resources,
}

///|
pub impl @AndroidContentRes.IsResources for VectorEnabledTintResources with fn as_resources(
  self,
) {
  @AndroidContentRes.Resources::from_jobject(self.0)
}

///|
pub extend VectorEnabledTintResources with @AndroidContentRes.IsResources::{
  as_resources,
}

///|
pub impl @JavaLang.IsObject for VectorEnabledTintResources with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VectorEnabledTintResources with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#MAX_SDK_WHERE_REQUIRED>
pub const VectorEnabledTintResources_MAX_SDK_WHERE_REQUIRED : Int32 = 20

///|
let m_vector_enabled_tint_resources__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/VectorEnabledTintResources", b"getDrawable", b"(I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#getDrawable(int)>
pub fn VectorEnabledTintResources::get_drawable(
  self : VectorEnabledTintResources,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_vector_enabled_tint_resources__get_drawable.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_vector_enabled_tint_resources__is_compat_vector_from_resources_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/VectorEnabledTintResources", b"isCompatVectorFromResourcesEnabled",
  b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#isCompatVectorFromResourcesEnabled()>
pub fn VectorEnabledTintResources::is_compat_vector_from_resources_enabled() -> Bool {
  let value = m_vector_enabled_tint_resources__is_compat_vector_from_resources_enabled.invoke_static_bool_0()
  value
}

///|
let m_vector_enabled_tint_resources__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/VectorEnabledTintResources", b"<init>", b"(Landroid/content/Context;Landroid/content/res/Resources;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#VectorEnabledTintResources(android.content.Context,%20android.content.res.Resources)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidContentRes.IsResources] VectorEnabledTintResources::new(
  context : T0,
  res : T1,
) -> VectorEnabledTintResources {
  let args = m_vector_enabled_tint_resources__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = res.as_resources().as_jobject()
  args.set_obj(1, held1)
  let made = m_vector_enabled_tint_resources__new.invoke_new(args)
  m_vector_enabled_tint_resources__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VectorEnabledTintResources::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VectorEnabledTintResources::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vector_enabled_tint_resources__set_compat_vector_from_resources_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/VectorEnabledTintResources", b"setCompatVectorFromResourcesEnabled",
  b"(Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#setCompatVectorFromResourcesEnabled(boolean)>
pub fn VectorEnabledTintResources::set_compat_vector_from_resources_enabled(
  enabled : Bool,
) -> Unit {
  let args = m_vector_enabled_tint_resources__set_compat_vector_from_resources_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  m_vector_enabled_tint_resources__set_compat_vector_from_resources_enabled.invoke_static_void(
    args,
  )
  m_vector_enabled_tint_resources__set_compat_vector_from_resources_enabled.release_args()
}

///|
let m_vector_enabled_tint_resources__should_be_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/VectorEnabledTintResources", b"shouldBeUsed", b"()Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/VectorEnabledTintResources#shouldBeUsed()>
pub fn VectorEnabledTintResources::should_be_used() -> Bool {
  let value = m_vector_enabled_tint_resources__should_be_used.invoke_static_bool_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] VectorEnabledTintResources::cast(
  obj : T,
) -> VectorEnabledTintResources? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns a themed color integer associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColor(int,%20android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] VectorEnabledTintResources::get_color_theme(
  self : VectorEnabledTintResources,
  id : Int32,
  theme : T?,
) -> Int32 {
  self.as_resources().get_color_theme(id, theme)
}

///|
/// Returns a themed color state list associated with a particular resource ID.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getColorStateList(int,%20android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] VectorEnabledTintResources::get_color_state_list_theme(
  self : VectorEnabledTintResources,
  id : Int32,
  theme : T?,
) -> @AndroidContentRes.ColorStateList {
  self.as_resources().get_color_state_list_theme(id, theme)
}

///|
/// Retrieve a floating-point value for a particular resource ID.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getFloat(int)>
pub fn VectorEnabledTintResources::get_float(
  self : VectorEnabledTintResources,
  id : Int32,
) -> Float raise @JniRuntime.JniError {
  self.as_resources().get_float(id)
}

///|
/// Generate a new Theme object for this set of Resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#newTheme()>
pub fn VectorEnabledTintResources::new_theme(
  self : VectorEnabledTintResources,
) -> @AndroidContentRes.Resources_Theme? {
  self.as_resources().new_theme()
}

///|
/// Retrieve underlying AssetManager storage for these resources.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#getAssets()>
pub fn VectorEnabledTintResources::assets(
  self : VectorEnabledTintResources,
) -> @AndroidContentRes.AssetManager? {
  self.as_resources().assets()
}

///|
/// Call this to remove all cached loaded layout resources from the Resources object.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#flushLayoutCache()>
pub fn VectorEnabledTintResources::flush_layout_cache(
  self : VectorEnabledTintResources,
) -> Unit {
  self.as_resources().flush_layout_cache()
}

///|
/// Called by zygote when it is done preloading resources, to change back to normal Resources operation.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#finishPreloading()>
pub fn VectorEnabledTintResources::finish_preloading(
  self : VectorEnabledTintResources,
) -> Unit {
  self.as_resources().finish_preloading()
}

///|
/// Adds a loader to the list of loaders.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#addLoaders(android.content.res.loader.ResourcesLoader[])>
pub fn VectorEnabledTintResources::add_loaders(
  self : VectorEnabledTintResources,
  loaders : @JniRuntime.JObjectArray[@AndroidContentResLoader.ResourcesLoader],
) -> Unit raise @JniRuntime.JniError {
  self.as_resources().add_loaders(loaders)
}

///|
/// Removes loaders from the list of loaders.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/res/Resources#removeLoaders(android.content.res.loader.ResourcesLoader[])>
pub fn VectorEnabledTintResources::remove_loaders(
  self : VectorEnabledTintResources,
  loaders : @JniRuntime.JObjectArray[@AndroidContentResLoader.ResourcesLoader],
) -> Unit raise @JniRuntime.JniError {
  self.as_resources().remove_loaders(loaders)
}
