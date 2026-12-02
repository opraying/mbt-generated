/// Per-child layout information associated with action bar custom views.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams>
/// java: androidx.appcompat.app.ActionBar$LayoutParams
pub struct ActionBar_LayoutParams(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActionBar_LayoutParams with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActionBar_LayoutParams with from_jobject(obj) {
  ActionBar_LayoutParams(obj)
}

pub impl @JniRuntime.JavaObject for ActionBar_LayoutParams with static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$LayoutParams")
}

pub impl Eq for ActionBar_LayoutParams with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActionBar_LayoutParams with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActionBar_LayoutParams with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActionBar_LayoutParams with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActionBar_LayoutParams with Eq::{equal, not_equal}

pub extend ActionBar_LayoutParams with Hash::{hash_combine, hash}

pub extend ActionBar_LayoutParams with Show::{output, to_string}

pub impl @debug.Debug for ActionBar_LayoutParams with to_repr(self) {
  @debug.Repr::opaque_("ActionBar_LayoutParams", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActionBar_LayoutParams with @debug.Debug::{to_repr}

pub(open) trait IsActionBar_LayoutParams {
  as_action_bar_layout_params(Self) -> ActionBar_LayoutParams
}

pub impl IsActionBar_LayoutParams for ActionBar_LayoutParams with as_action_bar_layout_params(self) {
  self
}

pub extend ActionBar_LayoutParams with IsActionBar_LayoutParams::{as_action_bar_layout_params}

pub impl @AndroidView.IsViewGroup_LayoutParams for ActionBar_LayoutParams with as_view_group_layout_params(self) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

pub extend ActionBar_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{as_view_group_layout_params}

pub impl @AndroidView.IsViewGroup_MarginLayoutParams for ActionBar_LayoutParams with as_view_group_margin_layout_params(self) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

pub extend ActionBar_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{as_view_group_margin_layout_params}

pub impl @JavaLang.IsObject for ActionBar_LayoutParams with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ActionBar_LayoutParams with @JavaLang.IsObject::{as_object}

let f_action_bar_layout_params__gravity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"gravity", b"I", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#gravity>
pub fn ActionBar_LayoutParams::get_gravity(self : ActionBar_LayoutParams) -> Int {
  f_action_bar_layout_params__gravity.get_i32(self.0)
}

pub fn ActionBar_LayoutParams::set_gravity(self : ActionBar_LayoutParams, value : Int) -> Unit {
  f_action_bar_layout_params__gravity.set_i32(self.0, value)
}

let m_action_bar_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ActionBar_LayoutParams::new(source : T) -> ActionBar_LayoutParams {
  let made = m_action_bar_layout_params__new.invoke_new_obj(source.as_view_group_layout_params().as_jobject())
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_action_bar_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ActionBar_LayoutParams::new_context_attribute_set(c : T0, attrs : T1) -> ActionBar_LayoutParams {
  let args = m_action_bar_layout_params__new_context_attribute_set.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_action_bar_layout_params__new_context_attribute_set.invoke_new(args)
  m_action_bar_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_action_bar_layout_params__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(I)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(int)>
pub fn ActionBar_LayoutParams::new_int(gravity : Int) -> ActionBar_LayoutParams {
  let made = m_action_bar_layout_params__new_int.invoke_new_i32(gravity)
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_action_bar_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(II)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(int,%20int)>
pub fn ActionBar_LayoutParams::new_int_int(width : Int, height : Int) -> ActionBar_LayoutParams {
  let args = m_action_bar_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_action_bar_layout_params__new_int_int.invoke_new(args)
  m_action_bar_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_action_bar_layout_params__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(III)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(int,%20int,%20int)>
pub fn ActionBar_LayoutParams::new_int_int_int(width : Int, height : Int, gravity : Int) -> ActionBar_LayoutParams {
  let args = m_action_bar_layout_params__new_int_int_int.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, gravity)
  let made = m_action_bar_layout_params__new_int_int_int.invoke_new(args)
  m_action_bar_layout_params__new_int_int_int.release_args()
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_action_bar_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/ActionBar$LayoutParams", b"<init>", b"(Landroidx/appcompat/app/ActionBar$LayoutParams;)V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.LayoutParams#LayoutParams(androidx.appcompat.app.ActionBar.LayoutParams)>
pub fn[T : IsActionBar_LayoutParams] ActionBar_LayoutParams::new_layout_params(source : T) -> ActionBar_LayoutParams {
  let made = m_action_bar_layout_params__new_layout_params.invoke_new_obj(source.as_action_bar_layout_params().as_jobject())
  match made {
    Some(obj) => ActionBar_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] ActionBar_LayoutParams::cast(obj : T) -> ActionBar_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ActionBar_LayoutParams::set_margins(self : ActionBar_LayoutParams, left : Int, top : Int, right : Int, bottom : Int) -> Unit {
  self.as_view_group_margin_layout_params().set_margins(left, top, right, bottom)
}

/// Sets the relative start margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginStart(int)>
pub fn ActionBar_LayoutParams::set_margin_start(self : ActionBar_LayoutParams, start : Int) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ActionBar_LayoutParams::margin_start(self : ActionBar_LayoutParams) -> Int {
  self.as_view_group_margin_layout_params().margin_start()
}

/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ActionBar_LayoutParams::set_margin_end(self : ActionBar_LayoutParams, end : Int) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ActionBar_LayoutParams::margin_end(self : ActionBar_LayoutParams) -> Int {
  self.as_view_group_margin_layout_params().margin_end()
}

/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ActionBar_LayoutParams::is_margin_relative(self : ActionBar_LayoutParams) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ActionBar_LayoutParams::set_layout_direction(self : ActionBar_LayoutParams, layout_direction : Int) -> Unit {
  self.as_view_group_margin_layout_params().set_layout_direction(layout_direction)
}

/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ActionBar_LayoutParams::layout_direction(self : ActionBar_LayoutParams) -> Int {
  self.as_view_group_margin_layout_params().layout_direction()
}

/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn ActionBar_LayoutParams::resolve_layout_direction(self : ActionBar_LayoutParams, layout_direction : Int) -> Unit {
  self.as_view_group_margin_layout_params().resolve_layout_direction(layout_direction)
}

/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ActionBar_LayoutParams::set_base_attributes(self : ActionBar_LayoutParams, a : T, width_attr : Int, height_attr : Int) -> Unit {
  self.as_view_group_layout_params().set_base_attributes(a, width_attr, height_attr)
}

