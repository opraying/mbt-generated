///|
/// An interface which is optionally implemented by custom `RecyclerView.LayoutManager` to provide a hint to a `SmoothScroller` about the location of the target position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.ScrollVectorProvider>
/// java: androidx.recyclerview.widget.RecyclerView$SmoothScroller$ScrollVectorProvider
pub struct RecyclerView_SmoothScroller_ScrollVectorProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_ScrollVectorProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_ScrollVectorProvider with fn from_jobject(
  obj,
) {
  RecyclerView_SmoothScroller_ScrollVectorProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_SmoothScroller_ScrollVectorProvider with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider",
  )
}

///|
pub impl Eq for RecyclerView_SmoothScroller_ScrollVectorProvider with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_SmoothScroller_ScrollVectorProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_SmoothScroller_ScrollVectorProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_SmoothScroller_ScrollVectorProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_SmoothScroller_ScrollVectorProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_SmoothScroller_ScrollVectorProvider {
  fn as_recycler_view_smooth_scroller_scroll_vector_provider(Self) -> RecyclerView_SmoothScroller_ScrollVectorProvider
}

///|
pub impl IsRecyclerView_SmoothScroller_ScrollVectorProvider for RecyclerView_SmoothScroller_ScrollVectorProvider with fn as_recycler_view_smooth_scroller_scroll_vector_provider(
  self,
) {
  self
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with IsRecyclerView_SmoothScroller_ScrollVectorProvider::{
  as_recycler_view_smooth_scroller_scroll_vector_provider,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_SmoothScroller_ScrollVectorProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_SmoothScroller_ScrollVectorProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recycler_view_smooth_scroller_scroll_vector_provider__compute_scroll_vector_for_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider",
  b"computeScrollVectorForPosition", b"(I)Landroid/graphics/PointF;", false,
)

///|
/// Should calculate the vector that points to the direction where the target position can be found.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.SmoothScroller.ScrollVectorProvider#computeScrollVectorForPosition(int)>
pub fn RecyclerView_SmoothScroller_ScrollVectorProvider::compute_scroll_vector_for_position(
  self : RecyclerView_SmoothScroller_ScrollVectorProvider,
  target_position : Int32,
) -> @AndroidGraphics.PointF? {
  let value = m_recycler_view_smooth_scroller_scroll_vector_provider__compute_scroll_vector_for_position.invoke_obj_i32(
    self.0,
    target_position,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PointF::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_SmoothScroller_ScrollVectorProvider::cast(
  obj : T,
) -> RecyclerView_SmoothScroller_ScrollVectorProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$SmoothScroller$ScrollVectorProvider.computeScrollVectorForPosition`.
pub fn RecyclerView_SmoothScroller_ScrollVectorProvider::implement(
  compute_scroll_vector_for_position : (Int32) -> @AndroidGraphics.PointF? raise?,
) -> RecyclerView_SmoothScroller_ScrollVectorProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider",
    ],
    (__sig, __args) => {
      if __sig == "computeScrollVectorForPosition(I)Landroid/graphics/PointF;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        match compute_scroll_vector_for_position(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  RecyclerView_SmoothScroller_ScrollVectorProvider::from_jobject(__proxy)
}
