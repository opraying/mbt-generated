///|
/// Layout information for child views of Toolbars.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams>
/// java: androidx.appcompat.widget.Toolbar$LayoutParams
pub struct Toolbar_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Toolbar_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Toolbar_LayoutParams with fn from_jobject(
  obj,
) {
  Toolbar_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for Toolbar_LayoutParams with fn static_class_name() {
  Some(b"androidx/appcompat/widget/Toolbar$LayoutParams")
}

///|
pub impl Eq for Toolbar_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Toolbar_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Toolbar_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Toolbar_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Toolbar_LayoutParams with Eq::{equal, not_equal}

///|
pub extend Toolbar_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend Toolbar_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for Toolbar_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Toolbar_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Toolbar_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsToolbar_LayoutParams {
  fn as_toolbar_layout_params(Self) -> Toolbar_LayoutParams
}

///|
pub impl IsToolbar_LayoutParams for Toolbar_LayoutParams with fn as_toolbar_layout_params(
  self,
) {
  self
}

///|
pub extend Toolbar_LayoutParams with IsToolbar_LayoutParams::{
  as_toolbar_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for Toolbar_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend Toolbar_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for Toolbar_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend Toolbar_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub fn Toolbar_LayoutParams::as_action_bar_layout_params(
  self : Toolbar_LayoutParams,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsObject for Toolbar_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Toolbar_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let m_toolbar_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] Toolbar_LayoutParams::new(
  source : T,
) -> Toolbar_LayoutParams {
  let made = m_toolbar_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Toolbar_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> Toolbar_LayoutParams {
  let args = m_toolbar_layout_params__new_context_attribute_set.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_toolbar_layout_params__new_context_attribute_set.invoke_new(args)
  m_toolbar_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(int)>
pub fn Toolbar_LayoutParams::new_int(gravity : Int32) -> Toolbar_LayoutParams {
  let made = m_toolbar_layout_params__new_int.invoke_new_i32(gravity)
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(int,%20int)>
pub fn Toolbar_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> Toolbar_LayoutParams {
  let args = m_toolbar_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_toolbar_layout_params__new_int_int.invoke_new(args)
  m_toolbar_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(int,%20int,%20int)>
pub fn Toolbar_LayoutParams::new_int_int_int(
  width : Int32,
  height : Int32,
  gravity : Int32,
) -> Toolbar_LayoutParams {
  let args = m_toolbar_layout_params__new_int_int_int.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, gravity)
  let made = m_toolbar_layout_params__new_int_int_int.invoke_new(args)
  m_toolbar_layout_params__new_int_int_int.release_args()
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(Landroidx/appcompat/app/ActionBar$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(androidx.appcompat.app.ActionBar.LayoutParams)>
pub fn Toolbar_LayoutParams::new_layout_params(
  source : @JniRuntime.JObject,
) -> Toolbar_LayoutParams {
  let made = m_toolbar_layout_params__new_layout_params.invoke_new_obj(
    source.as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(Landroidx/appcompat/widget/Toolbar$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(androidx.appcompat.widget.Toolbar.LayoutParams)>
pub fn[T : IsToolbar_LayoutParams] Toolbar_LayoutParams::new_layout_params_void(
  source : T,
) -> Toolbar_LayoutParams {
  let made = m_toolbar_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_toolbar_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_toolbar_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/Toolbar$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/Toolbar.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] Toolbar_LayoutParams::new_margin_layout_params(
  source : T,
) -> Toolbar_LayoutParams {
  let made = m_toolbar_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => Toolbar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Toolbar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Toolbar_LayoutParams::cast(
  obj : T,
) -> Toolbar_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn Toolbar_LayoutParams::set_margins(
  self : Toolbar_LayoutParams,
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
pub fn Toolbar_LayoutParams::set_margin_start(
  self : Toolbar_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn Toolbar_LayoutParams::margin_start(self : Toolbar_LayoutParams) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn Toolbar_LayoutParams::set_margin_end(
  self : Toolbar_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn Toolbar_LayoutParams::margin_end(self : Toolbar_LayoutParams) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn Toolbar_LayoutParams::is_margin_relative(
  self : Toolbar_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn Toolbar_LayoutParams::set_layout_direction(
  self : Toolbar_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn Toolbar_LayoutParams::layout_direction(
  self : Toolbar_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn Toolbar_LayoutParams::resolve_layout_direction(
  self : Toolbar_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] Toolbar_LayoutParams::set_base_attributes(
  self : Toolbar_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
