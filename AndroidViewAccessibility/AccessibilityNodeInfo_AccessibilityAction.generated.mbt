///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction>
/// java: android.view.accessibility.AccessibilityNodeInfo$AccessibilityAction
pub struct AccessibilityNodeInfo_AccessibilityAction(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_AccessibilityAction with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_AccessibilityAction with fn from_jobject(
  obj,
) {
  AccessibilityNodeInfo_AccessibilityAction(obj)
}

///|
pub impl @JniRuntime.JavaObject for AccessibilityNodeInfo_AccessibilityAction with fn static_class_name() {
  Some(b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction")
}

///|
pub impl Eq for AccessibilityNodeInfo_AccessibilityAction with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AccessibilityNodeInfo_AccessibilityAction with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AccessibilityNodeInfo_AccessibilityAction with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with Eq::{equal, not_equal}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AccessibilityNodeInfo_AccessibilityAction with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AccessibilityNodeInfo_AccessibilityAction",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAccessibilityNodeInfo_AccessibilityAction {
  fn as_accessibility_node_info_accessibility_action(Self) -> AccessibilityNodeInfo_AccessibilityAction
}

///|
pub impl IsAccessibilityNodeInfo_AccessibilityAction for AccessibilityNodeInfo_AccessibilityAction with fn as_accessibility_node_info_accessibility_action(
  self,
) {
  self
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with IsAccessibilityNodeInfo_AccessibilityAction::{
  as_accessibility_node_info_accessibility_action,
}

///|
pub impl @AndroidOs.IsParcelable for AccessibilityNodeInfo_AccessibilityAction with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AccessibilityNodeInfo_AccessibilityAction with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AccessibilityNodeInfo_AccessibilityAction with @JavaLang.IsObject::{
  as_object,
}

///|
let f_accessibility_node_info_accessibility_action__action_accessibility_focus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_ACCESSIBILITY_FOCUS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_ACCESSIBILITY_FOCUS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_accessibility_focus() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_accessibility_focus.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_clear_accessibility_focus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CLEAR_ACCESSIBILITY_FOCUS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CLEAR_ACCESSIBILITY_FOCUS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_clear_accessibility_focus() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_clear_accessibility_focus.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_clear_focus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CLEAR_FOCUS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CLEAR_FOCUS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_clear_focus() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_clear_focus.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_clear_selection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CLEAR_SELECTION",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CLEAR_SELECTION>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_clear_selection() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_clear_selection.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_click : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CLICK",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CLICK>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_click() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_click.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_collapse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_COLLAPSE",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_COLLAPSE>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_collapse() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_collapse.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_context_click : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CONTEXT_CLICK",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CONTEXT_CLICK>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_context_click() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_context_click.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_copy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_COPY",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_COPY>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_copy() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_copy.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_cut : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_CUT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_CUT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_cut() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_cut.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_dismiss : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_DISMISS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_DISMISS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_dismiss() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_dismiss.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_drag_cancel : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_DRAG_CANCEL",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_DRAG_CANCEL>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_drag_cancel() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  match
    f_accessibility_node_info_accessibility_action__action_drag_cancel.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_drag_cancel_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let f_accessibility_node_info_accessibility_action__action_drag_drop : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_DRAG_DROP",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_DRAG_DROP>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_drag_drop() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  match
    f_accessibility_node_info_accessibility_action__action_drag_drop.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_drag_drop_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let f_accessibility_node_info_accessibility_action__action_drag_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_DRAG_START",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 32 (API 32) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_DRAG_START>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_drag_start() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(32)
  match
    f_accessibility_node_info_accessibility_action__action_drag_start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_drag_start_available() -> Bool {
  @JniRuntime.api_available(32)
}

///|
let f_accessibility_node_info_accessibility_action__action_expand : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_EXPAND",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_EXPAND>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_expand() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_expand.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_focus : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_FOCUS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_FOCUS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_focus() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_focus.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_hide_tooltip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_HIDE_TOOLTIP",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_HIDE_TOOLTIP>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_hide_tooltip() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_accessibility_node_info_accessibility_action__action_hide_tooltip.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_hide_tooltip_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_accessibility_node_info_accessibility_action__action_ime_enter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_IME_ENTER",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_IME_ENTER>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_ime_enter() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_accessibility_node_info_accessibility_action__action_ime_enter.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_ime_enter_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_accessibility_node_info_accessibility_action__action_long_click : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_LONG_CLICK",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_LONG_CLICK>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_long_click() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_long_click.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_move_window : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_MOVE_WINDOW",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_MOVE_WINDOW>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_move_window() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_move_window.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_next_at_movement_granularity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_NEXT_AT_MOVEMENT_GRANULARITY",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_NEXT_AT_MOVEMENT_GRANULARITY>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_next_at_movement_granularity() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_next_at_movement_granularity.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_next_html_element : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_NEXT_HTML_ELEMENT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_NEXT_HTML_ELEMENT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_next_html_element() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_next_html_element.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_page_down : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PAGE_DOWN",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PAGE_DOWN>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_page_down() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_accessibility_node_info_accessibility_action__action_page_down.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_page_down_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_accessibility_node_info_accessibility_action__action_page_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PAGE_LEFT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PAGE_LEFT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_page_left() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_accessibility_node_info_accessibility_action__action_page_left.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_page_left_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_accessibility_node_info_accessibility_action__action_page_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PAGE_RIGHT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PAGE_RIGHT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_page_right() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_accessibility_node_info_accessibility_action__action_page_right.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_page_right_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_accessibility_node_info_accessibility_action__action_page_up : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PAGE_UP",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PAGE_UP>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_page_up() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  match
    f_accessibility_node_info_accessibility_action__action_page_up.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_page_up_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let f_accessibility_node_info_accessibility_action__action_paste : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PASTE",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PASTE>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_paste() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_paste.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_press_and_hold : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PRESS_AND_HOLD",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PRESS_AND_HOLD>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_press_and_hold() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_accessibility_node_info_accessibility_action__action_press_and_hold.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_press_and_hold_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_accessibility_node_info_accessibility_action__action_previous_at_movement_granularity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PREVIOUS_AT_MOVEMENT_GRANULARITY",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PREVIOUS_AT_MOVEMENT_GRANULARITY>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_previous_at_movement_granularity() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_previous_at_movement_granularity.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_previous_html_element : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_PREVIOUS_HTML_ELEMENT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_PREVIOUS_HTML_ELEMENT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_previous_html_element() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_previous_html_element.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_backward : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_BACKWARD",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_BACKWARD>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_backward() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_backward.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_down : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_DOWN",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_DOWN>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_down() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_down.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_forward : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_FORWARD",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_FORWARD>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_forward() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_forward.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_in_direction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_IN_DIRECTION",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_IN_DIRECTION>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_in_direction() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_accessibility_node_info_accessibility_action__action_scroll_in_direction.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_scroll_in_direction_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_LEFT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_LEFT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_left() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_left.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_RIGHT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_RIGHT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_right() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_right.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_to_position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_TO_POSITION",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_TO_POSITION>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_to_position() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_to_position.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_scroll_up : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SCROLL_UP",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SCROLL_UP>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_scroll_up() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_scroll_up.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_select : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SELECT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SELECT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_select() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_select.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_set_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SET_PROGRESS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SET_PROGRESS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_set_progress() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_set_progress.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_set_selection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SET_SELECTION",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SET_SELECTION>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_set_selection() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_set_selection.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_set_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SET_TEXT",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SET_TEXT>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_set_text() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_set_text.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_show_on_screen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SHOW_ON_SCREEN",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SHOW_ON_SCREEN>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_show_on_screen() -> AccessibilityNodeInfo_AccessibilityAction? {
  match
    f_accessibility_node_info_accessibility_action__action_show_on_screen.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
let f_accessibility_node_info_accessibility_action__action_show_text_suggestions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SHOW_TEXT_SUGGESTIONS",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SHOW_TEXT_SUGGESTIONS>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_show_text_suggestions() -> AccessibilityNodeInfo_AccessibilityAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match
    f_accessibility_node_info_accessibility_action__action_show_text_suggestions.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_show_text_suggestions_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_accessibility_node_info_accessibility_action__action_show_tooltip : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"ACTION_SHOW_TOOLTIP",
  b"Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_SHOW_TOOLTIP>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_action_show_tooltip() -> AccessibilityNodeInfo_AccessibilityAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_accessibility_node_info_accessibility_action__action_show_tooltip.get_static_obj() {
    None => None
    Some(obj) =>
      Some(AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj))
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::action_show_tooltip_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_accessibility_node_info_accessibility_action__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"CREATOR",
  b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#CREATOR>
pub fn AccessibilityNodeInfo_AccessibilityAction::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_accessibility_node_info_accessibility_action__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_accessibility_action__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#describeContents()>
pub fn AccessibilityNodeInfo_AccessibilityAction::describe_contents(
  self : AccessibilityNodeInfo_AccessibilityAction,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_accessibility_node_info_accessibility_action__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_accessibility_node_info_accessibility_action__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AccessibilityNodeInfo_AccessibilityAction::equals(
  self : AccessibilityNodeInfo_AccessibilityAction,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_accessibility_node_info_accessibility_action__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_accessibility_node_info_accessibility_action__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#hashCode()>
pub fn AccessibilityNodeInfo_AccessibilityAction::hash_code(
  self : AccessibilityNodeInfo_AccessibilityAction,
) -> Int32 {
  let value = m_accessibility_node_info_accessibility_action__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_accessibility_action__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"getId",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#getId()>
pub fn AccessibilityNodeInfo_AccessibilityAction::id(
  self : AccessibilityNodeInfo_AccessibilityAction,
) -> Int32 {
  let value = m_accessibility_node_info_accessibility_action__id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_accessibility_action__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"getLabel",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#getLabel()>
pub fn AccessibilityNodeInfo_AccessibilityAction::label(
  self : AccessibilityNodeInfo_AccessibilityAction,
) -> @JavaLang.CharSequence? {
  let value = m_accessibility_node_info_accessibility_action__label.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_accessibility_node_info_accessibility_action__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"<init>",
  b"(ILjava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#AccessibilityAction(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AccessibilityNodeInfo_AccessibilityAction::new(
  action_id : Int32,
  label : T,
) -> AccessibilityNodeInfo_AccessibilityAction {
  let args = m_accessibility_node_info_accessibility_action__new.borrow_args(2)
  args.set_i32(0, action_id)
  let held1 = label.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_accessibility_node_info_accessibility_action__new.invoke_new(
    args,
  )
  m_accessibility_node_info_accessibility_action__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AccessibilityNodeInfo_AccessibilityAction::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AccessibilityNodeInfo_AccessibilityAction::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_accessibility_node_info_accessibility_action__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#toString()>
pub fn AccessibilityNodeInfo_AccessibilityAction::to_string_(
  self : AccessibilityNodeInfo_AccessibilityAction,
) -> String? {
  let value = m_accessibility_node_info_accessibility_action__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_accessibility_node_info_accessibility_action__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/accessibility/AccessibilityNodeInfo$AccessibilityAction", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AccessibilityNodeInfo_AccessibilityAction::write_to_parcel(
  self : AccessibilityNodeInfo_AccessibilityAction,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_accessibility_node_info_accessibility_action__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn AccessibilityNodeInfo_AccessibilityAction::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AccessibilityNodeInfo_AccessibilityAction::cast(
  obj : T,
) -> AccessibilityNodeInfo_AccessibilityAction? {
  @JniRuntime.cast(obj.as_jobject())
}
