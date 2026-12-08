///|
/// LayoutParams used by StaggeredGridLayoutManager.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams>
/// java: androidx.recyclerview.widget.StaggeredGridLayoutManager$LayoutParams
pub struct StaggeredGridLayoutManager_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_LayoutParams with fn from_jobject(
  obj,
) {
  StaggeredGridLayoutManager_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaggeredGridLayoutManager_LayoutParams with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams")
}

///|
pub impl Eq for StaggeredGridLayoutManager_LayoutParams with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for StaggeredGridLayoutManager_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaggeredGridLayoutManager_LayoutParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with Eq::{equal, not_equal}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with Hash::{
  hash_combine,
  hash,
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for StaggeredGridLayoutManager_LayoutParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "StaggeredGridLayoutManager_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaggeredGridLayoutManager_LayoutParams {
  fn as_staggered_grid_layout_manager_layout_params(Self) -> StaggeredGridLayoutManager_LayoutParams
}

///|
pub impl IsStaggeredGridLayoutManager_LayoutParams for StaggeredGridLayoutManager_LayoutParams with fn as_staggered_grid_layout_manager_layout_params(
  self,
) {
  self
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with IsStaggeredGridLayoutManager_LayoutParams::{
  as_staggered_grid_layout_manager_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for StaggeredGridLayoutManager_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for StaggeredGridLayoutManager_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl IsRecyclerView_LayoutParams for StaggeredGridLayoutManager_LayoutParams with fn as_recycler_view_layout_params(
  self,
) {
  RecyclerView_LayoutParams::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with IsRecyclerView_LayoutParams::{
  as_recycler_view_layout_params,
}

///|
pub impl @JavaLang.IsObject for StaggeredGridLayoutManager_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaggeredGridLayoutManager_LayoutParams with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#INVALID_SPAN_ID>
pub const StaggeredGridLayoutManager_LayoutParams_INVALID_SPAN_ID : Int32 = -1

///|
let m_staggered_grid_layout_manager_layout_params__is_full_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"isFullSpan",
  b"()Z", false,
)

///|
/// Returns whether this View occupies all available spans or just one.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#isFullSpan()>
pub fn StaggeredGridLayoutManager_LayoutParams::is_full_span(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  let value = m_staggered_grid_layout_manager_layout_params__is_full_span.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_staggered_grid_layout_manager_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] StaggeredGridLayoutManager_LayoutParams::new(
  source : T,
) -> StaggeredGridLayoutManager_LayoutParams {
  let made = m_staggered_grid_layout_manager_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => StaggeredGridLayoutManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] StaggeredGridLayoutManager_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> StaggeredGridLayoutManager_LayoutParams {
  let args = m_staggered_grid_layout_manager_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_staggered_grid_layout_manager_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_staggered_grid_layout_manager_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => StaggeredGridLayoutManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"<init>",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#LayoutParams(int,%20int)>
pub fn StaggeredGridLayoutManager_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> StaggeredGridLayoutManager_LayoutParams {
  let args = m_staggered_grid_layout_manager_layout_params__new_int_int.borrow_args(
    2,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_staggered_grid_layout_manager_layout_params__new_int_int.invoke_new(
    args,
  )
  m_staggered_grid_layout_manager_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => StaggeredGridLayoutManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"<init>",
  b"(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#LayoutParams(androidx.recyclerview.widget.RecyclerView.LayoutParams)>
pub fn[T : IsRecyclerView_LayoutParams] StaggeredGridLayoutManager_LayoutParams::new_layout_params(
  source : T,
) -> StaggeredGridLayoutManager_LayoutParams {
  let made = m_staggered_grid_layout_manager_layout_params__new_layout_params.invoke_new_obj(
    source.as_recycler_view_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => StaggeredGridLayoutManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$MarginLayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] StaggeredGridLayoutManager_LayoutParams::new_margin_layout_params(
  source : T,
) -> StaggeredGridLayoutManager_LayoutParams {
  let made = m_staggered_grid_layout_manager_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => StaggeredGridLayoutManager_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaggeredGridLayoutManager_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_staggered_grid_layout_manager_layout_params__set_full_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"setFullSpan",
  b"(Z)V", false,
)

///|
/// When set to true, the item will layout using all span area.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#setFullSpan(boolean)>
pub fn StaggeredGridLayoutManager_LayoutParams::set_full_span(
  self : StaggeredGridLayoutManager_LayoutParams,
  full_span : Bool,
) -> Unit {
  m_staggered_grid_layout_manager_layout_params__set_full_span.invoke_void_bool(
    self.0,
    full_span,
  )
}

///|
let m_staggered_grid_layout_manager_layout_params__span_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams", b"getSpanIndex",
  b"()I", false,
)

///|
/// Returns the Span index to which this View is assigned.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/StaggeredGridLayoutManager.LayoutParams#getSpanIndex()>
pub fn StaggeredGridLayoutManager_LayoutParams::span_index(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  let value = m_staggered_grid_layout_manager_layout_params__span_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StaggeredGridLayoutManager_LayoutParams::cast(
  obj : T,
) -> StaggeredGridLayoutManager_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns true if the view this LayoutParams is attached to needs to have its content updated from the corresponding adapter.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#viewNeedsUpdate()>
pub fn StaggeredGridLayoutManager_LayoutParams::view_needs_update(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  self.as_recycler_view_layout_params().view_needs_update()
}

///|
/// Returns true if the view this LayoutParams is attached to is now representing potentially invalid data.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#isViewInvalid()>
pub fn StaggeredGridLayoutManager_LayoutParams::is_view_invalid(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  self.as_recycler_view_layout_params().is_view_invalid()
}

///|
/// Returns true if the adapter data item corresponding to the view this LayoutParams is attached to has been removed from the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#isItemRemoved()>
pub fn StaggeredGridLayoutManager_LayoutParams::is_item_removed(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  self.as_recycler_view_layout_params().is_item_removed()
}

///|
/// Returns true if the adapter data item corresponding to the view this LayoutParams is attached to has been changed in the data set.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#isItemChanged()>
pub fn StaggeredGridLayoutManager_LayoutParams::is_item_changed(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  self.as_recycler_view_layout_params().is_item_changed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#getViewPosition()>
pub fn StaggeredGridLayoutManager_LayoutParams::view_position(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_recycler_view_layout_params().view_position()
}

///|
/// Returns the adapter position that the view this LayoutParams is attached to corresponds to as of latest layout calculation.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#getViewLayoutPosition()>
pub fn StaggeredGridLayoutManager_LayoutParams::view_layout_position(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_recycler_view_layout_params().view_layout_position()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#getViewAdapterPosition()>
pub fn StaggeredGridLayoutManager_LayoutParams::view_adapter_position(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_recycler_view_layout_params().view_adapter_position()
}

///|
/// Returns the up-to-date adapter position that the view this LayoutParams is attached to corresponds to in the `RecyclerView`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#getAbsoluteAdapterPosition()>
pub fn StaggeredGridLayoutManager_LayoutParams::absolute_adapter_position(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_recycler_view_layout_params().absolute_adapter_position()
}

///|
/// Returns the up-to-date adapter position that the view this LayoutParams is attached to corresponds to with respect to the `Adapter` that bound this View.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.LayoutParams#getBindingAdapterPosition()>
pub fn StaggeredGridLayoutManager_LayoutParams::binding_adapter_position(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_recycler_view_layout_params().binding_adapter_position()
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn StaggeredGridLayoutManager_LayoutParams::set_margins(
  self : StaggeredGridLayoutManager_LayoutParams,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_margins(left, top, right, bottom)
}

///|
/// Sets the relative start margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginStart(int)>
pub fn StaggeredGridLayoutManager_LayoutParams::set_margin_start(
  self : StaggeredGridLayoutManager_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn StaggeredGridLayoutManager_LayoutParams::margin_start(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn StaggeredGridLayoutManager_LayoutParams::set_margin_end(
  self : StaggeredGridLayoutManager_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn StaggeredGridLayoutManager_LayoutParams::margin_end(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn StaggeredGridLayoutManager_LayoutParams::is_margin_relative(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn StaggeredGridLayoutManager_LayoutParams::set_layout_direction(
  self : StaggeredGridLayoutManager_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn StaggeredGridLayoutManager_LayoutParams::layout_direction(
  self : StaggeredGridLayoutManager_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn StaggeredGridLayoutManager_LayoutParams::resolve_layout_direction(
  self : StaggeredGridLayoutManager_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] StaggeredGridLayoutManager_LayoutParams::set_base_attributes(
  self : StaggeredGridLayoutManager_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
