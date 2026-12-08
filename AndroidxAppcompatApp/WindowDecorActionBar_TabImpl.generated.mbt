///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl>
/// java: androidx.appcompat.app.WindowDecorActionBar$TabImpl
pub struct WindowDecorActionBar_TabImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_TabImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_TabImpl with fn from_jobject(
  obj,
) {
  WindowDecorActionBar_TabImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_TabImpl with fn static_class_name() {
  Some(b"androidx/appcompat/app/WindowDecorActionBar$TabImpl")
}

///|
pub impl Eq for WindowDecorActionBar_TabImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowDecorActionBar_TabImpl with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowDecorActionBar_TabImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowDecorActionBar_TabImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowDecorActionBar_TabImpl with Eq::{equal, not_equal}

///|
pub extend WindowDecorActionBar_TabImpl with Hash::{hash_combine, hash}

///|
pub extend WindowDecorActionBar_TabImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowDecorActionBar_TabImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowDecorActionBar_TabImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowDecorActionBar_TabImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowDecorActionBar_TabImpl {
  fn as_window_decor_action_bar_tab_impl(Self) -> WindowDecorActionBar_TabImpl
}

///|
pub impl IsWindowDecorActionBar_TabImpl for WindowDecorActionBar_TabImpl with fn as_window_decor_action_bar_tab_impl(
  self,
) {
  self
}

///|
pub extend WindowDecorActionBar_TabImpl with IsWindowDecorActionBar_TabImpl::{
  as_window_decor_action_bar_tab_impl,
}

///|
pub impl IsActionBar_Tab for WindowDecorActionBar_TabImpl with fn as_action_bar_tab(
  self,
) {
  ActionBar_Tab::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar_TabImpl with IsActionBar_Tab::{
  as_action_bar_tab,
}

///|
pub impl @JavaLang.IsObject for WindowDecorActionBar_TabImpl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar_TabImpl with @JavaLang.IsObject::{as_object}

///|
let m_window_decor_action_bar_tab_impl__callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getCallback", b"()Landroidx/appcompat/app/ActionBar$TabListener;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getCallback()>
pub fn WindowDecorActionBar_TabImpl::callback(
  self : WindowDecorActionBar_TabImpl,
) -> ActionBar_TabListener? {
  let value = m_window_decor_action_bar_tab_impl__callback.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBar_TabListener::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getContentDescription",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getContentDescription()>
pub fn WindowDecorActionBar_TabImpl::content_description(
  self : WindowDecorActionBar_TabImpl,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar_tab_impl__content_description.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getCustomView()>
pub fn WindowDecorActionBar_TabImpl::custom_view(
  self : WindowDecorActionBar_TabImpl,
) -> @AndroidView.View? {
  let value = m_window_decor_action_bar_tab_impl__custom_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getIcon()>
pub fn WindowDecorActionBar_TabImpl::icon(
  self : WindowDecorActionBar_TabImpl,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_window_decor_action_bar_tab_impl__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"<init>", b"(Landroidx/appcompat/app/WindowDecorActionBar;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#TabImpl(androidx.appcompat.app.WindowDecorActionBar)>
pub fn[T : IsWindowDecorActionBar] WindowDecorActionBar_TabImpl::new(
  arg0 : T,
) -> WindowDecorActionBar_TabImpl {
  let made = m_window_decor_action_bar_tab_impl__new.invoke_new_obj(
    arg0.as_window_decor_action_bar().as_jobject(),
  )
  match made {
    Some(obj) => WindowDecorActionBar_TabImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowDecorActionBar_TabImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_decor_action_bar_tab_impl__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getPosition", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getPosition()>
pub fn WindowDecorActionBar_TabImpl::position(
  self : WindowDecorActionBar_TabImpl,
) -> Int32 {
  let value = m_window_decor_action_bar_tab_impl__position.invoke_i32_0(self.0)
  value
}

///|
let m_window_decor_action_bar_tab_impl__select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"select", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#select()>
pub fn WindowDecorActionBar_TabImpl::select(
  self : WindowDecorActionBar_TabImpl,
) -> Unit {
  m_window_decor_action_bar_tab_impl__select.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar_tab_impl__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setContentDescription",
  b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/ActionBar$Tab;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar_TabImpl::set_content_description(
  self : WindowDecorActionBar_TabImpl,
  content_desc : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_content_description.invoke_obj_obj(
    self.0,
    content_desc.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setContentDescription",
  b"(I)Landroidx/appcompat/app/ActionBar$Tab;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setContentDescription(int)>
pub fn WindowDecorActionBar_TabImpl::set_content_description_int(
  self : WindowDecorActionBar_TabImpl,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_content_description_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setCustomView", b"(Landroid/view/View;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] WindowDecorActionBar_TabImpl::set_custom_view(
  self : WindowDecorActionBar_TabImpl,
  view : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_custom_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_custom_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setCustomView", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setCustomView(int)>
pub fn WindowDecorActionBar_TabImpl::set_custom_view_int(
  self : WindowDecorActionBar_TabImpl,
  layout_res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_custom_view_int.invoke_obj_i32(
    self.0,
    layout_res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] WindowDecorActionBar_TabImpl::set_icon(
  self : WindowDecorActionBar_TabImpl,
  icon : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_icon.invoke_obj_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setIcon", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setIcon(int)>
pub fn WindowDecorActionBar_TabImpl::set_icon_int(
  self : WindowDecorActionBar_TabImpl,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_icon_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setPosition", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setPosition(int)>
pub fn WindowDecorActionBar_TabImpl::set_position(
  self : WindowDecorActionBar_TabImpl,
  position : Int32,
) -> Unit {
  m_window_decor_action_bar_tab_impl__set_position.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_window_decor_action_bar_tab_impl__set_tab_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setTabListener", b"(Landroidx/appcompat/app/ActionBar$TabListener;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setTabListener(androidx.appcompat.app.ActionBar.TabListener)>
pub fn[T : IsActionBar_TabListener] WindowDecorActionBar_TabImpl::set_tab_listener(
  self : WindowDecorActionBar_TabImpl,
  callback : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_tab_listener.invoke_obj_obj(
    self.0,
    callback.as_action_bar_tab_listener().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setTag", b"(Ljava/lang/Object;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WindowDecorActionBar_TabImpl::set_tag(
  self : WindowDecorActionBar_TabImpl,
  tag : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_tag.invoke_obj_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setText", b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar_TabImpl::set_text(
  self : WindowDecorActionBar_TabImpl,
  text : T,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"setText", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#setText(int)>
pub fn WindowDecorActionBar_TabImpl::set_text_int(
  self : WindowDecorActionBar_TabImpl,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_window_decor_action_bar_tab_impl__set_text_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getTag", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getTag()>
pub fn WindowDecorActionBar_TabImpl::tag(
  self : WindowDecorActionBar_TabImpl,
) -> @JavaLang.Object? {
  let value = m_window_decor_action_bar_tab_impl__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_tab_impl__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$TabImpl", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.TabImpl#getText()>
pub fn WindowDecorActionBar_TabImpl::text(
  self : WindowDecorActionBar_TabImpl,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar_tab_impl__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowDecorActionBar_TabImpl::cast(
  obj : T,
) -> WindowDecorActionBar_TabImpl? {
  @JniRuntime.cast(obj.as_jobject())
}
