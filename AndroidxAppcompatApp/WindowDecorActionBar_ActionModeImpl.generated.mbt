///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl>
/// java: androidx.appcompat.app.WindowDecorActionBar$ActionModeImpl
pub struct WindowDecorActionBar_ActionModeImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_ActionModeImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_ActionModeImpl with fn from_jobject(
  obj,
) {
  WindowDecorActionBar_ActionModeImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowDecorActionBar_ActionModeImpl with fn static_class_name() {
  Some(b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl")
}

///|
pub impl Eq for WindowDecorActionBar_ActionModeImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowDecorActionBar_ActionModeImpl with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowDecorActionBar_ActionModeImpl with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with Eq::{equal, not_equal}

///|
pub extend WindowDecorActionBar_ActionModeImpl with Hash::{hash_combine, hash}

///|
pub extend WindowDecorActionBar_ActionModeImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowDecorActionBar_ActionModeImpl with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowDecorActionBar_ActionModeImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowDecorActionBar_ActionModeImpl {
  fn as_window_decor_action_bar_action_mode_impl(Self) -> WindowDecorActionBar_ActionModeImpl
}

///|
pub impl IsWindowDecorActionBar_ActionModeImpl for WindowDecorActionBar_ActionModeImpl with fn as_window_decor_action_bar_action_mode_impl(
  self,
) {
  self
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with IsWindowDecorActionBar_ActionModeImpl::{
  as_window_decor_action_bar_action_mode_impl,
}

///|
pub impl @AndroidxAppcompatView.IsActionMode for WindowDecorActionBar_ActionModeImpl with fn as_action_mode(
  self,
) {
  @AndroidxAppcompatView.ActionMode::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with @AndroidxAppcompatView.IsActionMode::{
  as_action_mode,
}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuBuilder_Callback for WindowDecorActionBar_ActionModeImpl with fn as_menu_builder_callback(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuBuilder_Callback::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with @AndroidxAppcompatViewMenu.IsMenuBuilder_Callback::{
  as_menu_builder_callback,
}

///|
pub impl @JavaLang.IsObject for WindowDecorActionBar_ActionModeImpl with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowDecorActionBar_ActionModeImpl with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_decor_action_bar_action_mode_impl__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"getCustomView",
  b"()Landroid/view/View;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#getCustomView()>
pub fn WindowDecorActionBar_ActionModeImpl::custom_view(
  self : WindowDecorActionBar_ActionModeImpl,
) -> @AndroidView.View? {
  let value = m_window_decor_action_bar_action_mode_impl__custom_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_action_mode_impl__dispatch_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"dispatchOnCreate",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#dispatchOnCreate()>
pub fn WindowDecorActionBar_ActionModeImpl::dispatch_on_create(
  self : WindowDecorActionBar_ActionModeImpl,
) -> Bool {
  let value = m_window_decor_action_bar_action_mode_impl__dispatch_on_create.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar_action_mode_impl__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"finish", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#finish()>
pub fn WindowDecorActionBar_ActionModeImpl::finish(
  self : WindowDecorActionBar_ActionModeImpl,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__finish.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar_action_mode_impl__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"invalidate", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#invalidate()>
pub fn WindowDecorActionBar_ActionModeImpl::invalidate(
  self : WindowDecorActionBar_ActionModeImpl,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__invalidate.invoke_void_0(self.0)
}

///|
let m_window_decor_action_bar_action_mode_impl__is_title_optional : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"isTitleOptional",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#isTitleOptional()>
pub fn WindowDecorActionBar_ActionModeImpl::is_title_optional(
  self : WindowDecorActionBar_ActionModeImpl,
) -> Bool {
  let value = m_window_decor_action_bar_action_mode_impl__is_title_optional.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_decor_action_bar_action_mode_impl__menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"getMenu", b"()Landroid/view/Menu;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#getMenu()>
pub fn WindowDecorActionBar_ActionModeImpl::menu(
  self : WindowDecorActionBar_ActionModeImpl,
) -> @AndroidView.Menu? {
  let value = m_window_decor_action_bar_action_mode_impl__menu.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Menu::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_action_mode_impl__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"getMenuInflater",
  b"()Landroid/view/MenuInflater;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#getMenuInflater()>
pub fn WindowDecorActionBar_ActionModeImpl::menu_inflater(
  self : WindowDecorActionBar_ActionModeImpl,
) -> @AndroidView.MenuInflater? {
  let value = m_window_decor_action_bar_action_mode_impl__menu_inflater.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.MenuInflater::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_action_mode_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"<init>", b"(Landroidx/appcompat/app/WindowDecorActionBar;Landroid/content/Context;Landroidx/appcompat/view/ActionMode$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#ActionModeImpl(androidx.appcompat.app.WindowDecorActionBar,%20android.content.Context,%20androidx.appcompat.view.ActionMode.Callback)>
pub fn[
  T0 : IsWindowDecorActionBar,
  T1 : @AndroidContent.IsContext,
  T2 : @AndroidxAppcompatView.IsActionMode_Callback,
] WindowDecorActionBar_ActionModeImpl::new(
  arg0 : T0,
  context : T1,
  callback : T2,
) -> WindowDecorActionBar_ActionModeImpl {
  let args = m_window_decor_action_bar_action_mode_impl__new.borrow_args(3)
  let held0 = arg0.as_window_decor_action_bar().as_jobject()
  args.set_obj(0, held0)
  let held1 = context.as_context().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(2, held2)
  let made = m_window_decor_action_bar_action_mode_impl__new.invoke_new(args)
  m_window_decor_action_bar_action_mode_impl__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WindowDecorActionBar_ActionModeImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowDecorActionBar_ActionModeImpl::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_window_decor_action_bar_action_mode_impl__on_close_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"onCloseMenu",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#onCloseMenu(androidx.appcompat.view.menu.MenuBuilder,%20boolean)>
pub fn[T : @AndroidxAppcompatViewMenu.IsMenuBuilder] WindowDecorActionBar_ActionModeImpl::on_close_menu(
  self : WindowDecorActionBar_ActionModeImpl,
  menu : T,
  all_menus_are_closing : Bool,
) -> Unit {
  let args = m_window_decor_action_bar_action_mode_impl__on_close_menu.borrow_args(
    2,
  )
  let held0 = menu.as_menu_builder().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, all_menus_are_closing)
  m_window_decor_action_bar_action_mode_impl__on_close_menu.invoke_void(
    self.0,
    args,
  )
  m_window_decor_action_bar_action_mode_impl__on_close_menu.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_window_decor_action_bar_action_mode_impl__on_close_sub_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"onCloseSubMenu",
  b"(Landroidx/appcompat/view/menu/SubMenuBuilder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#onCloseSubMenu(androidx.appcompat.view.menu.SubMenuBuilder)>
pub fn[T : @AndroidxAppcompatViewMenu.IsSubMenuBuilder] WindowDecorActionBar_ActionModeImpl::on_close_sub_menu(
  self : WindowDecorActionBar_ActionModeImpl,
  menu : T,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__on_close_sub_menu.invoke_void_obj(
    self.0,
    menu.as_sub_menu_builder().as_jobject(),
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__on_menu_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"onMenuItemSelected",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#onMenuItemSelected(androidx.appcompat.view.menu.MenuBuilder,%20android.view.MenuItem)>
pub fn[
  T0 : @AndroidxAppcompatViewMenu.IsMenuBuilder,
  T1 : @AndroidView.IsMenuItem,
] WindowDecorActionBar_ActionModeImpl::on_menu_item_selected(
  self : WindowDecorActionBar_ActionModeImpl,
  menu : T0,
  item : T1,
) -> Bool {
  let args = m_window_decor_action_bar_action_mode_impl__on_menu_item_selected.borrow_args(
    2,
  )
  let held0 = menu.as_menu_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_window_decor_action_bar_action_mode_impl__on_menu_item_selected.invoke_bool(
    self.0,
    args,
  )
  m_window_decor_action_bar_action_mode_impl__on_menu_item_selected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_window_decor_action_bar_action_mode_impl__on_menu_mode_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"onMenuModeChange",
  b"(Landroidx/appcompat/view/menu/MenuBuilder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#onMenuModeChange(androidx.appcompat.view.menu.MenuBuilder)>
pub fn[T : @AndroidxAppcompatViewMenu.IsMenuBuilder] WindowDecorActionBar_ActionModeImpl::on_menu_mode_change(
  self : WindowDecorActionBar_ActionModeImpl,
  menu : T,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__on_menu_mode_change.invoke_void_obj(
    self.0,
    menu.as_menu_builder().as_jobject(),
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__on_sub_menu_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"onSubMenuSelected",
  b"(Landroidx/appcompat/view/menu/SubMenuBuilder;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#onSubMenuSelected(androidx.appcompat.view.menu.SubMenuBuilder)>
pub fn[T : @AndroidxAppcompatViewMenu.IsSubMenuBuilder] WindowDecorActionBar_ActionModeImpl::on_sub_menu_selected(
  self : WindowDecorActionBar_ActionModeImpl,
  sub_menu : T,
) -> Bool {
  let value = m_window_decor_action_bar_action_mode_impl__on_sub_menu_selected.invoke_bool_obj(
    self.0,
    sub_menu.as_sub_menu_builder().as_jobject(),
  )
  value
}

///|
let m_window_decor_action_bar_action_mode_impl__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setCustomView",
  b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] WindowDecorActionBar_ActionModeImpl::set_custom_view(
  self : WindowDecorActionBar_ActionModeImpl,
  view : T,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setSubtitle",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar_ActionModeImpl::set_subtitle(
  self : WindowDecorActionBar_ActionModeImpl,
  subtitle : T,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__set_subtitle_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setSubtitle",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setSubtitle(int)>
pub fn WindowDecorActionBar_ActionModeImpl::set_subtitle_int(
  self : WindowDecorActionBar_ActionModeImpl,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_subtitle_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] WindowDecorActionBar_ActionModeImpl::set_title(
  self : WindowDecorActionBar_ActionModeImpl,
  title : T,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setTitle", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setTitle(int)>
pub fn WindowDecorActionBar_ActionModeImpl::set_title_int(
  self : WindowDecorActionBar_ActionModeImpl,
  res_id : Int32,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_title_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__set_title_optional_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"setTitleOptionalHint",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#setTitleOptionalHint(boolean)>
pub fn WindowDecorActionBar_ActionModeImpl::set_title_optional_hint(
  self : WindowDecorActionBar_ActionModeImpl,
  title_optional : Bool,
) -> Unit {
  m_window_decor_action_bar_action_mode_impl__set_title_optional_hint.invoke_void_bool(
    self.0,
    title_optional,
  )
}

///|
let m_window_decor_action_bar_action_mode_impl__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"getSubtitle",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#getSubtitle()>
pub fn WindowDecorActionBar_ActionModeImpl::subtitle(
  self : WindowDecorActionBar_ActionModeImpl,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar_action_mode_impl__subtitle.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_window_decor_action_bar_action_mode_impl__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/WindowDecorActionBar$ActionModeImpl", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/WindowDecorActionBar.ActionModeImpl#getTitle()>
pub fn WindowDecorActionBar_ActionModeImpl::title(
  self : WindowDecorActionBar_ActionModeImpl,
) -> @JavaLang.CharSequence? {
  let value = m_window_decor_action_bar_action_mode_impl__title.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowDecorActionBar_ActionModeImpl::cast(
  obj : T,
) -> WindowDecorActionBar_ActionModeImpl? {
  @JniRuntime.cast(obj.as_jobject())
}
