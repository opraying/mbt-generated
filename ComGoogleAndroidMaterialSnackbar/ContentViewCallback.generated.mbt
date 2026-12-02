/// Interface that defines the behavior of the main content of a transient bottom bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback>
/// java: com.google.android.material.snackbar.ContentViewCallback
pub struct ContentViewCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ContentViewCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ContentViewCallback with from_jobject(obj) {
  ContentViewCallback(obj)
}

pub impl @JniRuntime.JavaObject for ContentViewCallback with static_class_name() {
  Some(b"com/google/android/material/snackbar/ContentViewCallback")
}

pub impl Eq for ContentViewCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ContentViewCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ContentViewCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ContentViewCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ContentViewCallback with Eq::{equal, not_equal}

pub extend ContentViewCallback with Hash::{hash_combine, hash}

pub extend ContentViewCallback with Show::{output, to_string}

pub impl @debug.Debug for ContentViewCallback with to_repr(self) {
  @debug.Repr::opaque_("ContentViewCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend ContentViewCallback with @debug.Debug::{to_repr}

pub(open) trait IsContentViewCallback {
  as_content_view_callback(Self) -> ContentViewCallback
}

pub impl IsContentViewCallback for ContentViewCallback with as_content_view_callback(self) {
  self
}

pub extend ContentViewCallback with IsContentViewCallback::{as_content_view_callback}

pub impl @JavaLang.IsObject for ContentViewCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ContentViewCallback with @JavaLang.IsObject::{as_object}

let m_content_view_callback__animate_content_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/snackbar/ContentViewCallback", b"animateContentIn", b"(II)V", false)
/// Animates the content of the transient bottom bar in.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentIn(int,%20int)>
pub fn ContentViewCallback::animate_content_in(self : ContentViewCallback, delay : Int, duration : Int) -> Unit {
  let args = m_content_view_callback__animate_content_in.borrow_args(2)
  args.set_i32(0, delay)
  args.set_i32(1, duration)
  m_content_view_callback__animate_content_in.invoke_void(self.0, args)
  m_content_view_callback__animate_content_in.release_args()
}

let m_content_view_callback__animate_content_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/google/android/material/snackbar/ContentViewCallback", b"animateContentOut", b"(II)V", false)
/// Animates the content of the transient bottom bar out.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentOut(int,%20int)>
pub fn ContentViewCallback::animate_content_out(self : ContentViewCallback, delay : Int, duration : Int) -> Unit {
  let args = m_content_view_callback__animate_content_out.borrow_args(2)
  args.set_i32(0, delay)
  args.set_i32(1, duration)
  m_content_view_callback__animate_content_out.invoke_void(self.0, args)
  m_content_view_callback__animate_content_out.release_args()
}

pub fn[T : @JniRuntime.JavaObject] ContentViewCallback::cast(obj : T) -> ContentViewCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

