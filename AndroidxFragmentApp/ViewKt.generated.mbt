///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ViewKt>
/// java: androidx.fragment.app.ViewKt
pub struct ViewKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn from_jobject(obj) {
  ViewKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn static_class_name() {
  Some(b"androidx/fragment/app/ViewKt")
}

///|
pub impl Eq for ViewKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewKt with Eq::{equal, not_equal}

///|
pub extend ViewKt with Hash::{hash_combine, hash}

///|
pub extend ViewKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewKt with fn to_repr(self) {
  @debug.Repr::opaque_("ViewKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewKt {
  fn as_view_kt(Self) -> ViewKt
}

///|
pub impl IsViewKt for ViewKt with fn as_view_kt(self) {
  self
}

///|
pub extend ViewKt with IsViewKt::{as_view_kt}

///|
pub impl @JavaLang.IsObject for ViewKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewKt with @JavaLang.IsObject::{as_object}

///|
let m_view_kt__find_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/ViewKt", b"findFragment", b"(Landroid/view/View;)Landroidx/fragment/app/Fragment;",
  true,
)

///|
/// signature: <F:Landroidx/fragment/app/Fragment;>(Landroid/view/View;)TF;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/ViewKt#findFragment(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::find_fragment(receiver : T) -> Fragment {
  let value = m_view_kt__find_fragment.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Fragment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Fragment::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewKt::cast(obj : T) -> ViewKt? {
  @JniRuntime.cast(obj.as_jobject())
}
