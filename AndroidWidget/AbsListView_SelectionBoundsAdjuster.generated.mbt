///|
/// The top-level view of a list item can implement this interface to allow itself to modify the bounds of the selection shown for that item.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.SelectionBoundsAdjuster>
/// java: android.widget.AbsListView$SelectionBoundsAdjuster
pub struct AbsListView_SelectionBoundsAdjuster(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsListView_SelectionBoundsAdjuster with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_SelectionBoundsAdjuster with fn from_jobject(
  obj,
) {
  AbsListView_SelectionBoundsAdjuster(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_SelectionBoundsAdjuster with fn static_class_name() {
  Some(b"android/widget/AbsListView$SelectionBoundsAdjuster")
}

///|
pub impl Eq for AbsListView_SelectionBoundsAdjuster with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsListView_SelectionBoundsAdjuster with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsListView_SelectionBoundsAdjuster with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsListView_SelectionBoundsAdjuster with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsListView_SelectionBoundsAdjuster with Eq::{equal, not_equal}

///|
pub extend AbsListView_SelectionBoundsAdjuster with Hash::{hash_combine, hash}

///|
pub extend AbsListView_SelectionBoundsAdjuster with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsListView_SelectionBoundsAdjuster with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbsListView_SelectionBoundsAdjuster",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsListView_SelectionBoundsAdjuster with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsListView_SelectionBoundsAdjuster {
  fn as_abs_list_view_selection_bounds_adjuster(Self) -> AbsListView_SelectionBoundsAdjuster
}

///|
pub impl IsAbsListView_SelectionBoundsAdjuster for AbsListView_SelectionBoundsAdjuster with fn as_abs_list_view_selection_bounds_adjuster(
  self,
) {
  self
}

///|
pub extend AbsListView_SelectionBoundsAdjuster with IsAbsListView_SelectionBoundsAdjuster::{
  as_abs_list_view_selection_bounds_adjuster,
}

///|
pub impl @JavaLang.IsObject for AbsListView_SelectionBoundsAdjuster with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsListView_SelectionBoundsAdjuster with @JavaLang.IsObject::{
  as_object,
}

///|
let m_abs_list_view_selection_bounds_adjuster__adjust_list_item_selection_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsListView$SelectionBoundsAdjuster", b"adjustListItemSelectionBounds",
  b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Called to allow the list item to adjust the bounds shown for its selection.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.SelectionBoundsAdjuster#adjustListItemSelectionBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AbsListView_SelectionBoundsAdjuster::adjust_list_item_selection_bounds(
  self : AbsListView_SelectionBoundsAdjuster,
  bounds : T,
) -> Unit {
  m_abs_list_view_selection_bounds_adjuster__adjust_list_item_selection_bounds.invoke_void_obj(
    self.0,
    bounds.as_rect().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsListView_SelectionBoundsAdjuster::cast(
  obj : T,
) -> AbsListView_SelectionBoundsAdjuster? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AbsListView$SelectionBoundsAdjuster.adjustListItemSelectionBounds`.
pub fn AbsListView_SelectionBoundsAdjuster::implement(
  adjust_list_item_selection_bounds : (@AndroidGraphics.Rect?) -> Unit raise?,
) -> AbsListView_SelectionBoundsAdjuster raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AbsListView$SelectionBoundsAdjuster"],
    (__sig, __args) => {
      if __sig == "adjustListItemSelectionBounds(Landroid/graphics/Rect;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidGraphics.Rect? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
        }
        adjust_list_item_selection_bounds(__a0)
        None
      } else {
        None
      }
    },
  )
  AbsListView_SelectionBoundsAdjuster::from_jobject(__proxy)
}
