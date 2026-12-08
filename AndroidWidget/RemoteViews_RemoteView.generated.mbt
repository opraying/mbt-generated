///|
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.RemoteView>
/// java: android.widget.RemoteViews$RemoteView
pub struct RemoteViews_RemoteView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteView with fn from_jobject(
  obj,
) {
  RemoteViews_RemoteView(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_RemoteView with fn static_class_name() {
  Some(b"android/widget/RemoteViews$RemoteView")
}

///|
pub impl Eq for RemoteViews_RemoteView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_RemoteView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_RemoteView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_RemoteView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_RemoteView with Eq::{equal, not_equal}

///|
pub extend RemoteViews_RemoteView with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_RemoteView with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_RemoteView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteViews_RemoteView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_RemoteView with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_RemoteView {
  fn as_remote_views_remote_view(Self) -> RemoteViews_RemoteView
}

///|
pub impl IsRemoteViews_RemoteView for RemoteViews_RemoteView with fn as_remote_views_remote_view(
  self,
) {
  self
}

///|
pub extend RemoteViews_RemoteView with IsRemoteViews_RemoteView::{
  as_remote_views_remote_view,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_RemoteView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteView with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RemoteViews_RemoteView with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RemoteViews_RemoteView with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_RemoteView::cast(
  obj : T,
) -> RemoteViews_RemoteView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.RemoteViews$RemoteView.annotationType`.
pub fn RemoteViews_RemoteView::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RemoteViews_RemoteView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/RemoteViews$RemoteView"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  RemoteViews_RemoteView::from_jobject(__proxy)
}
