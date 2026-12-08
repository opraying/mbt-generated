///|
/// A group overlay is an extra layer that sits on top of a ViewGroup (the "host view") which is drawn after all other content in that view (including the view group's children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroupOverlay>
/// java: android.view.ViewGroupOverlay
pub struct ViewGroupOverlay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroupOverlay with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupOverlay with fn from_jobject(obj) {
  ViewGroupOverlay(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupOverlay with fn static_class_name() {
  Some(b"android/view/ViewGroupOverlay")
}

///|
pub impl Eq for ViewGroupOverlay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroupOverlay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroupOverlay with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroupOverlay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroupOverlay with Eq::{equal, not_equal}

///|
pub extend ViewGroupOverlay with Hash::{hash_combine, hash}

///|
pub extend ViewGroupOverlay with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroupOverlay with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewGroupOverlay",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewGroupOverlay with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroupOverlay {
  fn as_view_group_overlay(Self) -> ViewGroupOverlay
}

///|
pub impl IsViewGroupOverlay for ViewGroupOverlay with fn as_view_group_overlay(
  self,
) {
  self
}

///|
pub extend ViewGroupOverlay with IsViewGroupOverlay::{as_view_group_overlay}

///|
pub impl IsViewOverlay for ViewGroupOverlay with fn as_view_overlay(self) {
  ViewOverlay::from_jobject(self.0)
}

///|
pub extend ViewGroupOverlay with IsViewOverlay::{as_view_overlay}

///|
pub impl @JavaLang.IsObject for ViewGroupOverlay with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroupOverlay with @JavaLang.IsObject::{as_object}

///|
let m_view_group_overlay__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroupOverlay", b"add", b"(Landroid/view/View;)V", false,
)

///|
/// Adds a `View` to the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroupOverlay#add(android.view.View)>
pub fn[T : IsView] ViewGroupOverlay::add_view(
  self : ViewGroupOverlay,
  view : T,
) -> Unit {
  m_view_group_overlay__add_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_group_overlay__remove_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroupOverlay", b"remove", b"(Landroid/view/View;)V", false,
)

///|
/// Removes the specified `View` from the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroupOverlay#remove(android.view.View)>
pub fn[T : IsView] ViewGroupOverlay::remove_view(
  self : ViewGroupOverlay,
  view : T,
) -> Unit {
  m_view_group_overlay__remove_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroupOverlay::cast(
  obj : T,
) -> ViewGroupOverlay? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Adds a `Drawable` to the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#add(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroupOverlay::add(
  self : ViewGroupOverlay,
  drawable : T,
) -> Unit {
  self.as_view_overlay().add(drawable)
}

///|
/// Removes the specified `Drawable` from the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#remove(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewGroupOverlay::remove(
  self : ViewGroupOverlay,
  drawable : T,
) -> Unit {
  self.as_view_overlay().remove(drawable)
}

///|
/// Removes all content from the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#clear()>
pub fn ViewGroupOverlay::clear(self : ViewGroupOverlay) -> Unit {
  self.as_view_overlay().clear()
}
