///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Orientation>
/// java: androidx.recyclerview.widget.RecyclerView$Orientation
pub struct RecyclerView_Orientation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Orientation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Orientation with fn from_jobject(
  obj,
) {
  RecyclerView_Orientation(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Orientation with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$Orientation")
}

///|
pub impl Eq for RecyclerView_Orientation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_Orientation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_Orientation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_Orientation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_Orientation with Eq::{equal, not_equal}

///|
pub extend RecyclerView_Orientation with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_Orientation with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_Orientation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_Orientation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_Orientation with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_Orientation {
  fn as_recycler_view_orientation(Self) -> RecyclerView_Orientation
}

///|
pub impl IsRecyclerView_Orientation for RecyclerView_Orientation with fn as_recycler_view_orientation(
  self,
) {
  self
}

///|
pub extend RecyclerView_Orientation with IsRecyclerView_Orientation::{
  as_recycler_view_orientation,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_Orientation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_Orientation with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RecyclerView_Orientation with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RecyclerView_Orientation with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_Orientation::cast(
  obj : T,
) -> RecyclerView_Orientation? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$Orientation.annotationType`.
pub fn RecyclerView_Orientation::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RecyclerView_Orientation raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/RecyclerView$Orientation"],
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
  RecyclerView_Orientation::from_jobject(__proxy)
}
