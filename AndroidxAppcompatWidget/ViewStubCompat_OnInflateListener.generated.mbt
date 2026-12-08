///|
/// Listener used to receive a notification after a ViewStub has successfully inflated its layout resource.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewStubCompat.OnInflateListener>
/// java: androidx.appcompat.widget.ViewStubCompat$OnInflateListener
pub struct ViewStubCompat_OnInflateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewStubCompat_OnInflateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewStubCompat_OnInflateListener with fn from_jobject(
  obj,
) {
  ViewStubCompat_OnInflateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewStubCompat_OnInflateListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ViewStubCompat$OnInflateListener")
}

///|
pub impl Eq for ViewStubCompat_OnInflateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewStubCompat_OnInflateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewStubCompat_OnInflateListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewStubCompat_OnInflateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewStubCompat_OnInflateListener with Eq::{equal, not_equal}

///|
pub extend ViewStubCompat_OnInflateListener with Hash::{hash_combine, hash}

///|
pub extend ViewStubCompat_OnInflateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewStubCompat_OnInflateListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewStubCompat_OnInflateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewStubCompat_OnInflateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewStubCompat_OnInflateListener {
  fn as_view_stub_compat_on_inflate_listener(Self) -> ViewStubCompat_OnInflateListener
}

///|
pub impl IsViewStubCompat_OnInflateListener for ViewStubCompat_OnInflateListener with fn as_view_stub_compat_on_inflate_listener(
  self,
) {
  self
}

///|
pub extend ViewStubCompat_OnInflateListener with IsViewStubCompat_OnInflateListener::{
  as_view_stub_compat_on_inflate_listener,
}

///|
pub impl @JavaLang.IsObject for ViewStubCompat_OnInflateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewStubCompat_OnInflateListener with @JavaLang.IsObject::{as_object}

///|
let m_view_stub_compat_on_inflate_listener__on_inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ViewStubCompat$OnInflateListener", b"onInflate", b"(Landroidx/appcompat/widget/ViewStubCompat;Landroid/view/View;)V",
  false,
)

///|
/// Invoked after a ViewStub successfully inflated its layout resource.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ViewStubCompat.OnInflateListener#onInflate(androidx.appcompat.widget.ViewStubCompat,%20android.view.View)>
pub fn[T0 : IsViewStubCompat, T1 : @AndroidView.IsView] ViewStubCompat_OnInflateListener::on_inflate(
  self : ViewStubCompat_OnInflateListener,
  stub : T0,
  inflated : T1,
) -> Unit {
  m_view_stub_compat_on_inflate_listener__on_inflate.invoke_void_obj_obj(
    self.0,
    stub.as_view_stub_compat().as_jobject(),
    inflated.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewStubCompat_OnInflateListener::cast(
  obj : T,
) -> ViewStubCompat_OnInflateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ViewStubCompat$OnInflateListener.onInflate`.
pub fn ViewStubCompat_OnInflateListener::implement(
  on_inflate : (ViewStubCompat?, @AndroidView.View?) -> Unit raise?,
) -> ViewStubCompat_OnInflateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/ViewStubCompat$OnInflateListener"],
    (__sig, __args) => {
      if __sig ==
        "onInflate(Landroidx/appcompat/widget/ViewStubCompat;Landroid/view/View;)V" &&
        __args.length() >= 2 {
        let __a0 : ViewStubCompat? = match __args[0] {
          None => None
          Some(obj) => Some(ViewStubCompat::from_jobject(obj))
        }
        let __a1 : @AndroidView.View? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        on_inflate(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  ViewStubCompat_OnInflateListener::from_jobject(__proxy)
}
