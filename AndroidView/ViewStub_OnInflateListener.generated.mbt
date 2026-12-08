///|
/// Listener used to receive a notification after a ViewStub has successfully inflated its layout resource.
/// Docs: <https://developer.android.com/reference/android/view/ViewStub.OnInflateListener>
/// java: android.view.ViewStub$OnInflateListener
pub struct ViewStub_OnInflateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewStub_OnInflateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewStub_OnInflateListener with fn from_jobject(
  obj,
) {
  ViewStub_OnInflateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewStub_OnInflateListener with fn static_class_name() {
  Some(b"android/view/ViewStub$OnInflateListener")
}

///|
pub impl Eq for ViewStub_OnInflateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewStub_OnInflateListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewStub_OnInflateListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewStub_OnInflateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewStub_OnInflateListener with Eq::{equal, not_equal}

///|
pub extend ViewStub_OnInflateListener with Hash::{hash_combine, hash}

///|
pub extend ViewStub_OnInflateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewStub_OnInflateListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewStub_OnInflateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewStub_OnInflateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewStub_OnInflateListener {
  fn as_view_stub_on_inflate_listener(Self) -> ViewStub_OnInflateListener
}

///|
pub impl IsViewStub_OnInflateListener for ViewStub_OnInflateListener with fn as_view_stub_on_inflate_listener(
  self,
) {
  self
}

///|
pub extend ViewStub_OnInflateListener with IsViewStub_OnInflateListener::{
  as_view_stub_on_inflate_listener,
}

///|
pub impl @JavaLang.IsObject for ViewStub_OnInflateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewStub_OnInflateListener with @JavaLang.IsObject::{as_object}

///|
let m_view_stub_on_inflate_listener__on_inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewStub$OnInflateListener", b"onInflate", b"(Landroid/view/ViewStub;Landroid/view/View;)V",
  false,
)

///|
/// Invoked after a ViewStub successfully inflated its layout resource.
/// Docs: <https://developer.android.com/reference/android/view/ViewStub.OnInflateListener#onInflate(android.view.ViewStub,%20android.view.View)>
pub fn[T0 : IsViewStub, T1 : IsView] ViewStub_OnInflateListener::on_inflate(
  self : ViewStub_OnInflateListener,
  stub : T0,
  inflated : T1,
) -> Unit {
  m_view_stub_on_inflate_listener__on_inflate.invoke_void_obj_obj(
    self.0,
    stub.as_view_stub().as_jobject(),
    inflated.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewStub_OnInflateListener::cast(
  obj : T,
) -> ViewStub_OnInflateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewStub$OnInflateListener.onInflate`.
pub fn ViewStub_OnInflateListener::implement(
  on_inflate : (ViewStub?, View?) -> Unit raise?,
) -> ViewStub_OnInflateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewStub$OnInflateListener"],
    (__sig, __args) => {
      if __sig == "onInflate(Landroid/view/ViewStub;Landroid/view/View;)V" &&
        __args.length() >= 2 {
        let __a0 : ViewStub? = match __args[0] {
          None => None
          Some(obj) => Some(ViewStub::from_jobject(obj))
        }
        let __a1 : View? = match __args[1] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        on_inflate(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  ViewStub_OnInflateListener::from_jobject(__proxy)
}
