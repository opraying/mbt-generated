///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ContentFrameLayout.OnAttachListener>
/// java: androidx.appcompat.widget.ContentFrameLayout$OnAttachListener
pub struct ContentFrameLayout_OnAttachListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentFrameLayout_OnAttachListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentFrameLayout_OnAttachListener with fn from_jobject(
  obj,
) {
  ContentFrameLayout_OnAttachListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentFrameLayout_OnAttachListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ContentFrameLayout$OnAttachListener")
}

///|
pub impl Eq for ContentFrameLayout_OnAttachListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentFrameLayout_OnAttachListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentFrameLayout_OnAttachListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentFrameLayout_OnAttachListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentFrameLayout_OnAttachListener with Eq::{equal, not_equal}

///|
pub extend ContentFrameLayout_OnAttachListener with Hash::{hash_combine, hash}

///|
pub extend ContentFrameLayout_OnAttachListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentFrameLayout_OnAttachListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContentFrameLayout_OnAttachListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentFrameLayout_OnAttachListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentFrameLayout_OnAttachListener {
  fn as_content_frame_layout_on_attach_listener(Self) -> ContentFrameLayout_OnAttachListener
}

///|
pub impl IsContentFrameLayout_OnAttachListener for ContentFrameLayout_OnAttachListener with fn as_content_frame_layout_on_attach_listener(
  self,
) {
  self
}

///|
pub extend ContentFrameLayout_OnAttachListener with IsContentFrameLayout_OnAttachListener::{
  as_content_frame_layout_on_attach_listener,
}

///|
pub impl @JavaLang.IsObject for ContentFrameLayout_OnAttachListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentFrameLayout_OnAttachListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_content_frame_layout_on_attach_listener__on_attached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ContentFrameLayout$OnAttachListener", b"onAttachedFromWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ContentFrameLayout.OnAttachListener#onAttachedFromWindow()>
pub fn ContentFrameLayout_OnAttachListener::on_attached_from_window(
  self : ContentFrameLayout_OnAttachListener,
) -> Unit {
  m_content_frame_layout_on_attach_listener__on_attached_from_window.invoke_void_0(
    self.0,
  )
}

///|
let m_content_frame_layout_on_attach_listener__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ContentFrameLayout$OnAttachListener", b"onDetachedFromWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ContentFrameLayout.OnAttachListener#onDetachedFromWindow()>
pub fn ContentFrameLayout_OnAttachListener::on_detached_from_window(
  self : ContentFrameLayout_OnAttachListener,
) -> Unit {
  m_content_frame_layout_on_attach_listener__on_detached_from_window.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentFrameLayout_OnAttachListener::cast(
  obj : T,
) -> ContentFrameLayout_OnAttachListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ContentFrameLayout$OnAttachListener`.
pub fn ContentFrameLayout_OnAttachListener::implement(
  on_detached_from_window? : () -> Unit raise?,
  on_attached_from_window? : () -> Unit raise?,
) -> ContentFrameLayout_OnAttachListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/ContentFrameLayout$OnAttachListener"],
    (__sig, _args) => {
      if __sig == "onDetachedFromWindow()V" {
        match on_detached_from_window {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onAttachedFromWindow()V" {
        match on_attached_from_window {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  ContentFrameLayout_OnAttachListener::from_jobject(__proxy)
}
