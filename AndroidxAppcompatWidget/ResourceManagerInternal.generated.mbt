///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal>
/// java: androidx.appcompat.widget.ResourceManagerInternal
pub struct ResourceManagerInternal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal with fn from_jobject(
  obj,
) {
  ResourceManagerInternal(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceManagerInternal with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ResourceManagerInternal")
}

///|
pub impl Eq for ResourceManagerInternal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceManagerInternal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceManagerInternal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceManagerInternal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceManagerInternal with Eq::{equal, not_equal}

///|
pub extend ResourceManagerInternal with Hash::{hash_combine, hash}

///|
pub extend ResourceManagerInternal with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceManagerInternal with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceManagerInternal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceManagerInternal with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceManagerInternal {
  fn as_resource_manager_internal(Self) -> ResourceManagerInternal
}

///|
pub impl IsResourceManagerInternal for ResourceManagerInternal with fn as_resource_manager_internal(
  self,
) {
  self
}

///|
pub extend ResourceManagerInternal with IsResourceManagerInternal::{
  as_resource_manager_internal,
}

///|
pub impl @JavaLang.IsObject for ResourceManagerInternal with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceManagerInternal with @JavaLang.IsObject::{as_object}

///|
let m_resource_manager_internal__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"get", b"()Landroidx/appcompat/widget/ResourceManagerInternal;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#get()>
pub fn ResourceManagerInternal::get() -> ResourceManagerInternal? {
  let value = m_resource_manager_internal__get.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ResourceManagerInternal::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal__get_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"getDrawable", b"(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#getDrawable(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ResourceManagerInternal::get_drawable(
  self : ResourceManagerInternal,
  context : T,
  res_id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  let args = m_resource_manager_internal__get_drawable.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_resource_manager_internal__get_drawable.invoke_obj(self.0, args)
  m_resource_manager_internal__get_drawable.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal__get_porter_duff_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"getPorterDuffColorFilter",
  b"(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#getPorterDuffColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] ResourceManagerInternal::get_porter_duff_color_filter(
  color : Int32,
  mode : T,
) -> @AndroidGraphics.PorterDuffColorFilter? {
  let args = m_resource_manager_internal__get_porter_duff_color_filter.borrow_args(
    2,
  )
  args.set_i32(0, color)
  let held1 = mode.as_porter_duff_mode().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_manager_internal__get_porter_duff_color_filter.invoke_static_obj(
    args,
  )
  m_resource_manager_internal__get_porter_duff_color_filter.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuffColorFilter::from_jobject(obj))
  }
}

///|
let m_resource_manager_internal__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#ResourceManagerInternal()>
pub fn ResourceManagerInternal::new() -> ResourceManagerInternal {
  let made = m_resource_manager_internal__new.invoke_new_0()
  match made {
    Some(obj) => ResourceManagerInternal::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceManagerInternal::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_manager_internal__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"onConfigurationChanged",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#onConfigurationChanged(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ResourceManagerInternal::on_configuration_changed(
  self : ResourceManagerInternal,
  context : T,
) -> Unit {
  m_resource_manager_internal__on_configuration_changed.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_resource_manager_internal__set_hooks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ResourceManagerInternal", b"setHooks", b"(Landroidx/appcompat/widget/ResourceManagerInternal$ResourceManagerHooks;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ResourceManagerInternal#setHooks(androidx.appcompat.widget.ResourceManagerInternal.ResourceManagerHooks)>
pub fn[T : IsResourceManagerInternal_ResourceManagerHooks] ResourceManagerInternal::set_hooks(
  self : ResourceManagerInternal,
  hooks : T,
) -> Unit {
  m_resource_manager_internal__set_hooks.invoke_void_obj(
    self.0,
    hooks.as_resource_manager_internal_resource_manager_hooks().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceManagerInternal::cast(
  obj : T,
) -> ResourceManagerInternal? {
  @JniRuntime.cast(obj.as_jobject())
}
