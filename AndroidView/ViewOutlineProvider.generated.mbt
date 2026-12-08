///|
/// Interface by which a View builds its `Outline`, used for shadow casting and clipping.
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider>
/// java: android.view.ViewOutlineProvider
pub struct ViewOutlineProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewOutlineProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewOutlineProvider with fn from_jobject(
  obj,
) {
  ViewOutlineProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewOutlineProvider with fn static_class_name() {
  Some(b"android/view/ViewOutlineProvider")
}

///|
pub impl Eq for ViewOutlineProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewOutlineProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewOutlineProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewOutlineProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewOutlineProvider with Eq::{equal, not_equal}

///|
pub extend ViewOutlineProvider with Hash::{hash_combine, hash}

///|
pub extend ViewOutlineProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewOutlineProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewOutlineProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewOutlineProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewOutlineProvider {
  fn as_view_outline_provider(Self) -> ViewOutlineProvider
}

///|
pub impl IsViewOutlineProvider for ViewOutlineProvider with fn as_view_outline_provider(
  self,
) {
  self
}

///|
pub extend ViewOutlineProvider with IsViewOutlineProvider::{
  as_view_outline_provider,
}

///|
pub impl @JavaLang.IsObject for ViewOutlineProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewOutlineProvider with @JavaLang.IsObject::{as_object}

///|
let f_view_outline_provider__background : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewOutlineProvider", b"BACKGROUND", b"Landroid/view/ViewOutlineProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider#BACKGROUND>
pub fn ViewOutlineProvider::get_background() -> ViewOutlineProvider? {
  match f_view_outline_provider__background.get_static_obj() {
    None => None
    Some(obj) => Some(ViewOutlineProvider::from_jobject(obj))
  }
}

///|
let f_view_outline_provider__bounds : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewOutlineProvider", b"BOUNDS", b"Landroid/view/ViewOutlineProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider#BOUNDS>
pub fn ViewOutlineProvider::get_bounds() -> ViewOutlineProvider? {
  match f_view_outline_provider__bounds.get_static_obj() {
    None => None
    Some(obj) => Some(ViewOutlineProvider::from_jobject(obj))
  }
}

///|
let f_view_outline_provider__padded_bounds : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewOutlineProvider", b"PADDED_BOUNDS", b"Landroid/view/ViewOutlineProvider;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider#PADDED_BOUNDS>
pub fn ViewOutlineProvider::get_padded_bounds() -> ViewOutlineProvider? {
  match f_view_outline_provider__padded_bounds.get_static_obj() {
    None => None
    Some(obj) => Some(ViewOutlineProvider::from_jobject(obj))
  }
}

///|
let m_view_outline_provider__get_outline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewOutlineProvider", b"getOutline", b"(Landroid/view/View;Landroid/graphics/Outline;)V",
  false,
)

///|
/// Called to get the provider to populate the Outline.
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider#getOutline(android.view.View,%20android.graphics.Outline)>
pub fn[T0 : IsView, T1 : @AndroidGraphics.IsOutline] ViewOutlineProvider::get_outline(
  self : ViewOutlineProvider,
  view : T0,
  outline : T1,
) -> Unit {
  m_view_outline_provider__get_outline.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    outline.as_outline().as_jobject(),
  )
}

///|
let m_view_outline_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewOutlineProvider", b"<init>", b"()V", false,
)

///|
/// Maintains the outline of the View to match its rectangular padded bounds, at 1.0f alpha.
/// Docs: <https://developer.android.com/reference/android/view/ViewOutlineProvider#ViewOutlineProvider()>
pub fn ViewOutlineProvider::new() -> ViewOutlineProvider {
  let made = m_view_outline_provider__new.invoke_new_0()
  match made {
    Some(obj) => ViewOutlineProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewOutlineProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewOutlineProvider::cast(
  obj : T,
) -> ViewOutlineProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
