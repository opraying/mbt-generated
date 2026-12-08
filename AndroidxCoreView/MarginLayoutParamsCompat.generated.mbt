///|
/// Helper for accessing API features in `ViewGroup.MarginLayoutParams MarginLayoutParams` in a backwards compatible way.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat>
/// java: androidx.core.view.MarginLayoutParamsCompat
pub struct MarginLayoutParamsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MarginLayoutParamsCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MarginLayoutParamsCompat with fn from_jobject(
  obj,
) {
  MarginLayoutParamsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MarginLayoutParamsCompat with fn static_class_name() {
  Some(b"androidx/core/view/MarginLayoutParamsCompat")
}

///|
pub impl Eq for MarginLayoutParamsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MarginLayoutParamsCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MarginLayoutParamsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MarginLayoutParamsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MarginLayoutParamsCompat with Eq::{equal, not_equal}

///|
pub extend MarginLayoutParamsCompat with Hash::{hash_combine, hash}

///|
pub extend MarginLayoutParamsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for MarginLayoutParamsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MarginLayoutParamsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MarginLayoutParamsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMarginLayoutParamsCompat {
  fn as_margin_layout_params_compat(Self) -> MarginLayoutParamsCompat
}

///|
pub impl IsMarginLayoutParamsCompat for MarginLayoutParamsCompat with fn as_margin_layout_params_compat(
  self,
) {
  self
}

///|
pub extend MarginLayoutParamsCompat with IsMarginLayoutParamsCompat::{
  as_margin_layout_params_compat,
}

///|
pub impl @JavaLang.IsObject for MarginLayoutParamsCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MarginLayoutParamsCompat with @JavaLang.IsObject::{as_object}

///|
let m_margin_layout_params_compat__get_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"getLayoutDirection", b"(Landroid/view/ViewGroup$MarginLayoutParams;)I",
  true,
)

///|
/// Returns the layout direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#getLayoutDirection(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::get_layout_direction(
  lp : T,
) -> Int32 {
  let value = m_margin_layout_params_compat__get_layout_direction.invoke_static_i32_obj(
    lp.as_view_group_margin_layout_params().as_jobject(),
  )
  value
}

///|
let m_margin_layout_params_compat__get_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"getMarginEnd", b"(Landroid/view/ViewGroup$MarginLayoutParams;)I",
  true,
)

///|
/// Get the relative ending margin that was set.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#getMarginEnd(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::get_margin_end(
  lp : T,
) -> Int32 {
  let value = m_margin_layout_params_compat__get_margin_end.invoke_static_i32_obj(
    lp.as_view_group_margin_layout_params().as_jobject(),
  )
  value
}

///|
let m_margin_layout_params_compat__get_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"getMarginStart", b"(Landroid/view/ViewGroup$MarginLayoutParams;)I",
  true,
)

///|
/// Get the relative starting margin that was set.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#getMarginStart(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::get_margin_start(
  lp : T,
) -> Int32 {
  let value = m_margin_layout_params_compat__get_margin_start.invoke_static_i32_obj(
    lp.as_view_group_margin_layout_params().as_jobject(),
  )
  value
}

///|
let m_margin_layout_params_compat__is_margin_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"isMarginRelative", b"(Landroid/view/ViewGroup$MarginLayoutParams;)Z",
  true,
)

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#isMarginRelative(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::is_margin_relative(
  lp : T,
) -> Bool {
  let value = m_margin_layout_params_compat__is_margin_relative.invoke_static_bool_obj(
    lp.as_view_group_margin_layout_params().as_jobject(),
  )
  value
}

///|
let m_margin_layout_params_compat__resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"resolveLayoutDirection", b"(Landroid/view/ViewGroup$MarginLayoutParams;I)V",
  true,
)

///|
/// This will be called by `View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#resolveLayoutDirection(android.view.ViewGroup.MarginLayoutParams,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::resolve_layout_direction(
  lp : T,
  layout_direction : Int32,
) -> Unit {
  let args = m_margin_layout_params_compat__resolve_layout_direction.borrow_args(
    2,
  )
  let held0 = lp.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout_direction)
  m_margin_layout_params_compat__resolve_layout_direction.invoke_static_void(
    args,
  )
  m_margin_layout_params_compat__resolve_layout_direction.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_margin_layout_params_compat__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"setLayoutDirection", b"(Landroid/view/ViewGroup$MarginLayoutParams;I)V",
  true,
)

///|
/// Set the layout direction.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#setLayoutDirection(android.view.ViewGroup.MarginLayoutParams,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::set_layout_direction(
  lp : T,
  layout_direction : Int32,
) -> Unit {
  let args = m_margin_layout_params_compat__set_layout_direction.borrow_args(2)
  let held0 = lp.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, layout_direction)
  m_margin_layout_params_compat__set_layout_direction.invoke_static_void(args)
  m_margin_layout_params_compat__set_layout_direction.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_margin_layout_params_compat__set_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"setMarginEnd", b"(Landroid/view/ViewGroup$MarginLayoutParams;I)V",
  true,
)

///|
/// Set the relative end margin.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#setMarginEnd(android.view.ViewGroup.MarginLayoutParams,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::set_margin_end(
  lp : T,
  margin_end : Int32,
) -> Unit {
  let args = m_margin_layout_params_compat__set_margin_end.borrow_args(2)
  let held0 = lp.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, margin_end)
  m_margin_layout_params_compat__set_margin_end.invoke_static_void(args)
  m_margin_layout_params_compat__set_margin_end.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_margin_layout_params_compat__set_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MarginLayoutParamsCompat", b"setMarginStart", b"(Landroid/view/ViewGroup$MarginLayoutParams;I)V",
  true,
)

///|
/// Set the relative start margin.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MarginLayoutParamsCompat#setMarginStart(android.view.ViewGroup.MarginLayoutParams,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MarginLayoutParamsCompat::set_margin_start(
  lp : T,
  margin_start : Int32,
) -> Unit {
  let args = m_margin_layout_params_compat__set_margin_start.borrow_args(2)
  let held0 = lp.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, margin_start)
  m_margin_layout_params_compat__set_margin_start.invoke_static_void(args)
  m_margin_layout_params_compat__set_margin_start.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MarginLayoutParamsCompat::cast(
  obj : T,
) -> MarginLayoutParamsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
