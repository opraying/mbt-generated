///|
/// A tab in the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab>
/// java: androidx.appcompat.app.ActionBar$Tab
pub struct ActionBar_Tab(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar_Tab with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_Tab with fn from_jobject(obj) {
  ActionBar_Tab(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_Tab with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$Tab")
}

///|
pub impl Eq for ActionBar_Tab with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar_Tab with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar_Tab with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar_Tab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar_Tab with Eq::{equal, not_equal}

///|
pub extend ActionBar_Tab with Hash::{hash_combine, hash}

///|
pub extend ActionBar_Tab with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar_Tab with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBar_Tab",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBar_Tab with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar_Tab {
  fn as_action_bar_tab(Self) -> ActionBar_Tab
}

///|
pub impl IsActionBar_Tab for ActionBar_Tab with fn as_action_bar_tab(self) {
  self
}

///|
pub extend ActionBar_Tab with IsActionBar_Tab::{as_action_bar_tab}

///|
pub impl @JavaLang.IsObject for ActionBar_Tab with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar_Tab with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#INVALID_POSITION>
pub const ActionBar_Tab_INVALID_POSITION : Int32 = -1

///|
let m_action_bar_tab__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets a brief description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getContentDescription()>
pub fn ActionBar_Tab::content_description(
  self : ActionBar_Tab,
) -> @JavaLang.CharSequence? {
  let value = m_action_bar_tab__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Retrieve a previously set custom view for this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getCustomView()>
pub fn ActionBar_Tab::custom_view(self : ActionBar_Tab) -> @AndroidView.View? {
  let value = m_action_bar_tab__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Return the icon associated with this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getIcon()>
pub fn ActionBar_Tab::icon(
  self : ActionBar_Tab,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_action_bar_tab__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#Tab()>
pub fn ActionBar_Tab::new() -> ActionBar_Tab {
  let made = m_action_bar_tab__new.invoke_new_0()
  match made {
    Some(obj) => ActionBar_Tab::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBar_Tab::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_bar_tab__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getPosition", b"()I", false,
)

///|
/// Return the current position of this tab in the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getPosition()>
pub fn ActionBar_Tab::position(self : ActionBar_Tab) -> Int32 {
  let value = m_action_bar_tab__position.invoke_i32_0(self.0)
  value
}

///|
let m_action_bar_tab__select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"select", b"()V", false,
)

///|
/// Select this tab. Only valid if the tab has been added to the action bar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#select()>
pub fn ActionBar_Tab::select(self : ActionBar_Tab) -> Unit {
  m_action_bar_tab__select.invoke_void_0(self.0)
}

///|
let m_action_bar_tab__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setContentDescription", b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set a description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar_Tab::set_content_description(
  self : ActionBar_Tab,
  content_desc : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_content_description.invoke_obj_obj(
    self.0,
    content_desc.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setContentDescription", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set a description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setContentDescription(int)>
pub fn ActionBar_Tab::set_content_description_int(
  self : ActionBar_Tab,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_content_description_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setCustomView", b"(Landroid/view/View;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set a custom view to be used for this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] ActionBar_Tab::set_custom_view(
  self : ActionBar_Tab,
  view : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_custom_view.invoke_obj_obj(
    self.0,
    view.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_custom_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setCustomView", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set a custom view to be used for this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setCustomView(int)>
pub fn ActionBar_Tab::set_custom_view_int(
  self : ActionBar_Tab,
  layout_res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_custom_view_int.invoke_obj_i32(
    self.0,
    layout_res_id,
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set the icon displayed on this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBar_Tab::set_icon(
  self : ActionBar_Tab,
  icon : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_icon.invoke_obj_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setIcon", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set the icon displayed on this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setIcon(int)>
pub fn ActionBar_Tab::set_icon_int(
  self : ActionBar_Tab,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_icon_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_tab_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setTabListener", b"(Landroidx/appcompat/app/ActionBar$TabListener;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setTabListener(androidx.appcompat.app.ActionBar.TabListener)>
pub fn[T : IsActionBar_TabListener] ActionBar_Tab::set_tab_listener(
  self : ActionBar_Tab,
  callback : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_tab_listener.invoke_obj_obj(
    self.0,
    callback.as_action_bar_tab_listener().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setTag", b"(Ljava/lang/Object;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Give this Tab an arbitrary object to hold for later use.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ActionBar_Tab::set_tag(
  self : ActionBar_Tab,
  obj : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_tag.invoke_obj_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setText", b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set the text displayed on this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionBar_Tab::set_text(
  self : ActionBar_Tab,
  text : T,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"setText", b"(I)Landroidx/appcompat/app/ActionBar$Tab;",
  false,
)

///|
/// Set the text displayed on this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#setText(int)>
pub fn ActionBar_Tab::set_text_int(
  self : ActionBar_Tab,
  res_id : Int32,
) -> ActionBar_Tab? {
  let value = m_action_bar_tab__set_text_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => None
    Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getTag", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getTag()>
pub fn ActionBar_Tab::tag(self : ActionBar_Tab) -> @JavaLang.Object? {
  let value = m_action_bar_tab__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_action_bar_tab__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$Tab", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the text of this tab.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.Tab#getText()>
pub fn ActionBar_Tab::text(self : ActionBar_Tab) -> @JavaLang.CharSequence? {
  let value = m_action_bar_tab__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar_Tab::cast(
  obj : T,
) -> ActionBar_Tab? {
  @JniRuntime.cast(obj.as_jobject())
}
