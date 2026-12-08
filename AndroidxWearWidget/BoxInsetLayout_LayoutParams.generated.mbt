///|
/// Per-child layout information for layouts that support margins, gravity and boxedEdges.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams>
/// java: androidx.wear.widget.BoxInsetLayout$LayoutParams
pub struct BoxInsetLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams with fn from_jobject(
  obj,
) {
  BoxInsetLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoxInsetLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/wear/widget/BoxInsetLayout$LayoutParams")
}

///|
pub impl Eq for BoxInsetLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BoxInsetLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoxInsetLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoxInsetLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoxInsetLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend BoxInsetLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend BoxInsetLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for BoxInsetLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BoxInsetLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BoxInsetLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoxInsetLayout_LayoutParams {
  fn as_box_inset_layout_layout_params(Self) -> BoxInsetLayout_LayoutParams
}

///|
pub impl IsBoxInsetLayout_LayoutParams for BoxInsetLayout_LayoutParams with fn as_box_inset_layout_layout_params(
  self,
) {
  self
}

///|
pub extend BoxInsetLayout_LayoutParams with IsBoxInsetLayout_LayoutParams::{
  as_box_inset_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for BoxInsetLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for BoxInsetLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @AndroidWidget.IsFrameLayout_LayoutParams for BoxInsetLayout_LayoutParams with fn as_frame_layout_layout_params(
  self,
) {
  @AndroidWidget.FrameLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams with @AndroidWidget.IsFrameLayout_LayoutParams::{
  as_frame_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for BoxInsetLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BoxInsetLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_ALL>
pub const BoxInsetLayout_LayoutParams_BOX_ALL : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_BOTTOM>
pub const BoxInsetLayout_LayoutParams_BOX_BOTTOM : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_LEFT>
pub const BoxInsetLayout_LayoutParams_BOX_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_NONE>
pub const BoxInsetLayout_LayoutParams_BOX_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_RIGHT>
pub const BoxInsetLayout_LayoutParams_BOX_RIGHT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#BOX_TOP>
pub const BoxInsetLayout_LayoutParams_BOX_TOP : Int32 = 2

///|
let f_box_inset_layout_layout_params__boxed_edges : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"boxedEdges", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#boxedEdges>
pub fn BoxInsetLayout_LayoutParams::get_boxed_edges(
  self : BoxInsetLayout_LayoutParams,
) -> Int32 {
  f_box_inset_layout_layout_params__boxed_edges.get_i32(self.0)
}

///|
pub fn BoxInsetLayout_LayoutParams::set_boxed_edges(
  self : BoxInsetLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_box_inset_layout_layout_params__boxed_edges.set_i32(self.0, value)
}

///|
let m_box_inset_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width and height of the source.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] BoxInsetLayout_LayoutParams::new(
  source : T,
) -> BoxInsetLayout_LayoutParams {
  let made = m_box_inset_layout_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] BoxInsetLayout_LayoutParams::new_context_attribute_set(
  context : T0,
  attrs : T1?,
) -> BoxInsetLayout_LayoutParams {
  let args = m_box_inset_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_box_inset_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_box_inset_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width and height.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn BoxInsetLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> BoxInsetLayout_LayoutParams {
  let args = m_box_inset_layout_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_box_inset_layout_layout_params__new_int_int.invoke_new(args)
  m_box_inset_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(III)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width, height and gravity.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(int,%20int,%20int)>
pub fn BoxInsetLayout_LayoutParams::new_int_int_int(
  width : Int32,
  height : Int32,
  gravity : Int32,
) -> BoxInsetLayout_LayoutParams {
  let args = m_box_inset_layout_layout_params__new_int_int_int.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, gravity)
  let made = m_box_inset_layout_layout_params__new_int_int_int.invoke_new(args)
  m_box_inset_layout_layout_params__new_int_int_int.release_args()
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(IIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(int,%20int,%20int,%20int)>
pub fn BoxInsetLayout_LayoutParams::new_int_int_int_int(
  width : Int32,
  height : Int32,
  gravity : Int32,
  boxed : Int32,
) -> BoxInsetLayout_LayoutParams {
  let args = m_box_inset_layout_layout_params__new_int_int_int_int.borrow_args(
    4,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, gravity)
  args.set_i32(3, boxed)
  let made = m_box_inset_layout_layout_params__new_int_int_int_int.invoke_new(
    args,
  )
  m_box_inset_layout_layout_params__new_int_int_int_int.release_args()
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(Landroid/widget/FrameLayout$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height, margin values, and gravity of the source.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(android.widget.FrameLayout.LayoutParams)>
pub fn[T : @AndroidWidget.IsFrameLayout_LayoutParams] BoxInsetLayout_LayoutParams::new_layout_params(
  source : T,
) -> BoxInsetLayout_LayoutParams {
  let made = m_box_inset_layout_layout_params__new_layout_params.invoke_new_obj(
    source.as_frame_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(Landroidx/wear/widget/BoxInsetLayout$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height, margin values, boxedEdges and gravity of the source.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(androidx.wear.widget.BoxInsetLayout.LayoutParams)>
pub fn[T : IsBoxInsetLayout_LayoutParams] BoxInsetLayout_LayoutParams::new_layout_params_void(
  source : T,
) -> BoxInsetLayout_LayoutParams {
  let made = m_box_inset_layout_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_box_inset_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_box_inset_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/BoxInsetLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height and margin values.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/BoxInsetLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] BoxInsetLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> BoxInsetLayout_LayoutParams {
  let made = m_box_inset_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => BoxInsetLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoxInsetLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BoxInsetLayout_LayoutParams::cast(
  obj : T,
) -> BoxInsetLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn BoxInsetLayout_LayoutParams::set_margins(
  self : BoxInsetLayout_LayoutParams,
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
pub fn BoxInsetLayout_LayoutParams::set_margin_start(
  self : BoxInsetLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn BoxInsetLayout_LayoutParams::margin_start(
  self : BoxInsetLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn BoxInsetLayout_LayoutParams::set_margin_end(
  self : BoxInsetLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn BoxInsetLayout_LayoutParams::margin_end(
  self : BoxInsetLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn BoxInsetLayout_LayoutParams::is_margin_relative(
  self : BoxInsetLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn BoxInsetLayout_LayoutParams::set_layout_direction(
  self : BoxInsetLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn BoxInsetLayout_LayoutParams::layout_direction(
  self : BoxInsetLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn BoxInsetLayout_LayoutParams::resolve_layout_direction(
  self : BoxInsetLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] BoxInsetLayout_LayoutParams::set_base_attributes(
  self : BoxInsetLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
