///|
/// Interface that defines the behavior of the main content of a transient bottom bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar.ContentViewCallback>
/// java: com.google.android.material.snackbar.BaseTransientBottomBar$ContentViewCallback
pub struct BaseTransientBottomBar_ContentViewCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_ContentViewCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_ContentViewCallback with fn from_jobject(
  obj,
) {
  BaseTransientBottomBar_ContentViewCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseTransientBottomBar_ContentViewCallback with fn static_class_name() {
  Some(
    b"com/google/android/material/snackbar/BaseTransientBottomBar$ContentViewCallback",
  )
}

///|
pub impl Eq for BaseTransientBottomBar_ContentViewCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BaseTransientBottomBar_ContentViewCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseTransientBottomBar_ContentViewCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BaseTransientBottomBar_ContentViewCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BaseTransientBottomBar_ContentViewCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBaseTransientBottomBar_ContentViewCallback {
  fn as_base_transient_bottom_bar_content_view_callback(Self) -> BaseTransientBottomBar_ContentViewCallback
}

///|
pub impl IsBaseTransientBottomBar_ContentViewCallback for BaseTransientBottomBar_ContentViewCallback with fn as_base_transient_bottom_bar_content_view_callback(
  self,
) {
  self
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with IsBaseTransientBottomBar_ContentViewCallback::{
  as_base_transient_bottom_bar_content_view_callback,
}

///|
pub impl IsContentViewCallback for BaseTransientBottomBar_ContentViewCallback with fn as_content_view_callback(
  self,
) {
  ContentViewCallback::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with IsContentViewCallback::{
  as_content_view_callback,
}

///|
pub impl @JavaLang.IsObject for BaseTransientBottomBar_ContentViewCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseTransientBottomBar_ContentViewCallback with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseTransientBottomBar_ContentViewCallback::cast(
  obj : T,
) -> BaseTransientBottomBar_ContentViewCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Animates the content of the transient bottom bar in.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentIn(int,%20int)>
pub fn BaseTransientBottomBar_ContentViewCallback::animate_content_in(
  self : BaseTransientBottomBar_ContentViewCallback,
  delay : Int32,
  duration : Int32,
) -> Unit {
  self.as_content_view_callback().animate_content_in(delay, duration)
}

///|
/// Animates the content of the transient bottom bar out.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/ContentViewCallback#animateContentOut(int,%20int)>
pub fn BaseTransientBottomBar_ContentViewCallback::animate_content_out(
  self : BaseTransientBottomBar_ContentViewCallback,
  delay : Int32,
  duration : Int32,
) -> Unit {
  self.as_content_view_callback().animate_content_out(delay, duration)
}

///|
/// Proxy implementing `com.google.android.material.snackbar.BaseTransientBottomBar$ContentViewCallback`.
pub fn BaseTransientBottomBar_ContentViewCallback::implement(
  animate_content_in? : (Int32, Int32) -> Unit raise?,
  animate_content_out? : (Int32, Int32) -> Unit raise?,
) -> BaseTransientBottomBar_ContentViewCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/snackbar/BaseTransientBottomBar$ContentViewCallback",
    ],
    (__sig, __args) => {
      if __sig == "animateContentIn(II)V" && __args.length() >= 2 {
        match animate_content_in {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "animateContentOut(II)V" && __args.length() >= 2 {
        match animate_content_out {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  BaseTransientBottomBar_ContentViewCallback::from_jobject(__proxy)
}
