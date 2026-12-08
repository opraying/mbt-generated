///|
/// Helper class for LayoutManagers to abstract measurements depending on the View's orientation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper>
/// java: androidx.recyclerview.widget.OrientationHelper
pub struct OrientationHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OrientationHelper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OrientationHelper with fn from_jobject(obj) {
  OrientationHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for OrientationHelper with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/OrientationHelper")
}

///|
pub impl Eq for OrientationHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OrientationHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OrientationHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OrientationHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OrientationHelper with Eq::{equal, not_equal}

///|
pub extend OrientationHelper with Hash::{hash_combine, hash}

///|
pub extend OrientationHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for OrientationHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OrientationHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OrientationHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsOrientationHelper {
  fn as_orientation_helper(Self) -> OrientationHelper
}

///|
pub impl IsOrientationHelper for OrientationHelper with fn as_orientation_helper(
  self,
) {
  self
}

///|
pub extend OrientationHelper with IsOrientationHelper::{as_orientation_helper}

///|
pub impl @JavaLang.IsObject for OrientationHelper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OrientationHelper with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#HORIZONTAL>
pub const OrientationHelper_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#VERTICAL>
pub const OrientationHelper_VERTICAL : Int32 = 1

///|
let f_orientation_helper__m_layout_manager : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"mLayoutManager", b"Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#mLayoutManager>
pub fn OrientationHelper::get_m_layout_manager(
  self : OrientationHelper,
) -> RecyclerView_LayoutManager? {
  match f_orientation_helper__m_layout_manager.get_obj(self.0) {
    None => None
    Some(obj) => Some(RecyclerView_LayoutManager::from_jobject(obj))
  }
}

///|
let m_orientation_helper__create_horizontal_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"createHorizontalHelper", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;",
  true,
)

///|
/// Creates a horizontal OrientationHelper for the given LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#createHorizontalHelper(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] OrientationHelper::create_horizontal_helper(
  layout_manager : T,
) -> OrientationHelper? {
  let value = m_orientation_helper__create_horizontal_helper.invoke_static_obj_obj(
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(OrientationHelper::from_jobject(obj))
  }
}

///|
let m_orientation_helper__create_orientation_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"createOrientationHelper",
  b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)Landroidx/recyclerview/widget/OrientationHelper;",
  true,
)

///|
/// Creates an OrientationHelper for the given LayoutManager and orientation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#createOrientationHelper(androidx.recyclerview.widget.RecyclerView.LayoutManager,%20int)>
pub fn[T : IsRecyclerView_LayoutManager] OrientationHelper::create_orientation_helper(
  layout_manager : T,
  orientation : Int32,
) -> OrientationHelper? {
  let args = m_orientation_helper__create_orientation_helper.borrow_args(2)
  let held0 = layout_manager.as_recycler_view_layout_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, orientation)
  let value = m_orientation_helper__create_orientation_helper.invoke_static_obj(
    args,
  )
  m_orientation_helper__create_orientation_helper.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(OrientationHelper::from_jobject(obj))
  }
}

///|
let m_orientation_helper__create_vertical_helper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"createVerticalHelper", b"(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;",
  true,
)

///|
/// Creates a vertical OrientationHelper for the given LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#createVerticalHelper(androidx.recyclerview.widget.RecyclerView.LayoutManager)>
pub fn[T : IsRecyclerView_LayoutManager] OrientationHelper::create_vertical_helper(
  layout_manager : T,
) -> OrientationHelper? {
  let value = m_orientation_helper__create_vertical_helper.invoke_static_obj_obj(
    layout_manager.as_recycler_view_layout_manager().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(OrientationHelper::from_jobject(obj))
  }
}

///|
let m_orientation_helper__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getEnd", b"()I", false,
)

///|
/// Returns the end position of the layout without taking padding into account.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getEnd()>
pub fn OrientationHelper::end(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__end.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__end_after_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getEndAfterPadding", b"()I",
  false,
)

///|
/// Returns the end position of the layout after the end padding is removed.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getEndAfterPadding()>
pub fn OrientationHelper::end_after_padding(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__end_after_padding.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__end_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getEndPadding", b"()I", false,
)

///|
/// Returns the padding at the end of the layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getEndPadding()>
pub fn OrientationHelper::end_padding(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__end_padding.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__get_decorated_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getDecoratedEnd", b"(Landroid/view/View;)I",
  false,
)

///|
/// Returns the end of the view including its decoration and margin.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getDecoratedEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_decorated_end(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_decorated_end.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__get_decorated_measurement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getDecoratedMeasurement",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the space occupied by this View in the current orientation including decorations and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getDecoratedMeasurement(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_decorated_measurement(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_decorated_measurement.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__get_decorated_measurement_in_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getDecoratedMeasurementInOther",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the space occupied by this View in the perpendicular orientation including decorations and margins.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getDecoratedMeasurementInOther(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_decorated_measurement_in_other(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_decorated_measurement_in_other.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__get_decorated_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getDecoratedStart", b"(Landroid/view/View;)I",
  false,
)

///|
/// Returns the start of the view including its decoration and margin.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getDecoratedStart(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_decorated_start(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_decorated_start.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__get_transformed_end_with_decoration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getTransformedEndWithDecoration",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the end of the View after its matrix transformations are applied to its layout position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getTransformedEndWithDecoration(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_transformed_end_with_decoration(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_transformed_end_with_decoration.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__get_transformed_start_with_decoration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getTransformedStartWithDecoration",
  b"(Landroid/view/View;)I", false,
)

///|
/// Returns the start of the View after its matrix transformations are applied to its layout position.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getTransformedStartWithDecoration(android.view.View)>
pub fn[T : @AndroidView.IsView] OrientationHelper::get_transformed_start_with_decoration(
  self : OrientationHelper,
  view : T,
) -> Int32 {
  let value = m_orientation_helper__get_transformed_start_with_decoration.invoke_i32_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  value
}

///|
let m_orientation_helper__layout_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getLayoutManager", b"()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;",
  false,
)

///|
/// Returns the `RecyclerView.LayoutManager LayoutManager` that is associated with this OrientationHelper.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getLayoutManager()>
pub fn OrientationHelper::layout_manager(
  self : OrientationHelper,
) -> RecyclerView_LayoutManager? {
  let value = m_orientation_helper__layout_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RecyclerView_LayoutManager::from_jobject(obj))
  }
}

///|
let m_orientation_helper__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getMode", b"()I", false,
)

///|
/// Returns the MeasureSpec mode for the current orientation from the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getMode()>
pub fn OrientationHelper::mode(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__mode.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__mode_in_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getModeInOther", b"()I", false,
)

///|
/// Returns the MeasureSpec mode for the perpendicular orientation from the LayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getModeInOther()>
pub fn OrientationHelper::mode_in_other(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__mode_in_other.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__offset_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"offsetChild", b"(Landroid/view/View;I)V",
  false,
)

///|
/// Offsets the child in this orientation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#offsetChild(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] OrientationHelper::offset_child(
  self : OrientationHelper,
  view : T,
  offset : Int32,
) -> Unit {
  m_orientation_helper__offset_child.invoke_void_obj_i32(
    self.0,
    view.as_view().as_jobject(),
    offset,
  )
}

///|
let m_orientation_helper__offset_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"offsetChildren", b"(I)V",
  false,
)

///|
/// Offsets all children's positions by the given amount.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#offsetChildren(int)>
pub fn OrientationHelper::offset_children(
  self : OrientationHelper,
  amount : Int32,
) -> Unit {
  m_orientation_helper__offset_children.invoke_void_i32(self.0, amount)
}

///|
let m_orientation_helper__on_layout_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"onLayoutComplete", b"()V",
  false,
)

///|
/// Call this method after onLayout method is complete if state is NOT pre-layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#onLayoutComplete()>
pub fn OrientationHelper::on_layout_complete(self : OrientationHelper) -> Unit {
  m_orientation_helper__on_layout_complete.invoke_void_0(self.0)
}

///|
let m_orientation_helper__start_after_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getStartAfterPadding", b"()I",
  false,
)

///|
/// Returns the start position of the layout after the start padding is added.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getStartAfterPadding()>
pub fn OrientationHelper::start_after_padding(
  self : OrientationHelper,
) -> Int32 {
  let value = m_orientation_helper__start_after_padding.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__total_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getTotalSpace", b"()I", false,
)

///|
/// Returns the total space to layout.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getTotalSpace()>
pub fn OrientationHelper::total_space(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__total_space.invoke_i32_0(self.0)
  value
}

///|
let m_orientation_helper__total_space_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/OrientationHelper", b"getTotalSpaceChange", b"()I",
  false,
)

///|
/// Returns the layout space change between the previous layout pass and current layout pass.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/OrientationHelper#getTotalSpaceChange()>
pub fn OrientationHelper::total_space_change(self : OrientationHelper) -> Int32 {
  let value = m_orientation_helper__total_space_change.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OrientationHelper::cast(
  obj : T,
) -> OrientationHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
