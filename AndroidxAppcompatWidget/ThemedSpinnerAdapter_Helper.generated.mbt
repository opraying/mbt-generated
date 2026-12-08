///|
/// A helper class which allows easy integration of `ThemedSpinnerAdapter` into existing `SpinnerAdapter`s in a backwards compatible way.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter.Helper>
/// java: androidx.appcompat.widget.ThemedSpinnerAdapter$Helper
pub struct ThemedSpinnerAdapter_Helper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter_Helper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter_Helper with fn from_jobject(
  obj,
) {
  ThemedSpinnerAdapter_Helper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ThemedSpinnerAdapter_Helper with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ThemedSpinnerAdapter$Helper")
}

///|
pub impl Eq for ThemedSpinnerAdapter_Helper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ThemedSpinnerAdapter_Helper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ThemedSpinnerAdapter_Helper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThemedSpinnerAdapter_Helper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThemedSpinnerAdapter_Helper with Eq::{equal, not_equal}

///|
pub extend ThemedSpinnerAdapter_Helper with Hash::{hash_combine, hash}

///|
pub extend ThemedSpinnerAdapter_Helper with Show::{output, to_string}

///|
pub impl @debug.Debug for ThemedSpinnerAdapter_Helper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ThemedSpinnerAdapter_Helper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ThemedSpinnerAdapter_Helper with @debug.Debug::{to_repr}

///|
pub(open) trait IsThemedSpinnerAdapter_Helper {
  fn as_themed_spinner_adapter_helper(Self) -> ThemedSpinnerAdapter_Helper
}

///|
pub impl IsThemedSpinnerAdapter_Helper for ThemedSpinnerAdapter_Helper with fn as_themed_spinner_adapter_helper(
  self,
) {
  self
}

///|
pub extend ThemedSpinnerAdapter_Helper with IsThemedSpinnerAdapter_Helper::{
  as_themed_spinner_adapter_helper,
}

///|
pub impl @JavaLang.IsObject for ThemedSpinnerAdapter_Helper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ThemedSpinnerAdapter_Helper with @JavaLang.IsObject::{as_object}

///|
let m_themed_spinner_adapter_helper__drop_down_view_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemedSpinnerAdapter$Helper", b"getDropDownViewInflater",
  b"()Landroid/view/LayoutInflater;", false,
)

///|
/// Returns the `LayoutInflater` which should be used when inflating any layouts from your `SpinnerAdapter#getDropDownView(int, View, ViewGroup)`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter.Helper#getDropDownViewInflater()>
pub fn ThemedSpinnerAdapter_Helper::drop_down_view_inflater(
  self : ThemedSpinnerAdapter_Helper,
) -> @AndroidView.LayoutInflater {
  let value = m_themed_spinner_adapter_helper__drop_down_view_inflater.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.LayoutInflater::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.LayoutInflater::from_jobject(obj)
  }
}

///|
let m_themed_spinner_adapter_helper__drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemedSpinnerAdapter$Helper", b"getDropDownViewTheme",
  b"()Landroid/content/res/Resources$Theme;", false,
)

///|
/// Should be called from your adapter's `ThemedSpinnerAdapter#getDropDownViewTheme()`, returning the value returned from this method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter.Helper#getDropDownViewTheme()>
pub fn ThemedSpinnerAdapter_Helper::drop_down_view_theme(
  self : ThemedSpinnerAdapter_Helper,
) -> @AndroidContentRes.Resources_Theme? {
  let value = m_themed_spinner_adapter_helper__drop_down_view_theme.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.Resources_Theme::from_jobject(obj))
  }
}

///|
let m_themed_spinner_adapter_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemedSpinnerAdapter$Helper", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter.Helper#Helper(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ThemedSpinnerAdapter_Helper::new(
  context : T,
) -> ThemedSpinnerAdapter_Helper {
  let made = m_themed_spinner_adapter_helper__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ThemedSpinnerAdapter_Helper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThemedSpinnerAdapter_Helper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_themed_spinner_adapter_helper__set_drop_down_view_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ThemedSpinnerAdapter$Helper", b"setDropDownViewTheme",
  b"(Landroid/content/res/Resources$Theme;)V", false,
)

///|
/// Should be called from your adapter's `ThemedSpinnerAdapter#setDropDownViewTheme(Theme)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ThemedSpinnerAdapter.Helper#setDropDownViewTheme(android.content.res.Resources.Theme)>
pub fn[T : @AndroidContentRes.IsResources_Theme] ThemedSpinnerAdapter_Helper::set_drop_down_view_theme(
  self : ThemedSpinnerAdapter_Helper,
  theme : T?,
) -> Unit {
  let held0 = match theme {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources_theme().as_jobject()
  }
  m_themed_spinner_adapter_helper__set_drop_down_view_theme.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ThemedSpinnerAdapter_Helper::cast(
  obj : T,
) -> ThemedSpinnerAdapter_Helper? {
  @JniRuntime.cast(obj.as_jobject())
}
