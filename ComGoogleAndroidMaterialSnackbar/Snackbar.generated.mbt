///|
/// Snackbars provide lightweight feedback about an operation.
/// signature: Lcom/google/android/material/snackbar/BaseTransientBottomBar<Lcom/google/android/material/snackbar/Snackbar;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar>
/// java: com.google.android.material.snackbar.Snackbar
pub struct Snackbar(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Snackbar with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Snackbar with fn from_jobject(obj) {
  Snackbar(obj)
}

///|
pub impl @JniRuntime.JavaObject for Snackbar with fn static_class_name() {
  Some(b"com/google/android/material/snackbar/Snackbar")
}

///|
pub impl Eq for Snackbar with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Snackbar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Snackbar with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Snackbar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Snackbar with Eq::{equal, not_equal}

///|
pub extend Snackbar with Hash::{hash_combine, hash}

///|
pub extend Snackbar with Show::{output, to_string}

///|
pub impl @debug.Debug for Snackbar with fn to_repr(self) {
  @debug.Repr::opaque_("Snackbar", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Snackbar with @debug.Debug::{to_repr}

///|
pub(open) trait IsSnackbar {
  fn as_snackbar(Self) -> Snackbar
}

///|
pub impl IsSnackbar for Snackbar with fn as_snackbar(self) {
  self
}

///|
pub extend Snackbar with IsSnackbar::{as_snackbar}

///|
pub impl IsBaseTransientBottomBar for Snackbar with fn as_base_transient_bottom_bar(
  self,
) {
  BaseTransientBottomBar::from_jobject(self.0)
}

///|
pub extend Snackbar with IsBaseTransientBottomBar::{
  as_base_transient_bottom_bar,
}

///|
pub impl @JavaLang.IsObject for Snackbar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Snackbar with @JavaLang.IsObject::{as_object}

///|
let m_snackbar__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"dismiss", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#dismiss()>
pub fn Snackbar::dismiss(self : Snackbar) -> Unit {
  m_snackbar__dismiss.invoke_void_0(self.0)
}

///|
let m_snackbar__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"getDuration", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#getDuration()>
pub fn Snackbar::duration(self : Snackbar) -> Int32 {
  let value = m_snackbar__duration.invoke_i32_0(self.0)
  value
}

///|
let m_snackbar__has_snackbar_button_style_attr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"hasSnackbarButtonStyleAttr",
  b"(Landroid/content/Context;)Z", true,
)

///|
/// `Snackbar`s should still work with AppCompat themes, which don't specify a snackbarButtonStyle}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#hasSnackbarButtonStyleAttr(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Snackbar::has_snackbar_button_style_attr(
  context : T,
) -> Bool {
  let value = m_snackbar__has_snackbar_button_style_attr.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_snackbar__is_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"isShown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#isShown()>
pub fn Snackbar::is_shown(self : Snackbar) -> Bool {
  let value = m_snackbar__is_shown.invoke_bool_0(self.0)
  value
}

///|
let m_snackbar__make : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"make", b"(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;",
  true,
)

///|
/// Make a Snackbar to display a message
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#make(android.view.View,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.ToCharSequence] Snackbar::make(
  view : T0,
  text : T1,
  duration : Int32,
) -> Snackbar {
  let args = m_snackbar__make.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, duration)
  let value = m_snackbar__make.invoke_static_obj(args)
  m_snackbar__make.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__make_context_view_char_sequence_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"make", b"(Landroid/content/Context;Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;",
  true,
)

///|
/// Make a Snackbar to display a message
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#make(android.content.Context,%20android.view.View,%20java.lang.CharSequence,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsView,
  T2 : @JavaLang.ToCharSequence,
] Snackbar::make_context_view_char_sequence_int(
  context : T0,
  view : T1,
  text : T2,
  duration : Int32,
) -> Snackbar {
  let args = m_snackbar__make_context_view_char_sequence_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = text.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, duration)
  let value = m_snackbar__make_context_view_char_sequence_int.invoke_static_obj(
    args,
  )
  m_snackbar__make_context_view_char_sequence_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__make_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"make", b"(Landroid/view/View;II)Lcom/google/android/material/snackbar/Snackbar;",
  true,
)

///|
/// Make a Snackbar to display a message.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#make(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] Snackbar::make_int_int(
  view : T,
  res_id : Int32,
  duration : Int32,
) -> Snackbar {
  let args = m_snackbar__make_int_int.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  args.set_i32(2, duration)
  let value = m_snackbar__make_int_int.invoke_static_obj(args)
  m_snackbar__make_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setAction", b"(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the action to be displayed in this `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setAction(java.lang.CharSequence,%20android.view.View.OnClickListener)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView_OnClickListener] Snackbar::set_action(
  self : Snackbar,
  text : T0,
  listener : T1?,
) -> Snackbar {
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_on_click_listener().as_jobject()
  }
  let value = m_snackbar__set_action.invoke_obj_obj_obj(
    self.0,
    text.to_char_sequence(),
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_action_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setAction", b"(ILandroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the action to be displayed in this `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setAction(int,%20android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] Snackbar::set_action_int_on_click_listener(
  self : Snackbar,
  res_id : Int32,
  listener : T,
) -> Snackbar {
  let value = m_snackbar__set_action_int_on_click_listener.invoke_obj_i32_obj(
    self.0,
    res_id,
    listener.as_view_on_click_listener().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_action_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setActionTextColor", b"(Landroid/content/res/ColorStateList;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the text color of the action specified in `#setAction(CharSequence,` View.OnClickListener)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setActionTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Snackbar::set_action_text_color(
  self : Snackbar,
  colors : T,
) -> Snackbar {
  let value = m_snackbar__set_action_text_color.invoke_obj_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_action_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setActionTextColor", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the text color of the action specified in `#setAction(CharSequence,` View.OnClickListener)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setActionTextColor(int)>
pub fn Snackbar::set_action_text_color_int(
  self : Snackbar,
  color : Int32,
) -> Snackbar {
  let value = m_snackbar__set_action_text_color_int.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_background_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setBackgroundTint", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the tint color of the background Drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setBackgroundTint(int)>
pub fn Snackbar::set_background_tint(
  self : Snackbar,
  color : Int32,
) -> Snackbar {
  let value = m_snackbar__set_background_tint.invoke_obj_i32(self.0, color)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setBackgroundTintList", b"(Landroid/content/res/ColorStateList;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the tint color state list of the background Drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Snackbar::set_background_tint_list(
  self : Snackbar,
  color_state_list : T?,
) -> Snackbar {
  let held0 = match color_state_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  let value = m_snackbar__set_background_tint_list.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setBackgroundTintMode", b"(Landroid/graphics/PorterDuff$Mode;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] Snackbar::set_background_tint_mode(
  self : Snackbar,
  mode : T?,
) -> Snackbar {
  let held0 = match mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  let value = m_snackbar__set_background_tint_mode.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCallback", b"(Lcom/google/android/material/snackbar/Snackbar$Callback;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set a callback to be called when this the visibility of this `Snackbar` changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCallback(com.google.android.material.snackbar.Snackbar.Callback)>
pub fn[T : IsSnackbar_Callback] Snackbar::set_callback(
  self : Snackbar,
  callback : T?,
) -> Snackbar {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_snackbar_callback().as_jobject()
  }
  let value = m_snackbar__set_callback.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_close_icon_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCloseIconDrawable", b"(Landroid/graphics/drawable/Drawable;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the drawable used for the optional close icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCloseIconDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Snackbar::set_close_icon_drawable(
  self : Snackbar,
  icon : T?,
) -> Snackbar {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let value = m_snackbar__set_close_icon_drawable.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_close_icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCloseIconResource", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the drawable resource used for the optional close icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCloseIconResource(int)>
pub fn Snackbar::set_close_icon_resource(
  self : Snackbar,
  icon_resource_id : Int32,
) -> Snackbar {
  let value = m_snackbar__set_close_icon_resource.invoke_obj_i32(
    self.0,
    icon_resource_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_close_icon_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCloseIconTint", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the tint color of the optional close icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCloseIconTint(int)>
pub fn Snackbar::set_close_icon_tint(self : Snackbar, tint : Int32) -> Snackbar {
  let value = m_snackbar__set_close_icon_tint.invoke_obj_i32(self.0, tint)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_close_icon_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCloseIconTintList", b"(Landroid/content/res/ColorStateList;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Set the tint list of the optional close icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCloseIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Snackbar::set_close_icon_tint_list(
  self : Snackbar,
  tint_list : T?,
) -> Snackbar {
  let held0 = match tint_list {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  let value = m_snackbar__set_close_icon_tint_list.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_close_icon_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setCloseIconVisible", b"(Z)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Show an optional close icon at the end of the snackbar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setCloseIconVisible(boolean)>
pub fn Snackbar::set_close_icon_visible(
  self : Snackbar,
  visible : Bool,
) -> Snackbar {
  let args = m_snackbar__set_close_icon_visible.borrow_args(1)
  args.set_bool(0, visible)
  let value = m_snackbar__set_close_icon_visible.invoke_obj(self.0, args)
  m_snackbar__set_close_icon_visible.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_max_inline_action_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setMaxInlineActionWidth", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the max width of the action to be in the same line as the message.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setMaxInlineActionWidth(int)>
pub fn Snackbar::set_max_inline_action_width(
  self : Snackbar,
  width : Int32,
) -> Snackbar {
  let value = m_snackbar__set_max_inline_action_width.invoke_obj_i32(
    self.0,
    width,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setText", b"(Ljava/lang/CharSequence;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Update the text in this `Snackbar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Snackbar::set_text(
  self : Snackbar,
  message : T,
) -> Snackbar {
  let value = m_snackbar__set_text.invoke_obj_obj(
    self.0,
    message.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_text_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setTextColor", b"(Landroid/content/res/ColorStateList;)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the text color of the message specified in `#setText(CharSequence)` and #setText(int)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Snackbar::set_text_color(
  self : Snackbar,
  colors : T,
) -> Snackbar {
  let value = m_snackbar__set_text_color.invoke_obj_obj(
    self.0,
    colors.as_color_state_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_text_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setTextColor", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the text color of the message specified in `#setText(CharSequence)` and #setText(int)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setTextColor(int)>
pub fn Snackbar::set_text_color_int(self : Snackbar, color : Int32) -> Snackbar {
  let value = m_snackbar__set_text_color_int.invoke_obj_i32(self.0, color)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setText", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Update the text in this `Snackbar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setText(int)>
pub fn Snackbar::set_text_int(self : Snackbar, res_id : Int32) -> Snackbar {
  let value = m_snackbar__set_text_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__set_text_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"setTextMaxLines", b"(I)Lcom/google/android/material/snackbar/Snackbar;",
  false,
)

///|
/// Sets the max line count of the message specified in `#setText(CharSequence)` and #setText(int)}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#setTextMaxLines(int)>
pub fn Snackbar::set_text_max_lines(
  self : Snackbar,
  max_lines : Int32,
) -> Snackbar {
  let value = m_snackbar__set_text_max_lines.invoke_obj_i32(self.0, max_lines)
  match value {
    None => {
      @JniRuntime.abort_null()
      Snackbar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Snackbar::from_jobject(obj)
  }
}

///|
let m_snackbar__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/snackbar/Snackbar", b"show", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/Snackbar#show()>
pub fn Snackbar::show(self : Snackbar) -> Unit {
  m_snackbar__show.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Snackbar::cast(obj : T) -> Snackbar? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getSnackbarBaseLayoutResId()>
pub fn Snackbar::snackbar_base_layout_res_id(self : Snackbar) -> Int32 {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.snackbar_base_layout_res_id()
}

///|
/// `Snackbar`s should still work with AppCompat themes, which don't specify a snackbarStyle}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#hasSnackbarStyleAttr()>
pub fn Snackbar::has_snackbar_style_attr(self : Snackbar) -> Bool {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.has_snackbar_style_attr()
}

///|
/// Set how long to show the view for.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setDuration(int)>
pub fn Snackbar::set_duration(self : Snackbar, duration : Int32) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_duration(duration)
}

///|
/// Sets whether this bottom bar should adjust it's position based on the system gesture area on Android Q and above.
/// signature: (Z)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setGestureInsetBottomIgnored(boolean)>
pub fn Snackbar::set_gesture_inset_bottom_ignored(
  self : Snackbar,
  gesture_inset_bottom_ignored : Bool,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_gesture_inset_bottom_ignored(gesture_inset_bottom_ignored)
}

///|
/// Returns whether this bottom bar should adjust it's position based on the system gesture area on Android Q and above.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isGestureInsetBottomIgnored()>
pub fn Snackbar::is_gesture_inset_bottom_ignored(self : Snackbar) -> Bool {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.is_gesture_inset_bottom_ignored()
}

///|
/// Returns the animation mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getAnimationMode()>
pub fn Snackbar::animation_mode(self : Snackbar) -> Int32 {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.animation_mode()
}

///|
/// Sets the animation mode.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnimationMode(int)>
pub fn Snackbar::set_animation_mode(
  self : Snackbar,
  animation_mode : Int32,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_animation_mode(animation_mode)
}

///|
/// Returns the anchor view for this `BaseTransientBottomBar`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getAnchorView()>
pub fn Snackbar::anchor_view(self : Snackbar) -> @AndroidView.View? {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.anchor_view()
}

///|
/// Sets the view the `BaseTransientBottomBar` should be anchored above.
/// signature: (Landroid/view/View;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorView(android.view.View)>
pub fn[T : @AndroidView.IsView] Snackbar::set_anchor_view(
  self : Snackbar,
  anchor_view : T?,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_anchor_view(anchor_view)
}

///|
/// Sets the view the `BaseTransientBottomBar` should be anchored above by id.
/// signature: (I)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorView(int)>
pub fn Snackbar::set_anchor_view_int(
  self : Snackbar,
  anchor_view_id : Int32,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_anchor_view_int(anchor_view_id)
}

///|
/// Returns whether the anchor view layout listener is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isAnchorViewLayoutListenerEnabled()>
pub fn Snackbar::is_anchor_view_layout_listener_enabled(
  self : Snackbar,
) -> Bool {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.is_anchor_view_layout_listener_enabled()
}

///|
/// Sets whether the anchor view layout listener is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setAnchorViewLayoutListenerEnabled(boolean)>
pub fn Snackbar::set_anchor_view_layout_listener_enabled(
  self : Snackbar,
  anchor_view_layout_listener_enabled : Bool,
) -> Unit {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_anchor_view_layout_listener_enabled(
    anchor_view_layout_listener_enabled,
  )
}

///|
/// Sets the `BaseTransientBottomBar.Behavior` to be used in this BaseTransientBottomBar}.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#setBehavior(com.google.android.material.snackbar.BaseTransientBottomBar.Behavior)>
pub fn[T : IsBaseTransientBottomBar_Behavior] Snackbar::set_behavior(
  self : Snackbar,
  behavior : T,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.set_behavior(behavior)
}

///|
/// Return the behavior.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getBehavior()>
pub fn Snackbar::behavior(self : Snackbar) -> BaseTransientBottomBar_Behavior? {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.behavior()
}

///|
/// Returns the `BaseTransientBottomBar`'s context.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getContext()>
pub fn Snackbar::context(self : Snackbar) -> @AndroidContent.Context {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.context()
}

///|
/// Returns the `BaseTransientBottomBar`'s view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getView()>
pub fn Snackbar::view(self : Snackbar) -> @AndroidView.View {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.view()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#dispatchDismiss(int)>
pub fn Snackbar::dispatch_dismiss(self : Snackbar, event : Int32) -> Unit {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.dispatch_dismiss(event)
}

///|
/// Adds the specified callback to the list of callbacks that will be notified of transient bottom bar events.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<TB;>;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#addCallback(com.google.android.material.snackbar.BaseTransientBottomBar.BaseCallback)>
pub fn[T : IsBaseTransientBottomBar_BaseCallback] Snackbar::add_callback(
  self : Snackbar,
  callback : T?,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.add_callback(callback)
}

///|
/// Removes the specified callback from the list of callbacks that will be notified of transient bottom bar events.
/// signature: (Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<TB;>;)TB;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#removeCallback(com.google.android.material.snackbar.BaseTransientBottomBar.BaseCallback)>
pub fn[T : IsBaseTransientBottomBar_BaseCallback] Snackbar::remove_callback(
  self : Snackbar,
  callback : T?,
) -> Snackbar {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.remove_callback(callback)
}

///|
/// Returns whether this `BaseTransientBottomBar` is currently being shown, or is queued to be shown next.
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#isShownOrQueued()>
pub fn Snackbar::is_shown_or_queued(self : Snackbar) -> Bool {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.is_shown_or_queued()
}

///|
/// signature: ()Lcom/google/android/material/behavior/SwipeDismissBehavior<+Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/snackbar/BaseTransientBottomBar#getNewBehavior()>
pub fn Snackbar::new_behavior(
  self : Snackbar,
) -> @ComGoogleAndroidMaterialBehavior.SwipeDismissBehavior[@AndroidView.View] {
  let super_ : BaseTransientBottomBar[Snackbar] = BaseTransientBottomBar::from_jobject(
    self.0,
  )
  super_.new_behavior()
}
