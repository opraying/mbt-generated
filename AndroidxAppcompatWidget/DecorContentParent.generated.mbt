///|
/// Implemented by the top-level decor layout for a window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent>
/// java: androidx.appcompat.widget.DecorContentParent
pub struct DecorContentParent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecorContentParent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecorContentParent with fn from_jobject(obj) {
  DecorContentParent(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecorContentParent with fn static_class_name() {
  Some(b"androidx/appcompat/widget/DecorContentParent")
}

///|
pub impl Eq for DecorContentParent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecorContentParent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecorContentParent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecorContentParent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecorContentParent with Eq::{equal, not_equal}

///|
pub extend DecorContentParent with Hash::{hash_combine, hash}

///|
pub extend DecorContentParent with Show::{output, to_string}

///|
pub impl @debug.Debug for DecorContentParent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DecorContentParent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DecorContentParent with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecorContentParent {
  fn as_decor_content_parent(Self) -> DecorContentParent
}

///|
pub impl IsDecorContentParent for DecorContentParent with fn as_decor_content_parent(
  self,
) {
  self
}

///|
pub extend DecorContentParent with IsDecorContentParent::{
  as_decor_content_parent,
}

///|
pub impl @JavaLang.IsObject for DecorContentParent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DecorContentParent with @JavaLang.IsObject::{as_object}

///|
let m_decor_content_parent__can_show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"canShowOverflowMenu", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#canShowOverflowMenu()>
pub fn DecorContentParent::can_show_overflow_menu(
  self : DecorContentParent,
) -> Bool {
  let value = m_decor_content_parent__can_show_overflow_menu.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decor_content_parent__dismiss_popups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"dismissPopups", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#dismissPopups()>
pub fn DecorContentParent::dismiss_popups(self : DecorContentParent) -> Unit {
  m_decor_content_parent__dismiss_popups.invoke_void_0(self.0)
}

///|
let m_decor_content_parent__has_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"hasIcon", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#hasIcon()>
pub fn DecorContentParent::has_icon(self : DecorContentParent) -> Bool {
  let value = m_decor_content_parent__has_icon.invoke_bool_0(self.0)
  value
}

///|
let m_decor_content_parent__has_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"hasLogo", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#hasLogo()>
pub fn DecorContentParent::has_logo(self : DecorContentParent) -> Bool {
  let value = m_decor_content_parent__has_logo.invoke_bool_0(self.0)
  value
}

///|
let m_decor_content_parent__hide_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"hideOverflowMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#hideOverflowMenu()>
pub fn DecorContentParent::hide_overflow_menu(
  self : DecorContentParent,
) -> Bool {
  let value = m_decor_content_parent__hide_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_decor_content_parent__init_feature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"initFeature", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#initFeature(int)>
pub fn DecorContentParent::init_feature(
  self : DecorContentParent,
  window_feature : Int32,
) -> Unit {
  m_decor_content_parent__init_feature.invoke_void_i32(self.0, window_feature)
}

///|
let m_decor_content_parent__is_overflow_menu_show_pending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"isOverflowMenuShowPending",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#isOverflowMenuShowPending()>
pub fn DecorContentParent::is_overflow_menu_show_pending(
  self : DecorContentParent,
) -> Bool {
  let value = m_decor_content_parent__is_overflow_menu_show_pending.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decor_content_parent__is_overflow_menu_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"isOverflowMenuShowing", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#isOverflowMenuShowing()>
pub fn DecorContentParent::is_overflow_menu_showing(
  self : DecorContentParent,
) -> Bool {
  let value = m_decor_content_parent__is_overflow_menu_showing.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decor_content_parent__restore_toolbar_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"restoreToolbarHierarchyState",
  b"(Landroid/util/SparseArray;)V", false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#restoreToolbarHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] DecorContentParent::restore_toolbar_hierarchy_state(
  self : DecorContentParent,
  toolbar_states : T,
) -> Unit {
  m_decor_content_parent__restore_toolbar_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_decor_content_parent__save_toolbar_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"saveToolbarHierarchyState",
  b"(Landroid/util/SparseArray;)V", false,
)

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#saveToolbarHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] DecorContentParent::save_toolbar_hierarchy_state(
  self : DecorContentParent,
  toolbar_states : T,
) -> Unit {
  m_decor_content_parent__save_toolbar_hierarchy_state.invoke_void_obj(
    self.0,
    toolbar_states.as_sparse_array().as_jobject(),
  )
}

///|
let m_decor_content_parent__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DecorContentParent::set_icon(
  self : DecorContentParent,
  d : T,
) -> Unit {
  m_decor_content_parent__set_icon.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_decor_content_parent__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setIcon", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setIcon(int)>
pub fn DecorContentParent::set_icon_int(
  self : DecorContentParent,
  res_id : Int32,
) -> Unit {
  m_decor_content_parent__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_decor_content_parent__set_logo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setLogo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setLogo(int)>
pub fn DecorContentParent::set_logo(
  self : DecorContentParent,
  res_id : Int32,
) -> Unit {
  m_decor_content_parent__set_logo.invoke_void_i32(self.0, res_id)
}

///|
let m_decor_content_parent__set_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setMenu", b"(Landroid/view/Menu;Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setMenu(android.view.Menu,%20androidx.appcompat.view.menu.MenuPresenter.Callback)>
pub fn[
  T0 : @AndroidView.IsMenu,
  T1 : @AndroidxAppcompatViewMenu.IsMenuPresenter_Callback,
] DecorContentParent::set_menu(
  self : DecorContentParent,
  menu : T0,
  cb : T1,
) -> Unit {
  m_decor_content_parent__set_menu.invoke_void_obj_obj(
    self.0,
    menu.as_menu().as_jobject(),
    cb.as_menu_presenter_callback().as_jobject(),
  )
}

///|
let m_decor_content_parent__set_menu_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setMenuPrepared", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setMenuPrepared()>
pub fn DecorContentParent::set_menu_prepared(self : DecorContentParent) -> Unit {
  m_decor_content_parent__set_menu_prepared.invoke_void_0(self.0)
}

///|
let m_decor_content_parent__set_ui_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setUiOptions", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setUiOptions(int)>
pub fn DecorContentParent::set_ui_options(
  self : DecorContentParent,
  ui_options : Int32,
) -> Unit {
  m_decor_content_parent__set_ui_options.invoke_void_i32(self.0, ui_options)
}

///|
let m_decor_content_parent__set_window_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setWindowCallback", b"(Landroid/view/Window$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setWindowCallback(android.view.Window.Callback)>
pub fn[T : @AndroidView.IsWindow_Callback] DecorContentParent::set_window_callback(
  self : DecorContentParent,
  cb : T,
) -> Unit {
  m_decor_content_parent__set_window_callback.invoke_void_obj(
    self.0,
    cb.as_window_callback().as_jobject(),
  )
}

///|
let m_decor_content_parent__set_window_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"setWindowTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#setWindowTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DecorContentParent::set_window_title(
  self : DecorContentParent,
  title : T,
) -> Unit {
  m_decor_content_parent__set_window_title.invoke_void_obj(
    self.0,
    title.to_char_sequence(),
  )
}

///|
let m_decor_content_parent__show_overflow_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"showOverflowMenu", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#showOverflowMenu()>
pub fn DecorContentParent::show_overflow_menu(
  self : DecorContentParent,
) -> Bool {
  let value = m_decor_content_parent__show_overflow_menu.invoke_bool_0(self.0)
  value
}

///|
let m_decor_content_parent__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/DecorContentParent", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/DecorContentParent#getTitle()>
pub fn DecorContentParent::title(
  self : DecorContentParent,
) -> @JavaLang.CharSequence? {
  let value = m_decor_content_parent__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DecorContentParent::cast(
  obj : T,
) -> DecorContentParent? {
  @JniRuntime.cast(obj.as_jobject())
}
