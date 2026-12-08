///|
/// Layout parameters for a widget added to an arc.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams>
/// java: androidx.wear.widget.ArcLayout$LayoutParams
pub struct ArcLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams with fn from_jobject(
  obj,
) {
  ArcLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/wear/widget/ArcLayout$LayoutParams")
}

///|
pub impl Eq for ArcLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArcLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArcLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArcLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArcLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend ArcLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend ArcLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ArcLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArcLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArcLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsArcLayout_LayoutParams {
  fn as_arc_layout_layout_params(Self) -> ArcLayout_LayoutParams
}

///|
pub impl IsArcLayout_LayoutParams for ArcLayout_LayoutParams with fn as_arc_layout_layout_params(
  self,
) {
  self
}

///|
pub extend ArcLayout_LayoutParams with IsArcLayout_LayoutParams::{
  as_arc_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for ArcLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend ArcLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for ArcLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend ArcLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for ArcLayout_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArcLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#VERTICAL_ALIGN_CENTER>
pub const ArcLayout_LayoutParams_VERTICAL_ALIGN_CENTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#VERTICAL_ALIGN_INNER>
pub const ArcLayout_LayoutParams_VERTICAL_ALIGN_INNER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#VERTICAL_ALIGN_OUTER>
pub const ArcLayout_LayoutParams_VERTICAL_ALIGN_OUTER : Int32 = 0

///|
let m_arc_layout_layout_params__is_rotated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"isRotated", b"()Z", false,
)

///|
/// Gets whether the widget shall be rotated by the ArcLayout container corresponding to its layout position angle
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#isRotated()>
pub fn ArcLayout_LayoutParams::is_rotated(
  self : ArcLayout_LayoutParams,
) -> Bool {
  let value = m_arc_layout_layout_params__is_rotated.invoke_bool_0(self.0)
  value
}

///|
let m_arc_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Copy constructor
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ArcLayout_LayoutParams::new(
  source : T,
) -> ArcLayout_LayoutParams {
  let made = m_arc_layout_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ArcLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArcLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_arc_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ArcLayout_LayoutParams::new_context_attribute_set(
  context : T0,
  attrs : T1?,
) -> ArcLayout_LayoutParams {
  let args = m_arc_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_arc_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_arc_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ArcLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArcLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_arc_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Creates a new set of layout parameters with specified width and height
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn ArcLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> ArcLayout_LayoutParams {
  let args = m_arc_layout_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_arc_layout_layout_params__new_int_int.invoke_new(args)
  m_arc_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => ArcLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArcLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_arc_layout_layout_params__set_rotated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"setRotated", b"(Z)V", false,
)

///|
/// Sets whether the widget shall be rotated by the ArcLayout container corresponding to its layout position angle
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#setRotated(boolean)>
pub fn ArcLayout_LayoutParams::set_rotated(
  self : ArcLayout_LayoutParams,
  rotated : Bool,
) -> Unit {
  m_arc_layout_layout_params__set_rotated.invoke_void_bool(self.0, rotated)
}

///|
let m_arc_layout_layout_params__set_vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"setVerticalAlignment", b"(I)V",
  false,
)

///|
/// Sets how the widget is positioned vertically in the ArcLayout.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#setVerticalAlignment(int)>
pub fn ArcLayout_LayoutParams::set_vertical_alignment(
  self : ArcLayout_LayoutParams,
  vertical_alignment : Int32,
) -> Unit {
  m_arc_layout_layout_params__set_vertical_alignment.invoke_void_i32(
    self.0,
    vertical_alignment,
  )
}

///|
let m_arc_layout_layout_params__set_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"setWeight", b"(F)V", false,
)

///|
/// Indicates how much of the extra space in the ArcLayout will be allocated to the view associated with these LayoutParams up to the limit specified by `ArcLayout#setMaxAngleDegrees`.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#setWeight(float)>
pub fn ArcLayout_LayoutParams::set_weight(
  self : ArcLayout_LayoutParams,
  weight : Float,
) -> Unit {
  m_arc_layout_layout_params__set_weight.invoke_void_f32(self.0, weight)
}

///|
let m_arc_layout_layout_params__vertical_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"getVerticalAlignment", b"()I",
  false,
)

///|
/// Gets how the widget is positioned vertically in the ArcLayout.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#getVerticalAlignment()>
pub fn ArcLayout_LayoutParams::vertical_alignment(
  self : ArcLayout_LayoutParams,
) -> Int32 {
  let value = m_arc_layout_layout_params__vertical_alignment.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_arc_layout_layout_params__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$LayoutParams", b"getWeight", b"()F", false,
)

///|
/// Returns the weight used for computing expansion.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.LayoutParams#getWeight()>
pub fn ArcLayout_LayoutParams::weight(self : ArcLayout_LayoutParams) -> Float {
  let value = m_arc_layout_layout_params__weight.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ArcLayout_LayoutParams::cast(
  obj : T,
) -> ArcLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ArcLayout_LayoutParams::set_margins(
  self : ArcLayout_LayoutParams,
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
pub fn ArcLayout_LayoutParams::set_margin_start(
  self : ArcLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ArcLayout_LayoutParams::margin_start(
  self : ArcLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ArcLayout_LayoutParams::set_margin_end(
  self : ArcLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ArcLayout_LayoutParams::margin_end(
  self : ArcLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ArcLayout_LayoutParams::is_margin_relative(
  self : ArcLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ArcLayout_LayoutParams::set_layout_direction(
  self : ArcLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ArcLayout_LayoutParams::layout_direction(
  self : ArcLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn ArcLayout_LayoutParams::resolve_layout_direction(
  self : ArcLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ArcLayout_LayoutParams::set_base_attributes(
  self : ArcLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
