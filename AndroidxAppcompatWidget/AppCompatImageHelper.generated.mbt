///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatImageHelper>
/// java: androidx.appcompat.widget.AppCompatImageHelper
pub struct AppCompatImageHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatImageHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatImageHelper with fn from_jobject(
  obj,
) {
  AppCompatImageHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatImageHelper with fn static_class_name() {
  Some(b"androidx/appcompat/widget/AppCompatImageHelper")
}

///|
pub impl Eq for AppCompatImageHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatImageHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatImageHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatImageHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatImageHelper with Eq::{equal, not_equal}

///|
pub extend AppCompatImageHelper with Hash::{hash_combine, hash}

///|
pub extend AppCompatImageHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatImageHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatImageHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatImageHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatImageHelper {
  fn as_app_compat_image_helper(Self) -> AppCompatImageHelper
}

///|
pub impl IsAppCompatImageHelper for AppCompatImageHelper with fn as_app_compat_image_helper(
  self,
) {
  self
}

///|
pub extend AppCompatImageHelper with IsAppCompatImageHelper::{
  as_app_compat_image_helper,
}

///|
pub impl @JavaLang.IsObject for AppCompatImageHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatImageHelper with @JavaLang.IsObject::{as_object}

///|
let m_app_compat_image_helper__load_from_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatImageHelper", b"loadFromAttributes", b"(Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatImageHelper#loadFromAttributes(android.util.AttributeSet,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] AppCompatImageHelper::load_from_attributes(
  self : AppCompatImageHelper,
  attrs : T,
  def_style_attr : Int32,
) -> Unit {
  m_app_compat_image_helper__load_from_attributes.invoke_void_obj_i32(
    self.0,
    attrs.as_attribute_set().as_jobject(),
    def_style_attr,
  )
}

///|
let m_app_compat_image_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatImageHelper", b"<init>", b"(Landroid/widget/ImageView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatImageHelper#AppCompatImageHelper(android.widget.ImageView)>
pub fn[T : @AndroidWidget.IsImageView] AppCompatImageHelper::new(
  view : T,
) -> AppCompatImageHelper {
  let made = m_app_compat_image_helper__new.invoke_new_obj(
    view.as_image_view().as_jobject(),
  )
  match made {
    Some(obj) => AppCompatImageHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatImageHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_compat_image_helper__set_image_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/AppCompatImageHelper", b"setImageResource", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatImageHelper#setImageResource(int)>
pub fn AppCompatImageHelper::set_image_resource(
  self : AppCompatImageHelper,
  res_id : Int32,
) -> Unit {
  m_app_compat_image_helper__set_image_resource.invoke_void_i32(self.0, res_id)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatImageHelper::cast(
  obj : T,
) -> AppCompatImageHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
