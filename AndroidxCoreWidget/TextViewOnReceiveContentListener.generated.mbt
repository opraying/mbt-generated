/// Default implementation inserting content into editable `TextView` components.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewOnReceiveContentListener>
/// java: androidx.core.widget.TextViewOnReceiveContentListener
pub struct TextViewOnReceiveContentListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TextViewOnReceiveContentListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TextViewOnReceiveContentListener with from_jobject(obj) {
  TextViewOnReceiveContentListener(obj)
}

pub impl @JniRuntime.JavaObject for TextViewOnReceiveContentListener with static_class_name() {
  Some(b"androidx/core/widget/TextViewOnReceiveContentListener")
}

pub impl Eq for TextViewOnReceiveContentListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TextViewOnReceiveContentListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TextViewOnReceiveContentListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TextViewOnReceiveContentListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TextViewOnReceiveContentListener with Eq::{equal, not_equal}

pub extend TextViewOnReceiveContentListener with Hash::{hash_combine, hash}

pub extend TextViewOnReceiveContentListener with Show::{output, to_string}

pub impl @debug.Debug for TextViewOnReceiveContentListener with to_repr(self) {
  @debug.Repr::opaque_("TextViewOnReceiveContentListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend TextViewOnReceiveContentListener with @debug.Debug::{to_repr}

pub(open) trait IsTextViewOnReceiveContentListener {
  as_text_view_on_receive_content_listener(Self) -> TextViewOnReceiveContentListener
}

pub impl IsTextViewOnReceiveContentListener for TextViewOnReceiveContentListener with as_text_view_on_receive_content_listener(self) {
  self
}

pub extend TextViewOnReceiveContentListener with IsTextViewOnReceiveContentListener::{as_text_view_on_receive_content_listener}

pub impl @AndroidxCoreView.IsOnReceiveContentListener for TextViewOnReceiveContentListener with as_on_receive_content_listener(self) {
  @AndroidxCoreView.OnReceiveContentListener::from_jobject(self.0)
}

pub extend TextViewOnReceiveContentListener with @AndroidxCoreView.IsOnReceiveContentListener::{as_on_receive_content_listener}

pub impl @JavaLang.IsObject for TextViewOnReceiveContentListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TextViewOnReceiveContentListener with @JavaLang.IsObject::{as_object}

let m_text_view_on_receive_content_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/TextViewOnReceiveContentListener", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewOnReceiveContentListener#TextViewOnReceiveContentListener()>
pub fn TextViewOnReceiveContentListener::new() -> TextViewOnReceiveContentListener {
  let made = m_text_view_on_receive_content_listener__new.invoke_new_0()
  match made {
    Some(obj) => TextViewOnReceiveContentListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextViewOnReceiveContentListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_text_view_on_receive_content_listener__on_receive_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/TextViewOnReceiveContentListener", b"onReceiveContent", b"(Landroid/view/View;Landroidx/core/view/ContentInfoCompat;)Landroidx/core/view/ContentInfoCompat;", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewOnReceiveContentListener#onReceiveContent(android.view.View,%20androidx.core.view.ContentInfoCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidxCoreView.IsContentInfoCompat] TextViewOnReceiveContentListener::on_receive_content(self : TextViewOnReceiveContentListener, view : T0, payload : T1) -> @AndroidxCoreView.ContentInfoCompat? {
  let args = m_text_view_on_receive_content_listener__on_receive_content.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = payload.as_content_info_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_view_on_receive_content_listener__on_receive_content.invoke_obj(self.0, args)
  m_text_view_on_receive_content_listener__on_receive_content.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidxCoreView.ContentInfoCompat::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] TextViewOnReceiveContentListener::cast(obj : T) -> TextViewOnReceiveContentListener? {
  @JniRuntime.cast(obj.as_jobject())
}

