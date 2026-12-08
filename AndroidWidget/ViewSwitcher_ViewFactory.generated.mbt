///|
/// Creates views in a ViewSwitcher.
/// Docs: <https://developer.android.com/reference/android/widget/ViewSwitcher.ViewFactory>
/// java: android.widget.ViewSwitcher$ViewFactory
pub struct ViewSwitcher_ViewFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewSwitcher_ViewFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewSwitcher_ViewFactory with fn from_jobject(
  obj,
) {
  ViewSwitcher_ViewFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewSwitcher_ViewFactory with fn static_class_name() {
  Some(b"android/widget/ViewSwitcher$ViewFactory")
}

///|
pub impl Eq for ViewSwitcher_ViewFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewSwitcher_ViewFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewSwitcher_ViewFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewSwitcher_ViewFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewSwitcher_ViewFactory with Eq::{equal, not_equal}

///|
pub extend ViewSwitcher_ViewFactory with Hash::{hash_combine, hash}

///|
pub extend ViewSwitcher_ViewFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewSwitcher_ViewFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewSwitcher_ViewFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewSwitcher_ViewFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewSwitcher_ViewFactory {
  fn as_view_switcher_view_factory(Self) -> ViewSwitcher_ViewFactory
}

///|
pub impl IsViewSwitcher_ViewFactory for ViewSwitcher_ViewFactory with fn as_view_switcher_view_factory(
  self,
) {
  self
}

///|
pub extend ViewSwitcher_ViewFactory with IsViewSwitcher_ViewFactory::{
  as_view_switcher_view_factory,
}

///|
pub impl @JavaLang.IsObject for ViewSwitcher_ViewFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewSwitcher_ViewFactory with @JavaLang.IsObject::{as_object}

///|
let m_view_switcher_view_factory__make_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/ViewSwitcher$ViewFactory", b"makeView", b"()Landroid/view/View;",
  false,
)

///|
/// Creates a new `android.view.View` to be added in a `android.widget.ViewSwitcher`.
/// Docs: <https://developer.android.com/reference/android/widget/ViewSwitcher.ViewFactory#makeView()>
pub fn ViewSwitcher_ViewFactory::make_view(
  self : ViewSwitcher_ViewFactory,
) -> @AndroidView.View? {
  let value = m_view_switcher_view_factory__make_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewSwitcher_ViewFactory::cast(
  obj : T,
) -> ViewSwitcher_ViewFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.ViewSwitcher$ViewFactory.makeView`.
pub fn ViewSwitcher_ViewFactory::implement(
  make_view : () -> @AndroidView.View? raise?,
) -> ViewSwitcher_ViewFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/ViewSwitcher$ViewFactory"],
    (__sig, _args) => {
      if __sig == "makeView()Landroid/view/View;" {
        match make_view() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  ViewSwitcher_ViewFactory::from_jobject(__proxy)
}
