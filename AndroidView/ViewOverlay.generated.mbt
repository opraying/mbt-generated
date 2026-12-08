///|
/// An overlay is an extra layer that sits on top of a View (the "host view") which is drawn after all other content in that view (including children, if the view is a ViewGroup).
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay>
/// java: android.view.ViewOverlay
pub struct ViewOverlay(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewOverlay with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewOverlay with fn from_jobject(obj) {
  ViewOverlay(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewOverlay with fn static_class_name() {
  Some(b"android/view/ViewOverlay")
}

///|
pub impl Eq for ViewOverlay with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewOverlay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewOverlay with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewOverlay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewOverlay with Eq::{equal, not_equal}

///|
pub extend ViewOverlay with Hash::{hash_combine, hash}

///|
pub extend ViewOverlay with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewOverlay with fn to_repr(self) {
  @debug.Repr::opaque_("ViewOverlay", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewOverlay with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewOverlay {
  fn as_view_overlay(Self) -> ViewOverlay
}

///|
pub impl IsViewOverlay for ViewOverlay with fn as_view_overlay(self) {
  self
}

///|
pub extend ViewOverlay with IsViewOverlay::{as_view_overlay}

///|
pub impl @JavaLang.IsObject for ViewOverlay with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewOverlay with @JavaLang.IsObject::{as_object}

///|
let m_view_overlay__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewOverlay", b"add", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Adds a `Drawable` to the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#add(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewOverlay::add(
  self : ViewOverlay,
  drawable : T,
) -> Unit {
  m_view_overlay__add.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_view_overlay__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewOverlay", b"clear", b"()V", false,
)

///|
/// Removes all content from the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#clear()>
pub fn ViewOverlay::clear(self : ViewOverlay) -> Unit {
  m_view_overlay__clear.invoke_void_0(self.0)
}

///|
let m_view_overlay__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewOverlay", b"remove", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Removes the specified `Drawable` from the overlay.
/// Docs: <https://developer.android.com/reference/android/view/ViewOverlay#remove(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ViewOverlay::remove(
  self : ViewOverlay,
  drawable : T,
) -> Unit {
  m_view_overlay__remove.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewOverlay::cast(obj : T) -> ViewOverlay? {
  @JniRuntime.cast(obj.as_jobject())
}
