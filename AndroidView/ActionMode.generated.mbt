///|
/// Represents a contextual mode of the user interface.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode>
/// java: android.view.ActionMode
pub struct ActionMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMode with fn from_jobject(obj) {
  ActionMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMode with fn static_class_name() {
  Some(b"android/view/ActionMode")
}

///|
pub impl Eq for ActionMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMode with Eq::{equal, not_equal}

///|
pub extend ActionMode with Hash::{hash_combine, hash}

///|
pub extend ActionMode with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMode with fn to_repr(self) {
  @debug.Repr::opaque_("ActionMode", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ActionMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMode {
  fn as_action_mode(Self) -> ActionMode
}

///|
pub impl IsActionMode for ActionMode with fn as_action_mode(self) {
  self
}

///|
pub extend ActionMode with IsActionMode::{as_action_mode}

///|
pub impl @JavaLang.IsObject for ActionMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionMode with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#DEFAULT_HIDE_DURATION>
pub const ActionMode_DEFAULT_HIDE_DURATION : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#TYPE_FLOATING>
pub const ActionMode_TYPE_FLOATING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#TYPE_PRIMARY>
pub const ActionMode_TYPE_PRIMARY : Int32 = 0

///|
let m_action_mode__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getCustomView", b"()Landroid/view/View;", false,
)

///|
/// Returns the current custom view for this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getCustomView()>
pub fn ActionMode::custom_view(self : ActionMode) -> View? {
  let value = m_action_mode__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_action_mode__finish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"finish", b"()V", false,
)

///|
/// Finish and close this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#finish()>
pub fn ActionMode::finish(self : ActionMode) -> Unit {
  m_action_mode__finish.invoke_void_0(self.0)
}

///|
let m_action_mode__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getType", b"()I", false,
)

///|
/// Returns the type for this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getType()>
pub fn ActionMode::get_type(self : ActionMode) -> Int32 {
  let value = m_action_mode__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_action_mode__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"hide", b"(J)V", false,
)

///|
/// Hide the action mode view from obstructing the content below for a short duration.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#hide(long)>
pub fn ActionMode::hide(self : ActionMode, duration : Int64) -> Unit {
  m_action_mode__hide.invoke_void_i64(self.0, duration)
}

///|
let m_action_mode__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"invalidate", b"()V", false,
)

///|
/// Invalidate the action mode and refresh menu content.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#invalidate()>
pub fn ActionMode::invalidate(self : ActionMode) -> Unit {
  m_action_mode__invalidate.invoke_void_0(self.0)
}

///|
let m_action_mode__invalidate_content_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"invalidateContentRect", b"()V", false,
)

///|
/// Invalidate the content rect associated to this ActionMode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#invalidateContentRect()>
pub fn ActionMode::invalidate_content_rect(self : ActionMode) -> Unit {
  m_action_mode__invalidate_content_rect.invoke_void_0(self.0)
}

///|
let m_action_mode__is_title_optional : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"isTitleOptional", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#isTitleOptional()>
pub fn ActionMode::is_title_optional(self : ActionMode) -> Bool {
  let value = m_action_mode__is_title_optional.invoke_bool_0(self.0)
  value
}

///|
let m_action_mode__menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getMenu", b"()Landroid/view/Menu;", false,
)

///|
/// Returns the menu of actions that this action mode presents.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getMenu()>
pub fn ActionMode::menu(self : ActionMode) -> Menu? {
  let value = m_action_mode__menu.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Menu::from_jobject(obj))
  }
}

///|
let m_action_mode__menu_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getMenuInflater", b"()Landroid/view/MenuInflater;",
  false,
)

///|
/// Returns a `MenuInflater` with the ActionMode's context.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getMenuInflater()>
pub fn ActionMode::menu_inflater(self : ActionMode) -> MenuInflater? {
  let value = m_action_mode__menu_inflater.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MenuInflater::from_jobject(obj))
  }
}

///|
let m_action_mode__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#ActionMode()>
pub fn ActionMode::new() -> ActionMode {
  let made = m_action_mode__new.invoke_new_0()
  match made {
    Some(obj) => ActionMode::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMode::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_mode__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Called when the window containing the view that started this action mode gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#onWindowFocusChanged(boolean)>
pub fn ActionMode::on_window_focus_changed(
  self : ActionMode,
  has_window_focus : Bool,
) -> Unit {
  m_action_mode__on_window_focus_changed.invoke_void_bool(
    self.0,
    has_window_focus,
  )
}

///|
let m_action_mode__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setCustomView", b"(Landroid/view/View;)V", false,
)

///|
/// Set a custom view for this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setCustomView(android.view.View)>
pub fn[T : IsView] ActionMode::set_custom_view(
  self : ActionMode,
  view : T,
) -> Unit {
  m_action_mode__set_custom_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_action_mode__set_subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setSubtitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set the subtitle of the action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setSubtitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionMode::set_subtitle(
  self : ActionMode,
  subtitle : T,
) -> Unit {
  m_action_mode__set_subtitle.invoke_void_obj(
    self.0,
    subtitle.to_char_sequence(),
  )
}

///|
let m_action_mode__set_subtitle_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setSubtitle", b"(I)V", false,
)

///|
/// Set the subtitle of the action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setSubtitle(int)>
pub fn ActionMode::set_subtitle_int(self : ActionMode, res_id : Int32) -> Unit {
  m_action_mode__set_subtitle_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_mode__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setTag", b"(Ljava/lang/Object;)V", false,
)

///|
/// Set a tag object associated with this ActionMode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ActionMode::set_tag(
  self : ActionMode,
  tag : T,
) -> Unit {
  m_action_mode__set_tag.invoke_void_obj(self.0, tag.as_object().as_jobject())
}

///|
let m_action_mode__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setTitle", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Set the title of the action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ActionMode::set_title(
  self : ActionMode,
  title : T,
) -> Unit {
  m_action_mode__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_action_mode__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setTitle", b"(I)V", false,
)

///|
/// Set the title of the action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setTitle(int)>
pub fn ActionMode::set_title_int(self : ActionMode, res_id : Int32) -> Unit {
  m_action_mode__set_title_int.invoke_void_i32(self.0, res_id)
}

///|
let m_action_mode__set_title_optional_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setTitleOptionalHint", b"(Z)V", false,
)

///|
/// Set whether or not the title/subtitle display for this action mode is optional.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setTitleOptionalHint(boolean)>
pub fn ActionMode::set_title_optional_hint(
  self : ActionMode,
  title_optional : Bool,
) -> Unit {
  m_action_mode__set_title_optional_hint.invoke_void_bool(
    self.0,
    title_optional,
  )
}

///|
let m_action_mode__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"setType", b"(I)V", false,
)

///|
/// Set a type for this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#setType(int)>
pub fn ActionMode::set_type(self : ActionMode, type_ : Int32) -> Unit {
  m_action_mode__set_type.invoke_void_i32(self.0, type_)
}

///|
let m_action_mode__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getSubtitle", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the current subtitle of this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getSubtitle()>
pub fn ActionMode::subtitle(self : ActionMode) -> @JavaLang.CharSequence? {
  let value = m_action_mode__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_action_mode__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getTag", b"()Ljava/lang/Object;", false,
)

///|
/// Retrieve the tag object associated with this ActionMode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getTag()>
pub fn ActionMode::tag(self : ActionMode) -> @JavaLang.Object? {
  let value = m_action_mode__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_action_mode__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getTitle", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the current title of this action mode.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getTitle()>
pub fn ActionMode::title(self : ActionMode) -> @JavaLang.CharSequence? {
  let value = m_action_mode__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_action_mode__title_optional_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode", b"getTitleOptionalHint", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode#getTitleOptionalHint()>
pub fn ActionMode::title_optional_hint(self : ActionMode) -> Bool {
  let value = m_action_mode__title_optional_hint.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionMode::cast(obj : T) -> ActionMode? {
  @JniRuntime.cast(obj.as_jobject())
}
