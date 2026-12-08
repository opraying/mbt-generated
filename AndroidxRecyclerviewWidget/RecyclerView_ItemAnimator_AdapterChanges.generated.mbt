///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.AdapterChanges>
/// java: androidx.recyclerview.widget.RecyclerView$ItemAnimator$AdapterChanges
pub struct RecyclerView_ItemAnimator_AdapterChanges(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_AdapterChanges with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_AdapterChanges with fn from_jobject(
  obj,
) {
  RecyclerView_ItemAnimator_AdapterChanges(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_AdapterChanges with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$AdapterChanges")
}

///|
pub impl Eq for RecyclerView_ItemAnimator_AdapterChanges with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ItemAnimator_AdapterChanges with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ItemAnimator_AdapterChanges with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with Eq::{equal, not_equal}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_ItemAnimator_AdapterChanges with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_ItemAnimator_AdapterChanges",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_ItemAnimator_AdapterChanges {
  fn as_recycler_view_item_animator_adapter_changes(Self) -> RecyclerView_ItemAnimator_AdapterChanges
}

///|
pub impl IsRecyclerView_ItemAnimator_AdapterChanges for RecyclerView_ItemAnimator_AdapterChanges with fn as_recycler_view_item_animator_adapter_changes(
  self,
) {
  self
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with IsRecyclerView_ItemAnimator_AdapterChanges::{
  as_recycler_view_item_animator_adapter_changes,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ItemAnimator_AdapterChanges with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for RecyclerView_ItemAnimator_AdapterChanges with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend RecyclerView_ItemAnimator_AdapterChanges with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ItemAnimator_AdapterChanges::cast(
  obj : T,
) -> RecyclerView_ItemAnimator_AdapterChanges? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$ItemAnimator$AdapterChanges.annotationType`.
pub fn RecyclerView_ItemAnimator_AdapterChanges::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> RecyclerView_ItemAnimator_AdapterChanges raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$AdapterChanges"],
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
  RecyclerView_ItemAnimator_AdapterChanges::from_jobject(__proxy)
}
