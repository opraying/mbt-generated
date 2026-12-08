///|
/// Local subclass for AutoCompleteTextView.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete>
/// java: androidx.appcompat.widget.SearchView$SearchAutoComplete
pub struct SearchView_SearchAutoComplete(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchView_SearchAutoComplete with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchView_SearchAutoComplete with fn from_jobject(
  obj,
) {
  SearchView_SearchAutoComplete(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchView_SearchAutoComplete with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SearchView$SearchAutoComplete")
}

///|
pub impl Eq for SearchView_SearchAutoComplete with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchView_SearchAutoComplete with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchView_SearchAutoComplete with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchView_SearchAutoComplete with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchView_SearchAutoComplete with Eq::{equal, not_equal}

///|
pub extend SearchView_SearchAutoComplete with Hash::{hash_combine, hash}

///|
pub extend SearchView_SearchAutoComplete with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchView_SearchAutoComplete with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchView_SearchAutoComplete",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchView_SearchAutoComplete with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchView_SearchAutoComplete {
  fn as_search_view_search_auto_complete(Self) -> SearchView_SearchAutoComplete
}

///|
pub impl IsSearchView_SearchAutoComplete for SearchView_SearchAutoComplete with fn as_search_view_search_auto_complete(
  self,
) {
  self
}

///|
pub extend SearchView_SearchAutoComplete with IsSearchView_SearchAutoComplete::{
  as_search_view_search_auto_complete,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for SearchView_SearchAutoComplete with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for SearchView_SearchAutoComplete with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for SearchView_SearchAutoComplete with fn as_view(
  self,
) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewTreeObserver_OnPreDrawListener for SearchView_SearchAutoComplete with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnPreDrawListener::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidView.IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for SearchView_SearchAutoComplete with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsAutoCompleteTextView for SearchView_SearchAutoComplete with fn as_auto_complete_text_view(
  self,
) {
  @AndroidWidget.AutoCompleteTextView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidWidget.IsAutoCompleteTextView::{
  as_auto_complete_text_view,
}

///|
pub impl @AndroidWidget.IsEditText for SearchView_SearchAutoComplete with fn as_edit_text(
  self,
) {
  @AndroidWidget.EditText::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidWidget.IsEditText::{
  as_edit_text,
}

///|
pub impl @AndroidWidget.IsFilter_FilterListener for SearchView_SearchAutoComplete with fn as_filter_filter_listener(
  self,
) {
  @AndroidWidget.Filter_FilterListener::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidWidget.IsFilter_FilterListener::{
  as_filter_filter_listener,
}

///|
pub impl @AndroidWidget.IsTextView for SearchView_SearchAutoComplete with fn as_text_view(
  self,
) {
  @AndroidWidget.TextView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidWidget.IsTextView::{
  as_text_view,
}

///|
pub impl IsAppCompatAutoCompleteTextView for SearchView_SearchAutoComplete with fn as_app_compat_auto_complete_text_view(
  self,
) {
  AppCompatAutoCompleteTextView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with IsAppCompatAutoCompleteTextView::{
  as_app_compat_auto_complete_text_view,
}

///|
pub impl IsEmojiCompatConfigurationView for SearchView_SearchAutoComplete with fn as_emoji_compat_configuration_view(
  self,
) {
  EmojiCompatConfigurationView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with IsEmojiCompatConfigurationView::{
  as_emoji_compat_configuration_view,
}

///|
pub impl @AndroidxCoreView.IsTintableBackgroundView for SearchView_SearchAutoComplete with fn as_tintable_background_view(
  self,
) {
  @AndroidxCoreView.TintableBackgroundView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidxCoreView.IsTintableBackgroundView::{
  as_tintable_background_view,
}

///|
pub impl @AndroidxCoreWidget.IsTintableCompoundDrawablesView for SearchView_SearchAutoComplete with fn as_tintable_compound_drawables_view(
  self,
) {
  @AndroidxCoreWidget.TintableCompoundDrawablesView::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @AndroidxCoreWidget.IsTintableCompoundDrawablesView::{
  as_tintable_compound_drawables_view,
}

///|
pub impl @JavaLang.IsObject for SearchView_SearchAutoComplete with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchView_SearchAutoComplete with @JavaLang.IsObject::{as_object}

///|
let m_search_view_search_auto_complete__enough_to_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"enoughToFilter",
  b"()Z", false,
)

///|
/// We override this method so that we can allow a threshold of zero, which ACTV does not.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#enoughToFilter()>
pub fn SearchView_SearchAutoComplete::enough_to_filter(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  let value = m_search_view_search_auto_complete__enough_to_filter.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_search_view_search_auto_complete__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#SearchAutoComplete(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SearchView_SearchAutoComplete::new(
  context : T,
) -> SearchView_SearchAutoComplete {
  let made = m_search_view_search_auto_complete__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => SearchView_SearchAutoComplete::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchView_SearchAutoComplete::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_view_search_auto_complete__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#SearchAutoComplete(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SearchView_SearchAutoComplete::new_attribute_set(
  context : T0,
  attrs : T1,
) -> SearchView_SearchAutoComplete {
  let args = m_search_view_search_auto_complete__new_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_search_view_search_auto_complete__new_attribute_set.invoke_new(
    args,
  )
  m_search_view_search_auto_complete__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SearchView_SearchAutoComplete::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchView_SearchAutoComplete::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_view_search_auto_complete__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#SearchAutoComplete(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SearchView_SearchAutoComplete::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style : Int32,
) -> SearchView_SearchAutoComplete {
  let args = m_search_view_search_auto_complete__new_attribute_set_int.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style)
  let made = m_search_view_search_auto_complete__new_attribute_set_int.invoke_new(
    args,
  )
  m_search_view_search_auto_complete__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SearchView_SearchAutoComplete::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchView_SearchAutoComplete::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_view_search_auto_complete__on_create_input_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"onCreateInputConnection",
  b"(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;",
  false,
)

///|
/// We override `View#onCreateInputConnection(EditorInfo)` as a signal to schedule a pending `InputMethodManager#showSoftInput(View, int)` request (if any).
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] SearchView_SearchAutoComplete::on_create_input_connection(
  self : SearchView_SearchAutoComplete,
  editor_info : T,
) -> @AndroidViewInputmethod.InputConnection? {
  let value = m_search_view_search_auto_complete__on_create_input_connection.invoke_obj_obj(
    self.0,
    editor_info.as_editor_info().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidViewInputmethod.InputConnection::from_jobject(obj))
  }
}

///|
let m_search_view_search_auto_complete__on_finish_inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"onFinishInflate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#onFinishInflate()>
pub fn SearchView_SearchAutoComplete::on_finish_inflate(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  m_search_view_search_auto_complete__on_finish_inflate.invoke_void_0(self.0)
}

///|
let m_search_view_search_auto_complete__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"onFocusChanged",
  b"(ZILandroid/graphics/Rect;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::on_focus_changed(
  self : SearchView_SearchAutoComplete,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  let args = m_search_view_search_auto_complete__on_focus_changed.borrow_args(3)
  args.set_bool(0, focused)
  args.set_i32(1, direction)
  let held2 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_search_view_search_auto_complete__on_focus_changed.invoke_void(self.0, args)
  m_search_view_search_auto_complete__on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_search_view_search_auto_complete__on_key_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"onKeyPreIme", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_pre_ime(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_search_view_search_auto_complete__on_key_pre_ime.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_search_view_search_auto_complete__on_key_pre_ime.invoke_bool(
    self.0,
    args,
  )
  m_search_view_search_auto_complete__on_key_pre_ime.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_search_view_search_auto_complete__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"onWindowFocusChanged",
  b"(Z)V", false,
)

///|
/// We override this method to be sure and show the soft keyboard if appropriate when the TextView has focus.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#onWindowFocusChanged(boolean)>
pub fn SearchView_SearchAutoComplete::on_window_focus_changed(
  self : SearchView_SearchAutoComplete,
  has_window_focus : Bool,
) -> Unit {
  m_search_view_search_auto_complete__on_window_focus_changed.invoke_void_bool(
    self.0,
    has_window_focus,
  )
}

///|
let m_search_view_search_auto_complete__perform_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"performCompletion",
  b"()V", false,
)

///|
/// We override this method to avoid an extra onItemClick being called on the drop-down's OnItemClickListener by `AutoCompleteTextView#onKeyUp(int, KeyEvent)` when an item is clicked with
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#performCompletion()>
pub fn SearchView_SearchAutoComplete::perform_completion(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  m_search_view_search_auto_complete__perform_completion.invoke_void_0(self.0)
}

///|
let m_search_view_search_auto_complete__replace_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"replaceText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// We override this method to avoid replacing the query box text when a suggestion is clicked.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#replaceText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::replace_text(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  m_search_view_search_auto_complete__replace_text.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_search_view_search_auto_complete__set_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$SearchAutoComplete", b"setThreshold", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.SearchAutoComplete#setThreshold(int)>
pub fn SearchView_SearchAutoComplete::set_threshold(
  self : SearchView_SearchAutoComplete,
  threshold : Int32,
) -> Unit {
  m_search_view_search_auto_complete__set_threshold.invoke_void_i32(
    self.0,
    threshold,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchView_SearchAutoComplete::cast(
  obj : T,
) -> SearchView_SearchAutoComplete? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setDropDownBackgroundResource(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_background_resource(
  self : SearchView_SearchAutoComplete,
  res_id : Int32,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_drop_down_background_resource(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setBackgroundResource(int)>
pub fn SearchView_SearchAutoComplete::set_background_resource(
  self : SearchView_SearchAutoComplete,
  res_id : Int32,
) -> Unit {
  self.as_app_compat_auto_complete_text_view().set_background_resource(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_background_drawable(
  self : SearchView_SearchAutoComplete,
  background : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_background_drawable(background)
}

///|
/// This should be accessed via `androidx.core.view.ViewCompat#setBackgroundTintList(android.view.View, ColorStateList)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setSupportBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_support_background_tint_list(
  self : SearchView_SearchAutoComplete,
  tint : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_support_background_tint_list(tint)
}

///|
/// This should be accessed via `androidx.core.view.ViewCompat#getBackgroundTintList(android.view.View)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#getSupportBackgroundTintList()>
pub fn SearchView_SearchAutoComplete::support_background_tint_list(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_app_compat_auto_complete_text_view().support_background_tint_list()
}

///|
/// This should be accessed via `androidx.core.view.ViewCompat#setBackgroundTintMode(android.view.View, PorterDuff.Mode)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SearchView_SearchAutoComplete::set_support_background_tint_mode(
  self : SearchView_SearchAutoComplete,
  tint_mode : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_support_background_tint_mode(tint_mode)
}

///|
/// This should be accessed via `androidx.core.view.ViewCompat#getBackgroundTintMode(android.view.View)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#getSupportBackgroundTintMode()>
pub fn SearchView_SearchAutoComplete::support_background_tint_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_app_compat_auto_complete_text_view().support_background_tint_mode()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#drawableStateChanged()>
pub fn SearchView_SearchAutoComplete::drawable_state_changed(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_app_compat_auto_complete_text_view().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setTextAppearance(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] SearchView_SearchAutoComplete::set_text_appearance_context_int(
  self : SearchView_SearchAutoComplete,
  context : T,
  res_id : Int32,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_text_appearance_context_int(context, res_id)
}

///|
/// See `TextViewCompat#setCustomSelectionActionModeCallback(TextView, ActionMode.Callback)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setCustomSelectionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SearchView_SearchAutoComplete::set_custom_selection_action_mode_callback(
  self : SearchView_SearchAutoComplete,
  action_mode_callback : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_custom_selection_action_mode_callback(action_mode_callback)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#getCustomSelectionActionModeCallback()>
pub fn SearchView_SearchAutoComplete::custom_selection_action_mode_callback(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ActionMode_Callback? {
  self
  .as_app_compat_auto_complete_text_view()
  .custom_selection_action_mode_callback()
}

///|
/// Adds EmojiCompat KeyListener to correctly edit multi-codepoint emoji when they've been converted to spans.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setKeyListener(android.text.method.KeyListener)>
pub fn[T : @AndroidTextMethod.IsKeyListener] SearchView_SearchAutoComplete::set_key_listener(
  self : SearchView_SearchAutoComplete,
  key_listener : T?,
) -> Unit {
  self.as_app_compat_auto_complete_text_view().set_key_listener(key_listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setEmojiCompatEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_emoji_compat_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_app_compat_auto_complete_text_view().set_emoji_compat_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#isEmojiCompatEnabled()>
pub fn SearchView_SearchAutoComplete::is_emoji_compat_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_app_compat_auto_complete_text_view().is_emoji_compat_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setCompoundDrawables(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SearchView_SearchAutoComplete::set_compound_drawables(
  self : SearchView_SearchAutoComplete,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_compound_drawables(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setCompoundDrawablesRelative(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SearchView_SearchAutoComplete::set_compound_drawables_relative(
  self : SearchView_SearchAutoComplete,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_compound_drawables_relative(start, top, end, bottom)
}

///|
/// This should be accessed via `androidx.core.widget.TextViewCompat#getCompoundDrawableTintList(TextView)`
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#getSupportCompoundDrawablesTintList()>
pub fn SearchView_SearchAutoComplete::support_compound_drawables_tint_list(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self
  .as_app_compat_auto_complete_text_view()
  .support_compound_drawables_tint_list()
}

///|
/// This should be accessed via androidx.core.widget.TextViewCompat#setCompoundDrawableTintList(TextView, ColorStateList)} Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setSupportCompoundDrawablesTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_support_compound_drawables_tint_list(
  self : SearchView_SearchAutoComplete,
  tint_list : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_support_compound_drawables_tint_list(tint_list)
}

///|
/// This should be accessed via `androidx.core.widget.TextViewCompat#getCompoundDrawableTintMode(TextView)` Returns the blending mode used to apply the tint to the compound drawables, if
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#getSupportCompoundDrawablesTintMode()>
pub fn SearchView_SearchAutoComplete::support_compound_drawables_tint_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self
  .as_app_compat_auto_complete_text_view()
  .support_compound_drawables_tint_mode()
}

///|
/// This should be accessed via androidx.core.widget.TextViewCompat#setCompoundDrawableTintMode(TextView, PorterDuff.Mode)} Specifies the blending mode used to apply the tint specified
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/AppCompatAutoCompleteTextView#setSupportCompoundDrawablesTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SearchView_SearchAutoComplete::set_support_compound_drawables_tint_mode(
  self : SearchView_SearchAutoComplete,
  tint_mode : T?,
) -> Unit {
  self
  .as_app_compat_auto_complete_text_view()
  .set_support_compound_drawables_tint_mode(tint_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] SearchView_SearchAutoComplete::set_on_click_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_auto_complete_text_view().set_on_click_listener(listener)
}

///|
/// Sets the optional hint text that is displayed at the bottom of the the matching list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setCompletionHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_completion_hint(
  self : SearchView_SearchAutoComplete,
  hint : T,
) -> Unit {
  self.as_auto_complete_text_view().set_completion_hint(hint)
}

///|
/// Gets the optional hint text displayed at the bottom of the the matching list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getCompletionHint()>
pub fn SearchView_SearchAutoComplete::completion_hint(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_auto_complete_text_view().completion_hint()
}

///|
/// Returns the current width for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownWidth()>
pub fn SearchView_SearchAutoComplete::drop_down_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().drop_down_width()
}

///|
/// Sets the current width for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownWidth(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_width(
  self : SearchView_SearchAutoComplete,
  width : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_width(width)
}

///|
/// Returns the current height for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownHeight()>
pub fn SearchView_SearchAutoComplete::drop_down_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().drop_down_height()
}

///|
/// Sets the current height for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownHeight(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_height(
  self : SearchView_SearchAutoComplete,
  height : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_height(height)
}

///|
/// Returns the id for the view that the auto-complete drop down list is anchored to.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownAnchor()>
pub fn SearchView_SearchAutoComplete::drop_down_anchor(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().drop_down_anchor()
}

///|
/// Sets the view to which the auto-complete drop down list should anchor.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownAnchor(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_anchor(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_anchor(id)
}

///|
/// Gets the background of the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownBackground()>
pub fn SearchView_SearchAutoComplete::drop_down_background(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_auto_complete_text_view().drop_down_background()
}

///|
/// Sets the background of the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_drop_down_background_drawable(
  self : SearchView_SearchAutoComplete,
  d : T,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_background_drawable(d)
}

///|
/// Sets the vertical offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownVerticalOffset(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_vertical_offset(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_vertical_offset(offset)
}

///|
/// Gets the vertical offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownVerticalOffset()>
pub fn SearchView_SearchAutoComplete::drop_down_vertical_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().drop_down_vertical_offset()
}

///|
/// Sets the horizontal offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownHorizontalOffset(int)>
pub fn SearchView_SearchAutoComplete::set_drop_down_horizontal_offset(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_drop_down_horizontal_offset(offset)
}

///|
/// Gets the horizontal offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownHorizontalOffset()>
pub fn SearchView_SearchAutoComplete::drop_down_horizontal_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().drop_down_horizontal_offset()
}

///|
/// Returns the number of characters the user must type before the drop down list is shown.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getThreshold()>
pub fn SearchView_SearchAutoComplete::threshold(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().threshold()
}

///|
/// Sets the listener that will be notified when the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemClickListener] SearchView_SearchAutoComplete::set_on_item_click_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_auto_complete_text_view().set_on_item_click_listener(l)
}

///|
/// Sets the listener that will be notified when the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemSelectedListener] SearchView_SearchAutoComplete::set_on_item_selected_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_auto_complete_text_view().set_on_item_selected_listener(l)
}

///|
/// Returns the listener that is notified whenever the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getItemClickListener()>
pub fn SearchView_SearchAutoComplete::item_click_listener(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.AdapterView_OnItemClickListener? {
  self.as_auto_complete_text_view().item_click_listener()
}

///|
/// Returns the listener that is notified whenever the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getItemSelectedListener()>
pub fn SearchView_SearchAutoComplete::item_selected_listener(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.AdapterView_OnItemSelectedListener? {
  self.as_auto_complete_text_view().item_selected_listener()
}

///|
/// Returns the listener that is notified whenever the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getOnItemClickListener()>
pub fn SearchView_SearchAutoComplete::on_item_click_listener(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.AdapterView_OnItemClickListener? {
  self.as_auto_complete_text_view().on_item_click_listener()
}

///|
/// Returns the listener that is notified whenever the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getOnItemSelectedListener()>
pub fn SearchView_SearchAutoComplete::on_item_selected_listener(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.AdapterView_OnItemSelectedListener? {
  self.as_auto_complete_text_view().on_item_selected_listener()
}

///|
/// Set a listener that will be invoked whenever the AutoCompleteTextView's list of completions is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnDismissListener(android.widget.AutoCompleteTextView.OnDismissListener)>
pub fn[T : @AndroidWidget.IsAutoCompleteTextView_OnDismissListener] SearchView_SearchAutoComplete::set_on_dismiss_listener(
  self : SearchView_SearchAutoComplete,
  dismiss_listener : T,
) -> Unit {
  self.as_auto_complete_text_view().set_on_dismiss_listener(dismiss_listener)
}

///|
/// Returns a filterable list adapter used for auto completion.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getAdapter()>
pub fn SearchView_SearchAutoComplete::adapter(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.ListAdapter? {
  self.as_auto_complete_text_view().adapter()
}

///|
/// Changes the list of data used for auto completion.
/// signature: <T::Landroid/widget/ListAdapter;:Landroid/widget/Filterable;>(TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setAdapter(android.widget.ListAdapter)>
pub fn[T : @JniRuntime.JavaObject] SearchView_SearchAutoComplete::set_adapter(
  self : SearchView_SearchAutoComplete,
  adapter : T,
) -> Unit {
  self.as_auto_complete_text_view().set_adapter(adapter)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_up(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_auto_complete_text_view().on_key_up(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_down(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_auto_complete_text_view().on_key_down(key_code, event)
}

///|
/// Refreshes the auto complete results.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#refreshAutoCompleteResults()>
pub fn SearchView_SearchAutoComplete::refresh_auto_complete_results(
  self : SearchView_SearchAutoComplete,
) -> Unit raise @JniRuntime.JniError {
  self.as_auto_complete_text_view().refresh_auto_complete_results()
}

///|
/// Indicates whether the popup menu is showing.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#isPopupShowing()>
pub fn SearchView_SearchAutoComplete::is_popup_showing(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_auto_complete_text_view().is_popup_showing()
}

///|
/// Converts the selected item from the drop down list into a sequence of character that can be used in the edit box.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#convertSelectionToString(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SearchView_SearchAutoComplete::convert_selection_to_string(
  self : SearchView_SearchAutoComplete,
  selected_item : T,
) -> @JavaLang.CharSequence? {
  self.as_auto_complete_text_view().convert_selection_to_string(selected_item)
}

///|
/// Clear the list selection.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#clearListSelection()>
pub fn SearchView_SearchAutoComplete::clear_list_selection(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().clear_list_selection()
}

///|
/// Set the position of the dropdown view selection.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setListSelection(int)>
pub fn SearchView_SearchAutoComplete::set_list_selection(
  self : SearchView_SearchAutoComplete,
  position : Int32,
) -> Unit {
  self.as_auto_complete_text_view().set_list_selection(position)
}

///|
/// Get the position of the dropdown view selection, if there is one.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getListSelection()>
pub fn SearchView_SearchAutoComplete::list_selection(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_auto_complete_text_view().list_selection()
}

///|
/// Starts filtering the content of the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#performFiltering(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::perform_filtering(
  self : SearchView_SearchAutoComplete,
  text : T,
  key_code : Int32,
) -> Unit {
  self.as_auto_complete_text_view().perform_filtering(text, key_code)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onCommitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCompletionInfo] SearchView_SearchAutoComplete::on_commit_completion(
  self : SearchView_SearchAutoComplete,
  completion : T,
) -> Unit {
  self.as_auto_complete_text_view().on_commit_completion(completion)
}

///|
/// Identifies whether the view is currently performing a text completion, so subclasses can decide whether to respond to text changed events.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#isPerformingCompletion()>
pub fn SearchView_SearchAutoComplete::is_performing_completion(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_auto_complete_text_view().is_performing_completion()
}

///|
/// Like `#setText(CharSequence)`, except that it can disable filtering.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setText(java.lang.CharSequence,%20boolean)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_text_bool(
  self : SearchView_SearchAutoComplete,
  text : T,
  filter : Bool,
) -> Unit {
  self.as_auto_complete_text_view().set_text_bool(text, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onFilterComplete(int)>
pub fn SearchView_SearchAutoComplete::on_filter_complete(
  self : SearchView_SearchAutoComplete,
  count : Int32,
) -> Unit {
  self.as_auto_complete_text_view().on_filter_complete(count)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onDisplayHint(int)>
pub fn SearchView_SearchAutoComplete::on_display_hint(
  self : SearchView_SearchAutoComplete,
  hint : Int32,
) -> Unit {
  self.as_auto_complete_text_view().on_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onAttachedToWindow()>
pub fn SearchView_SearchAutoComplete::on_attached_to_window(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onDetachedFromWindow()>
pub fn SearchView_SearchAutoComplete::on_detached_from_window(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().on_detached_from_window()
}

///|
/// Closes the drop down if present on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#dismissDropDown()>
pub fn SearchView_SearchAutoComplete::dismiss_drop_down(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().dismiss_drop_down()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setFrame(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_frame(
  self : SearchView_SearchAutoComplete,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Bool {
  self.as_auto_complete_text_view().set_frame(l, t, r, b)
}

///|
/// Returns the input method mode used by the auto complete dropdown.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getInputMethodMode()>
pub fn SearchView_SearchAutoComplete::input_method_mode(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_auto_complete_text_view().input_method_mode()
}

///|
/// Use this method to specify when the IME should be displayed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setInputMethodMode(int)>
pub fn SearchView_SearchAutoComplete::set_input_method_mode(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_auto_complete_text_view().set_input_method_mode(mode)
}

///|
/// Displays the drop down on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#showDropDown()>
pub fn SearchView_SearchAutoComplete::show_drop_down(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().show_drop_down()
}

///|
/// Sets the validator used to perform text validation.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setValidator(android.widget.AutoCompleteTextView.Validator)>
pub fn[T : @AndroidWidget.IsAutoCompleteTextView_Validator] SearchView_SearchAutoComplete::set_validator(
  self : SearchView_SearchAutoComplete,
  validator : T,
) -> Unit {
  self.as_auto_complete_text_view().set_validator(validator)
}

///|
/// Returns the Validator set with `#setValidator`, or null if it was not set.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getValidator()>
pub fn SearchView_SearchAutoComplete::validator(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.AutoCompleteTextView_Validator? {
  self.as_auto_complete_text_view().validator()
}

///|
/// If a validator was set on this view and the current string is not valid, ask the validator to fix it.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#performValidation()>
pub fn SearchView_SearchAutoComplete::perform_validation(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_auto_complete_text_view().perform_validation()
}

///|
/// Returns the Filter obtained from `Filterable#getFilter`, or null if `#setAdapter` was not called with a Filterable.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getFilter()>
pub fn SearchView_SearchAutoComplete::filter(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWidget.Filter? {
  self.as_auto_complete_text_view().filter()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getAccessibilityClassName()>
pub fn SearchView_SearchAutoComplete::accessibility_class_name(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_auto_complete_text_view().accessibility_class_name()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getFreezesText()>
pub fn SearchView_SearchAutoComplete::freezes_text(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_edit_text().freezes_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getDefaultEditable()>
pub fn SearchView_SearchAutoComplete::default_editable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_edit_text().default_editable()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getText()>
pub fn SearchView_SearchAutoComplete::text(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.Editable? {
  self.as_edit_text().text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setText(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsTextView_BufferType] SearchView_SearchAutoComplete::set_text_buffer_type(
  self : SearchView_SearchAutoComplete,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_edit_text().set_text_buffer_type(text, type_)
}

///|
/// Convenience for `Selection#setSelection(Spannable, int, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setSelection(int,%20int)>
pub fn SearchView_SearchAutoComplete::set_selection_int(
  self : SearchView_SearchAutoComplete,
  start : Int32,
  stop : Int32,
) -> Unit {
  self.as_edit_text().set_selection_int(start, stop)
}

///|
/// Convenience for `Selection#setSelection(Spannable, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setSelection(int)>
pub fn SearchView_SearchAutoComplete::set_selection(
  self : SearchView_SearchAutoComplete,
  index : Int32,
) -> Unit {
  self.as_edit_text().set_selection(index)
}

///|
/// Convenience for `Selection#selectAll`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#selectAll()>
pub fn SearchView_SearchAutoComplete::select_all(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_edit_text().select_all()
}

///|
/// Convenience for `Selection#extendSelection`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#extendSelection(int)>
pub fn SearchView_SearchAutoComplete::extend_selection(
  self : SearchView_SearchAutoComplete,
  index : Int32,
) -> Unit {
  self.as_edit_text().extend_selection(index)
}

///|
/// Causes words in the text that are longer than the view's width to be ellipsized instead of broken in the middle.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : @AndroidText.IsTextUtils_TruncateAt] SearchView_SearchAutoComplete::set_ellipsize(
  self : SearchView_SearchAutoComplete,
  ellipsis : T,
) -> Unit {
  self.as_edit_text().set_ellipsize(ellipsis)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_shortcut(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_edit_text().on_key_shortcut(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#onTextContextMenuItem(int)>
pub fn SearchView_SearchAutoComplete::on_text_context_menu_item(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> Bool {
  self.as_edit_text().on_text_context_menu_item(id)
}

///|
/// Enables styls shortcuts, e.g.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setStyleShortcutsEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_style_shortcuts_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_edit_text().set_style_shortcuts_enabled(enabled)
}

///|
/// Return true if style shortcut is enabled, otherwise returns false.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EditText#isStyleShortcutEnabled()>
pub fn SearchView_SearchAutoComplete::is_style_shortcut_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_edit_text().is_style_shortcut_enabled()
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn SearchView_SearchAutoComplete::set_auto_size_text_type_with_defaults(
  self : SearchView_SearchAutoComplete,
  auto_size_text_type : Int32,
) -> Unit {
  self.as_text_view().set_auto_size_text_type_with_defaults(auto_size_text_type)
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_auto_size_text_type_uniform_with_configuration(
  self : SearchView_SearchAutoComplete,
  auto_size_min_text_size : Int32,
  auto_size_max_text_size : Int32,
  auto_size_step_granularity : Int32,
  unit : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_auto_size_text_type_uniform_with_configuration(
    auto_size_min_text_size, auto_size_max_text_size, auto_size_step_granularity,
    unit,
  )
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithPresetSizes(int[],%20int)>
pub fn SearchView_SearchAutoComplete::set_auto_size_text_type_uniform_with_preset_sizes(
  self : SearchView_SearchAutoComplete,
  preset_sizes : @JniRuntime.JIntArray,
  unit : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_auto_size_text_type_uniform_with_preset_sizes(preset_sizes, unit)
}

///|
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextType()>
pub fn SearchView_SearchAutoComplete::auto_size_text_type(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().auto_size_text_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeStepGranularity()>
pub fn SearchView_SearchAutoComplete::auto_size_step_granularity(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().auto_size_step_granularity()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMinTextSize()>
pub fn SearchView_SearchAutoComplete::auto_size_min_text_size(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().auto_size_min_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMaxTextSize()>
pub fn SearchView_SearchAutoComplete::auto_size_max_text_size(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().auto_size_max_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextAvailableSizes()>
pub fn SearchView_SearchAutoComplete::auto_size_text_available_sizes(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JIntArray? {
  self.as_text_view().auto_size_text_available_sizes()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_text_view().set_enabled(enabled)
}

///|
/// Sets the typeface and style in which the text should be displayed, and turns on the fake bold and italic bits in the Paint if the Typeface that you provided does not have all the bits
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface,%20int)>
pub fn[T : @AndroidGraphics.IsTypeface] SearchView_SearchAutoComplete::set_typeface_int(
  self : SearchView_SearchAutoComplete,
  tf : T?,
  style : Int32,
) -> Unit {
  self.as_text_view().set_typeface_int(tf, style)
}

///|
/// Returns the length, in characters, of the text managed by this TextView
/// Docs: <https://developer.android.com/reference/android/widget/TextView#length()>
pub fn SearchView_SearchAutoComplete::length(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().length()
}

///|
/// Return the text that TextView is displaying as an Editable object.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEditableText()>
pub fn SearchView_SearchAutoComplete::editable_text(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.Editable? {
  self.as_text_view().editable_text()
}

///|
/// Gets the vertical distance between lines of text, in pixels.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineHeight()>
pub fn SearchView_SearchAutoComplete::line_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().line_height()
}

///|
/// Gets the `android.text.Layout` that is currently being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLayout()>
pub fn SearchView_SearchAutoComplete::get_layout(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.Layout? {
  self.as_text_view().get_layout()
}

///|
/// Returns the top padding of the view, plus space for the top Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingTop()>
pub fn SearchView_SearchAutoComplete::compound_padding_top(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_top()
}

///|
/// Returns the bottom padding of the view, plus space for the bottom Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingBottom()>
pub fn SearchView_SearchAutoComplete::compound_padding_bottom(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_bottom()
}

///|
/// Returns the left padding of the view, plus space for the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingLeft()>
pub fn SearchView_SearchAutoComplete::compound_padding_left(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_left()
}

///|
/// Returns the right padding of the view, plus space for the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingRight()>
pub fn SearchView_SearchAutoComplete::compound_padding_right(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_right()
}

///|
/// Returns the start padding of the view, plus space for the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingStart()>
pub fn SearchView_SearchAutoComplete::compound_padding_start(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_start()
}

///|
/// Returns the end padding of the view, plus space for the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingEnd()>
pub fn SearchView_SearchAutoComplete::compound_padding_end(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_padding_end()
}

///|
/// Returns the extended top padding of the view, including both the top Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingTop()>
pub fn SearchView_SearchAutoComplete::extended_padding_top(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().extended_padding_top()
}

///|
/// Returns the extended bottom padding of the view, including both the bottom Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingBottom()>
pub fn SearchView_SearchAutoComplete::extended_padding_bottom(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().extended_padding_bottom()
}

///|
/// Returns the total left padding of the view, including the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingLeft()>
pub fn SearchView_SearchAutoComplete::total_padding_left(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_left()
}

///|
/// Returns the total right padding of the view, including the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingRight()>
pub fn SearchView_SearchAutoComplete::total_padding_right(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_right()
}

///|
/// Returns the total start padding of the view, including the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingStart()>
pub fn SearchView_SearchAutoComplete::total_padding_start(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_start()
}

///|
/// Returns the total end padding of the view, including the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingEnd()>
pub fn SearchView_SearchAutoComplete::total_padding_end(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_end()
}

///|
/// Returns the total top padding of the view, including the top Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingTop()>
pub fn SearchView_SearchAutoComplete::total_padding_top(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_top()
}

///|
/// Returns the total bottom padding of the view, including the bottom Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingBottom()>
pub fn SearchView_SearchAutoComplete::total_padding_bottom(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().total_padding_bottom()
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
    left, top, right, bottom,
  )
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SearchView_SearchAutoComplete::set_compound_drawables_with_intrinsic_bounds(
  self : SearchView_SearchAutoComplete,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_with_intrinsic_bounds(left, top, right, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
    start, top, end, bottom,
  )
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] SearchView_SearchAutoComplete::set_compound_drawables_relative_with_intrinsic_bounds(
  self : SearchView_SearchAutoComplete,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  self
  .as_text_view()
  .set_compound_drawables_relative_with_intrinsic_bounds(
    start, top, end, bottom,
  )
}

///|
/// Returns drawables for the left, top, right, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawables()>
pub fn SearchView_SearchAutoComplete::compound_drawables(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables()
}

///|
/// Returns drawables for the start, top, end, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablesRelative()>
pub fn SearchView_SearchAutoComplete::compound_drawables_relative(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables_relative()
}

///|
/// Sets the size of the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablePadding(int)>
pub fn SearchView_SearchAutoComplete::set_compound_drawable_padding(
  self : SearchView_SearchAutoComplete,
  pad : Int32,
) -> Unit {
  self.as_text_view().set_compound_drawable_padding(pad)
}

///|
/// Returns the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablePadding()>
pub fn SearchView_SearchAutoComplete::compound_drawable_padding(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compound_drawable_padding()
}

///|
/// Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_compound_drawable_tint_list(
  self : SearchView_SearchAutoComplete,
  tint : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_list(tint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintList()>
pub fn SearchView_SearchAutoComplete::compound_drawable_tint_list(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().compound_drawable_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SearchView_SearchAutoComplete::set_compound_drawable_tint_mode(
  self : SearchView_SearchAutoComplete,
  tint_mode : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SearchView_SearchAutoComplete::set_compound_drawable_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_compound_drawable_tint_blend_mode(blend_mode)
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintMode()>
pub fn SearchView_SearchAutoComplete::compound_drawable_tint_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_text_view().compound_drawable_tint_mode()
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintBlendMode()>
pub fn SearchView_SearchAutoComplete::compound_drawable_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_text_view().compound_drawable_tint_blend_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPadding(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_padding(
  self : SearchView_SearchAutoComplete,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().set_padding(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_padding_relative(
  self : SearchView_SearchAutoComplete,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().set_padding_relative(start, top, end, bottom)
}

///|
/// Updates the top padding of the TextView so that `firstBaselineToTopHeight` is the distance between the top of the TextView and first line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFirstBaselineToTopHeight(int)>
pub fn SearchView_SearchAutoComplete::set_first_baseline_to_top_height(
  self : SearchView_SearchAutoComplete,
  first_baseline_to_top_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_first_baseline_to_top_height(first_baseline_to_top_height)
}

///|
/// Updates the bottom padding of the TextView so that `lastBaselineToBottomHeight` is the distance between the bottom of the TextView and the last line's baseline.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLastBaselineToBottomHeight(int)>
pub fn SearchView_SearchAutoComplete::set_last_baseline_to_bottom_height(
  self : SearchView_SearchAutoComplete,
  last_baseline_to_bottom_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_last_baseline_to_bottom_height(last_baseline_to_bottom_height)
}

///|
/// Returns the distance between the first text baseline and the top of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFirstBaselineToTopHeight()>
pub fn SearchView_SearchAutoComplete::first_baseline_to_top_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().first_baseline_to_top_height()
}

///|
/// Returns the distance between the last text baseline and the bottom of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLastBaselineToBottomHeight()>
pub fn SearchView_SearchAutoComplete::last_baseline_to_bottom_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().last_baseline_to_bottom_height()
}

///|
/// Gets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoLinkMask()>
pub fn SearchView_SearchAutoComplete::auto_link_mask(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().auto_link_mask()
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_text_select_handle(
  self : SearchView_SearchAutoComplete,
  text_select_handle : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle(text_select_handle)
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(int)>
pub fn SearchView_SearchAutoComplete::set_text_select_handle_int(
  self : SearchView_SearchAutoComplete,
  text_select_handle : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_int(text_select_handle)
}

///|
/// Returns the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandle()>
pub fn SearchView_SearchAutoComplete::text_select_handle(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle()
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_text_select_handle_left(
  self : SearchView_SearchAutoComplete,
  text_select_handle_left : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left(text_select_handle_left)
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(int)>
pub fn SearchView_SearchAutoComplete::set_text_select_handle_left_int(
  self : SearchView_SearchAutoComplete,
  text_select_handle_left : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left_int(text_select_handle_left)
}

///|
/// Returns the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleLeft()>
pub fn SearchView_SearchAutoComplete::text_select_handle_left(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_left()
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_text_select_handle_right(
  self : SearchView_SearchAutoComplete,
  text_select_handle_right : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right(text_select_handle_right)
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(int)>
pub fn SearchView_SearchAutoComplete::set_text_select_handle_right_int(
  self : SearchView_SearchAutoComplete,
  text_select_handle_right : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right_int(text_select_handle_right)
}

///|
/// Returns the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleRight()>
pub fn SearchView_SearchAutoComplete::text_select_handle_right(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_right()
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_text_cursor_drawable(
  self : SearchView_SearchAutoComplete,
  text_cursor_drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable(text_cursor_drawable)
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(int)>
pub fn SearchView_SearchAutoComplete::set_text_cursor_drawable_int(
  self : SearchView_SearchAutoComplete,
  text_cursor_drawable : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable_int(text_cursor_drawable)
}

///|
/// Returns the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextCursorDrawable()>
pub fn SearchView_SearchAutoComplete::text_cursor_drawable(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_cursor_drawable()
}

///|
/// Sets the text appearance from the specified style resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(int)>
pub fn SearchView_SearchAutoComplete::set_text_appearance(
  self : SearchView_SearchAutoComplete,
  res_id : Int32,
) -> Unit {
  self.as_text_view().set_text_appearance(res_id)
}

///|
/// Get the default primary `Locale` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocale()>
pub fn SearchView_SearchAutoComplete::text_locale(
  self : SearchView_SearchAutoComplete,
) -> @JavaUtil.Locale {
  self.as_text_view().text_locale()
}

///|
/// Get the default `LocaleList` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocales()>
pub fn SearchView_SearchAutoComplete::text_locales(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.LocaleList {
  self.as_text_view().text_locales()
}

///|
/// Set the default `Locale` of the text in this TextView to a one-member `LocaleList` containing just the given Locale.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] SearchView_SearchAutoComplete::set_text_locale(
  self : SearchView_SearchAutoComplete,
  locale : T,
) -> Unit {
  self.as_text_view().set_text_locale(locale)
}

///|
/// Set the default `LocaleList` of the text in this TextView to the given value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] SearchView_SearchAutoComplete::set_text_locales(
  self : SearchView_SearchAutoComplete,
  locales : T,
) -> Unit {
  self.as_text_view().set_text_locales(locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SearchView_SearchAutoComplete::on_configuration_changed(
  self : SearchView_SearchAutoComplete,
  new_config : T,
) -> Unit {
  self.as_text_view().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSize()>
pub fn SearchView_SearchAutoComplete::text_size(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().text_size()
}

///|
/// Set the default text size to the given value, interpreted as "scaled pixel" units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(float)>
pub fn SearchView_SearchAutoComplete::set_text_size(
  self : SearchView_SearchAutoComplete,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_size(size)
}

///|
/// Set the default text size to a given unit and value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(int,%20float)>
pub fn SearchView_SearchAutoComplete::set_text_size_int_float(
  self : SearchView_SearchAutoComplete,
  unit : Int32,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_size_int_float(unit, size)
}

///|
/// Gets the text size unit defined by the developer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSizeUnit()>
pub fn SearchView_SearchAutoComplete::text_size_unit(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().text_size_unit()
}

///|
/// Gets the extent by which text should be stretched horizontally.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextScaleX()>
pub fn SearchView_SearchAutoComplete::text_scale_x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().text_scale_x()
}

///|
/// Sets the horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextScaleX(float)>
pub fn SearchView_SearchAutoComplete::set_text_scale_x(
  self : SearchView_SearchAutoComplete,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_scale_x(size)
}

///|
/// Sets the typeface and style in which the text should be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] SearchView_SearchAutoComplete::set_typeface(
  self : SearchView_SearchAutoComplete,
  tf : T?,
) -> Unit {
  self.as_text_view().set_typeface(tf)
}

///|
/// Gets the current `Typeface` that is used to style the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTypeface()>
pub fn SearchView_SearchAutoComplete::typeface(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Typeface? {
  self.as_text_view().typeface()
}

///|
/// Set the TextView's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setElegantTextHeight(boolean)>
pub fn SearchView_SearchAutoComplete::set_elegant_text_height(
  self : SearchView_SearchAutoComplete,
  elegant : Bool,
) -> Unit {
  self.as_text_view().set_elegant_text_height(elegant)
}

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFallbackLineSpacing(boolean)>
pub fn SearchView_SearchAutoComplete::set_fallback_line_spacing(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_fallback_line_spacing(enabled)
}

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setUseBoundsForWidth(boolean)>
pub fn SearchView_SearchAutoComplete::set_use_bounds_for_width(
  self : SearchView_SearchAutoComplete,
  use_bounds_for_width : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_use_bounds_for_width(use_bounds_for_width)
}

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUseBoundsForWidth()>
pub fn SearchView_SearchAutoComplete::use_bounds_for_width(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().use_bounds_for_width()
}

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn SearchView_SearchAutoComplete::set_shift_drawing_offset_for_start_overhang(
  self : SearchView_SearchAutoComplete,
  shift_drawing_offset_for_start_overhang : Bool,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .set_shift_drawing_offset_for_start_overhang(
    shift_drawing_offset_for_start_overhang,
  )
}

///|
/// Returns true if shifting the drawing x offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShiftDrawingOffsetForStartOverhang()>
pub fn SearchView_SearchAutoComplete::shift_drawing_offset_for_start_overhang(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().shift_drawing_offset_for_start_overhang()
}

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] SearchView_SearchAutoComplete::set_minimum_font_metrics(
  self : SearchView_SearchAutoComplete,
  minimum_font_metrics : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_minimum_font_metrics(minimum_font_metrics)
}

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinimumFontMetrics()>
pub fn SearchView_SearchAutoComplete::minimum_font_metrics(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  self.as_text_view().minimum_font_metrics()
}

///|
/// Returns true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isLocalePreferredLineHeightForMinimumUsed()>
pub fn SearchView_SearchAutoComplete::is_locale_preferred_line_height_for_minimum_used(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_locale_preferred_line_height_for_minimum_used()
}

///|
/// Set true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLocalePreferredLineHeightForMinimumUsed(boolean)>
pub fn SearchView_SearchAutoComplete::set_locale_preferred_line_height_for_minimum_used(
  self : SearchView_SearchAutoComplete,
  flag : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_locale_preferred_line_height_for_minimum_used(flag)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isFallbackLineSpacing()>
pub fn SearchView_SearchAutoComplete::is_fallback_line_spacing(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_fallback_line_spacing()
}

///|
/// Get the value of the TextView's elegant height metrics flag.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isElegantTextHeight()>
pub fn SearchView_SearchAutoComplete::is_elegant_text_height(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_elegant_text_height()
}

///|
/// Gets the text letter-space value, which determines the spacing between characters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLetterSpacing()>
pub fn SearchView_SearchAutoComplete::letter_spacing(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().letter_spacing()
}

///|
/// Sets text letter-spacing in em units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLetterSpacing(float)>
pub fn SearchView_SearchAutoComplete::set_letter_spacing(
  self : SearchView_SearchAutoComplete,
  letter_spacing : Float,
) -> Unit {
  self.as_text_view().set_letter_spacing(letter_spacing)
}

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontFeatureSettings()>
pub fn SearchView_SearchAutoComplete::font_feature_settings(
  self : SearchView_SearchAutoComplete,
) -> String? {
  self.as_text_view().font_feature_settings()
}

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontVariationSettings()>
pub fn SearchView_SearchAutoComplete::font_variation_settings(
  self : SearchView_SearchAutoComplete,
) -> String? {
  self.as_text_view().font_variation_settings()
}

///|
/// Sets the break strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setBreakStrategy(int)>
pub fn SearchView_SearchAutoComplete::set_break_strategy(
  self : SearchView_SearchAutoComplete,
  break_strategy : Int32,
) -> Unit {
  self.as_text_view().set_break_strategy(break_strategy)
}

///|
/// Gets the current strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBreakStrategy()>
pub fn SearchView_SearchAutoComplete::break_strategy(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().break_strategy()
}

///|
/// Sets the frequency of automatic hyphenation to use when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHyphenationFrequency(int)>
pub fn SearchView_SearchAutoComplete::set_hyphenation_frequency(
  self : SearchView_SearchAutoComplete,
  hyphenation_frequency : Int32,
) -> Unit {
  self.as_text_view().set_hyphenation_frequency(hyphenation_frequency)
}

///|
/// Gets the current frequency of automatic hyphenation to be used when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHyphenationFrequency()>
pub fn SearchView_SearchAutoComplete::hyphenation_frequency(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().hyphenation_frequency()
}

///|
/// Sets the line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakStyle(int)>
pub fn SearchView_SearchAutoComplete::set_line_break_style(
  self : SearchView_SearchAutoComplete,
  line_break_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_style(line_break_style)
}

///|
/// Sets the line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakWordStyle(int)>
pub fn SearchView_SearchAutoComplete::set_line_break_word_style(
  self : SearchView_SearchAutoComplete,
  line_break_word_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_word_style(line_break_word_style)
}

///|
/// Gets the current line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakStyle()>
pub fn SearchView_SearchAutoComplete::line_break_style(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_style()
}

///|
/// Gets the current line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakWordStyle()>
pub fn SearchView_SearchAutoComplete::line_break_word_style(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_word_style()
}

///|
/// Gets the parameters for text layout precomputation, for use with `PrecomputedText`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextMetricsParams()>
pub fn SearchView_SearchAutoComplete::text_metrics_params(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.PrecomputedText_Params raise @JniRuntime.JniError {
  self.as_text_view().text_metrics_params()
}

///|
/// Apply the text layout parameter.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextMetricsParams(android.text.PrecomputedText.Params)>
pub fn[T : @AndroidText.IsPrecomputedText_Params] SearchView_SearchAutoComplete::set_text_metrics_params(
  self : SearchView_SearchAutoComplete,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_metrics_params(params)
}

///|
/// Set justification mode.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setJustificationMode(int)>
pub fn SearchView_SearchAutoComplete::set_justification_mode(
  self : SearchView_SearchAutoComplete,
  justification_mode : Int32,
) -> Unit {
  self.as_text_view().set_justification_mode(justification_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getJustificationMode()>
pub fn SearchView_SearchAutoComplete::justification_mode(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().justification_mode()
}

///|
/// Sets font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontFeatureSettings(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_font_feature_settings(
  self : SearchView_SearchAutoComplete,
  font_feature_settings : String?,
) -> Unit {
  self.as_text_view().set_font_feature_settings(font_feature_settings)
}

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontVariationSettings(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_font_variation_settings(
  self : SearchView_SearchAutoComplete,
  font_variation_settings : String?,
) -> Bool {
  self.as_text_view().set_font_variation_settings(font_variation_settings)
}

///|
/// Sets the text color for all the states (normal, selected, focused) to be this color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(int)>
pub fn SearchView_SearchAutoComplete::set_text_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_text_view().set_text_color(color)
}

///|
/// Sets the text color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_text_color_color_state_list(
  self : SearchView_SearchAutoComplete,
  colors : T,
) -> Unit {
  self.as_text_view().set_text_color_color_state_list(colors)
}

///|
/// Gets the text colors for the different states (normal, selected, focused) of the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextColors()>
pub fn SearchView_SearchAutoComplete::text_colors(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().text_colors()
}

///|
/// Return the current color selected for normal text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentTextColor()>
pub fn SearchView_SearchAutoComplete::current_text_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().current_text_color()
}

///|
/// Sets the color used to display the selection highlight.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlightColor(int)>
pub fn SearchView_SearchAutoComplete::set_highlight_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_text_view().set_highlight_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlightColor()>
pub fn SearchView_SearchAutoComplete::highlight_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().highlight_color()
}

///|
/// Sets whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShowSoftInputOnFocus(boolean)>
pub fn SearchView_SearchAutoComplete::set_show_soft_input_on_focus(
  self : SearchView_SearchAutoComplete,
  show : Bool,
) -> Unit {
  self.as_text_view().set_show_soft_input_on_focus(show)
}

///|
/// Returns whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShowSoftInputOnFocus()>
pub fn SearchView_SearchAutoComplete::show_soft_input_on_focus(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().show_soft_input_on_focus()
}

///|
/// Gives the text a shadow of the specified blur radius and color, the specified distance from its drawn position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShadowLayer(float,%20float,%20float,%20int)>
pub fn SearchView_SearchAutoComplete::set_shadow_layer(
  self : SearchView_SearchAutoComplete,
  radius : Float,
  dx : Float,
  dy : Float,
  color : Int32,
) -> Unit {
  self.as_text_view().set_shadow_layer(radius, dx, dy, color)
}

///|
/// Gets the radius of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowRadius()>
pub fn SearchView_SearchAutoComplete::shadow_radius(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().shadow_radius()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDx()>
pub fn SearchView_SearchAutoComplete::shadow_dx(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().shadow_dx()
}

///|
/// Gets the vertical offset of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDy()>
pub fn SearchView_SearchAutoComplete::shadow_dy(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().shadow_dy()
}

///|
/// Gets the color of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowColor()>
pub fn SearchView_SearchAutoComplete::shadow_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().shadow_color()
}

///|
/// Gets the `TextPaint` used for the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaint()>
pub fn SearchView_SearchAutoComplete::paint(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.TextPaint? {
  self.as_text_view().paint()
}

///|
/// Sets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoLinkMask(int)>
pub fn SearchView_SearchAutoComplete::set_auto_link_mask(
  self : SearchView_SearchAutoComplete,
  mask : Int32,
) -> Unit {
  self.as_text_view().set_auto_link_mask(mask)
}

///|
/// Sets whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinksClickable(boolean)>
pub fn SearchView_SearchAutoComplete::set_links_clickable(
  self : SearchView_SearchAutoComplete,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_links_clickable(whether)
}

///|
/// Returns whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinksClickable()>
pub fn SearchView_SearchAutoComplete::links_clickable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().links_clickable()
}

///|
/// Returns the list of `android.text.style.URLSpan URLSpans` attached to the text (by `Linkify` or otherwise) if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUrls()>
pub fn SearchView_SearchAutoComplete::urls(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@AndroidTextStyle.URLSpan]? {
  self.as_text_view().urls()
}

///|
/// Sets the color of the hint text for all the states (disabled, focussed, selected...) of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(int)>
pub fn SearchView_SearchAutoComplete::set_hint_text_color_int(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_text_view().set_hint_text_color_int(color)
}

///|
/// Sets the color of the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_hint_text_color(
  self : SearchView_SearchAutoComplete,
  colors : T,
) -> Unit {
  self.as_text_view().set_hint_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHintTextColors()>
pub fn SearchView_SearchAutoComplete::hint_text_colors(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().hint_text_colors()
}

///|
/// Return the current color selected to paint the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentHintTextColor()>
pub fn SearchView_SearchAutoComplete::current_hint_text_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().current_hint_text_color()
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(int)>
pub fn SearchView_SearchAutoComplete::set_link_text_color_int(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_text_view().set_link_text_color_int(color)
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_link_text_color(
  self : SearchView_SearchAutoComplete,
  colors : T,
) -> Unit {
  self.as_text_view().set_link_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinkTextColors()>
pub fn SearchView_SearchAutoComplete::link_text_colors(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().link_text_colors()
}

///|
/// Sets the horizontal alignment of the text and the vertical gravity that will be used when there is extra space in the TextView beyond what is required for the text itself.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setGravity(int)>
pub fn SearchView_SearchAutoComplete::set_gravity(
  self : SearchView_SearchAutoComplete,
  gravity : Int32,
) -> Unit {
  self.as_text_view().set_gravity(gravity)
}

///|
/// Returns the horizontal and vertical alignment of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getGravity()>
pub fn SearchView_SearchAutoComplete::gravity(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().gravity()
}

///|
/// Gets the flags on the Paint being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaintFlags()>
pub fn SearchView_SearchAutoComplete::paint_flags(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().paint_flags()
}

///|
/// Sets flags on the Paint being used to display the text and reflows the text if they are different from the old flags.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaintFlags(int)>
pub fn SearchView_SearchAutoComplete::set_paint_flags(
  self : SearchView_SearchAutoComplete,
  flags : Int32,
) -> Unit {
  self.as_text_view().set_paint_flags(flags)
}

///|
/// Sets whether the text should be allowed to be wider than the View is.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHorizontallyScrolling(boolean)>
pub fn SearchView_SearchAutoComplete::set_horizontally_scrolling(
  self : SearchView_SearchAutoComplete,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_horizontally_scrolling(whether)
}

///|
/// Returns whether the text is allowed to be wider than the View.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isHorizontallyScrollable()>
pub fn SearchView_SearchAutoComplete::is_horizontally_scrollable(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_horizontally_scrollable()
}

///|
/// Sets the height of the TextView to be at least `minLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinLines(int)>
pub fn SearchView_SearchAutoComplete::set_min_lines(
  self : SearchView_SearchAutoComplete,
  min_lines : Int32,
) -> Unit {
  self.as_text_view().set_min_lines(min_lines)
}

///|
/// Returns the minimum height of TextView in terms of number of lines or -1 if the minimum height was set using `#setMinHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinLines()>
pub fn SearchView_SearchAutoComplete::min_lines(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().min_lines()
}

///|
/// Sets the height of the TextView to be at least `minPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinHeight(int)>
pub fn SearchView_SearchAutoComplete::set_min_height(
  self : SearchView_SearchAutoComplete,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_height(min_pixels)
}

///|
/// Returns the minimum height of TextView in terms of pixels or -1 if the minimum height was set using `#setMinLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinHeight()>
pub fn SearchView_SearchAutoComplete::min_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().min_height()
}

///|
/// Sets the height of the TextView to be at most `maxLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxLines(int)>
pub fn SearchView_SearchAutoComplete::set_max_lines(
  self : SearchView_SearchAutoComplete,
  max_lines : Int32,
) -> Unit {
  self.as_text_view().set_max_lines(max_lines)
}

///|
/// Returns the maximum height of TextView in terms of number of lines or -1 if the maximum height was set using `#setMaxHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxLines()>
pub fn SearchView_SearchAutoComplete::max_lines(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().max_lines()
}

///|
/// Sets the height of the TextView to be at most `maxPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxHeight(int)>
pub fn SearchView_SearchAutoComplete::set_max_height(
  self : SearchView_SearchAutoComplete,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_height(max_pixels)
}

///|
/// Returns the maximum height of TextView in terms of pixels or -1 if the maximum height was set using `#setMaxLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxHeight()>
pub fn SearchView_SearchAutoComplete::max_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().max_height()
}

///|
/// Sets the height of the TextView to be exactly `lines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLines(int)>
pub fn SearchView_SearchAutoComplete::set_lines(
  self : SearchView_SearchAutoComplete,
  lines : Int32,
) -> Unit {
  self.as_text_view().set_lines(lines)
}

///|
/// Sets the height of the TextView to be exactly pixels tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHeight(int)>
pub fn SearchView_SearchAutoComplete::set_height(
  self : SearchView_SearchAutoComplete,
  pixels : Int32,
) -> Unit {
  self.as_text_view().set_height(pixels)
}

///|
/// Sets the width of the TextView to be at least `minEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinEms(int)>
pub fn SearchView_SearchAutoComplete::set_min_ems(
  self : SearchView_SearchAutoComplete,
  min_ems : Int32,
) -> Unit {
  self.as_text_view().set_min_ems(min_ems)
}

///|
/// Returns the minimum width of TextView in terms of ems or -1 if the minimum width was set using `#setMinWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinEms()>
pub fn SearchView_SearchAutoComplete::min_ems(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().min_ems()
}

///|
/// Sets the width of the TextView to be at least `minPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinWidth(int)>
pub fn SearchView_SearchAutoComplete::set_min_width(
  self : SearchView_SearchAutoComplete,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_width(min_pixels)
}

///|
/// Returns the minimum width of TextView in terms of pixels or -1 if the minimum width was set using `#setMinEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinWidth()>
pub fn SearchView_SearchAutoComplete::min_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().min_width()
}

///|
/// Sets the width of the TextView to be at most `maxEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxEms(int)>
pub fn SearchView_SearchAutoComplete::set_max_ems(
  self : SearchView_SearchAutoComplete,
  max_ems : Int32,
) -> Unit {
  self.as_text_view().set_max_ems(max_ems)
}

///|
/// Returns the maximum width of TextView in terms of ems or -1 if the maximum width was set using `#setMaxWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxEms()>
pub fn SearchView_SearchAutoComplete::max_ems(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().max_ems()
}

///|
/// Sets the width of the TextView to be at most `maxPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxWidth(int)>
pub fn SearchView_SearchAutoComplete::set_max_width(
  self : SearchView_SearchAutoComplete,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_width(max_pixels)
}

///|
/// Returns the maximum width of TextView in terms of pixels or -1 if the maximum width was set using `#setMaxEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxWidth()>
pub fn SearchView_SearchAutoComplete::max_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().max_width()
}

///|
/// Sets the width of the TextView to be exactly `ems` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEms(int)>
pub fn SearchView_SearchAutoComplete::set_ems(
  self : SearchView_SearchAutoComplete,
  ems : Int32,
) -> Unit {
  self.as_text_view().set_ems(ems)
}

///|
/// Sets the width of the TextView to be exactly `pixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setWidth(int)>
pub fn SearchView_SearchAutoComplete::set_width(
  self : SearchView_SearchAutoComplete,
  pixels : Int32,
) -> Unit {
  self.as_text_view().set_width(pixels)
}

///|
/// Sets line spacing for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineSpacing(float,%20float)>
pub fn SearchView_SearchAutoComplete::set_line_spacing(
  self : SearchView_SearchAutoComplete,
  add : Float,
  mult : Float,
) -> Unit {
  self.as_text_view().set_line_spacing(add, mult)
}

///|
/// Gets the line spacing multiplier
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingMultiplier()>
pub fn SearchView_SearchAutoComplete::line_spacing_multiplier(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().line_spacing_multiplier()
}

///|
/// Gets the line spacing extra space
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingExtra()>
pub fn SearchView_SearchAutoComplete::line_spacing_extra(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().line_spacing_extra()
}

///|
/// Sets an explicit line height for this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int)>
pub fn SearchView_SearchAutoComplete::set_line_height(
  self : SearchView_SearchAutoComplete,
  line_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height(line_height)
}

///|
/// Sets an explicit line height to a given unit and value for this TextView.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int,%20float)>
pub fn SearchView_SearchAutoComplete::set_line_height_float(
  self : SearchView_SearchAutoComplete,
  unit : Int32,
  line_height : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height_float(unit, line_height)
}

///|
/// Set Highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlights(android.text.Highlights)>
pub fn[T : @AndroidText.IsHighlights] SearchView_SearchAutoComplete::set_highlights(
  self : SearchView_SearchAutoComplete,
  highlights : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_highlights(highlights)
}

///|
/// Returns highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlights()>
pub fn SearchView_SearchAutoComplete::highlights(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.Highlights? raise @JniRuntime.JniError {
  self.as_text_view().highlights()
}

///|
/// Sets the search result ranges with flatten range representation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlights(int[])>
pub fn SearchView_SearchAutoComplete::set_search_result_highlights(
  self : SearchView_SearchAutoComplete,
  ranges : @JniRuntime.JIntArray?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlights(ranges)
}

///|
/// Gets the current search result ranges.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlights()>
pub fn SearchView_SearchAutoComplete::search_result_highlights(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlights()
}

///|
/// Sets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultIndex(int)>
pub fn SearchView_SearchAutoComplete::set_focused_search_result_index(
  self : SearchView_SearchAutoComplete,
  index : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_index(index)
}

///|
/// Gets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultIndex()>
pub fn SearchView_SearchAutoComplete::focused_search_result_index(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_index()
}

///|
/// Sets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlightColor(int)>
pub fn SearchView_SearchAutoComplete::set_search_result_highlight_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlight_color(color)
}

///|
/// Gets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlightColor()>
pub fn SearchView_SearchAutoComplete::search_result_highlight_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlight_color()
}

///|
/// Sets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultHighlightColor(int)>
pub fn SearchView_SearchAutoComplete::set_focused_search_result_highlight_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_highlight_color(color)
}

///|
/// Gets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultHighlightColor()>
pub fn SearchView_SearchAutoComplete::focused_search_result_highlight_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_highlight_color()
}

///|
/// Convenience method to append the specified text to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::append(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  self.as_text_view().append(text)
}

///|
/// Convenience method to append the specified text slice to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::append_int_int(
  self : SearchView_SearchAutoComplete,
  text : T,
  start : Int32,
  end : Int32,
) -> Unit {
  self.as_text_view().append_int_int(text, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#drawableHotspotChanged(float,%20float)>
pub fn SearchView_SearchAutoComplete::drawable_hotspot_changed(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Unit {
  self.as_text_view().drawable_hotspot_changed(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSaveInstanceState()>
pub fn SearchView_SearchAutoComplete::on_save_instance_state(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.Parcelable? {
  self.as_text_view().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] SearchView_SearchAutoComplete::on_restore_instance_state(
  self : SearchView_SearchAutoComplete,
  state : T,
) -> Unit {
  self.as_text_view().on_restore_instance_state(state)
}

///|
/// Control whether this text view saves its entire text contents when freezing to an icicle, in addition to dynamic state such as cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFreezesText(boolean)>
pub fn SearchView_SearchAutoComplete::set_freezes_text(
  self : SearchView_SearchAutoComplete,
  freezes_text : Bool,
) -> Unit {
  self.as_text_view().set_freezes_text(freezes_text)
}

///|
/// Sets the Factory used to create new `Editable Editables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEditableFactory(android.text.Editable.Factory)>
pub fn[T : @AndroidText.IsEditable_Factory] SearchView_SearchAutoComplete::set_editable_factory(
  self : SearchView_SearchAutoComplete,
  factory : T,
) -> Unit {
  self.as_text_view().set_editable_factory(factory)
}

///|
/// Sets the Factory used to create new `Spannable Spannables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSpannableFactory(android.text.Spannable.Factory)>
pub fn[T : @AndroidText.IsSpannable_Factory] SearchView_SearchAutoComplete::set_spannable_factory(
  self : SearchView_SearchAutoComplete,
  factory : T,
) -> Unit {
  self.as_text_view().set_spannable_factory(factory)
}

///|
/// Sets the text to be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_text(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  self.as_text_view().set_text(text)
}

///|
/// Sets the text to be displayed but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_text_keep_state(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  self.as_text_view().set_text_keep_state(text)
}

///|
/// Sets the TextView to display the specified slice of the specified char array.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(char[],%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_text_array_char_int_int(
  self : SearchView_SearchAutoComplete,
  text : @JniRuntime.JCharArray,
  start : Int32,
  len : Int32,
) -> Unit {
  self.as_text_view().set_text_array_char_int_int(text, start, len)
}

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType` but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsTextView_BufferType] SearchView_SearchAutoComplete::set_text_keep_state_buffer_type(
  self : SearchView_SearchAutoComplete,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_text_view().set_text_keep_state_buffer_type(text, type_)
}

///|
/// Sets the text to be displayed using a string resource identifier.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int)>
pub fn SearchView_SearchAutoComplete::set_text_int(
  self : SearchView_SearchAutoComplete,
  resid : Int32,
) -> Unit {
  self.as_text_view().set_text_int(resid)
}

///|
/// Sets the text to be displayed using a string resource identifier and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int,%20android.widget.TextView.BufferType)>
pub fn[T : @AndroidWidget.IsTextView_BufferType] SearchView_SearchAutoComplete::set_text_int_buffer_type(
  self : SearchView_SearchAutoComplete,
  resid : Int32,
  type_ : T,
) -> Unit {
  self.as_text_view().set_text_int_buffer_type(resid, type_)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_hint(
  self : SearchView_SearchAutoComplete,
  hint : T,
) -> Unit {
  self.as_text_view().set_hint(hint)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty, from a resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(int)>
pub fn SearchView_SearchAutoComplete::set_hint_int(
  self : SearchView_SearchAutoComplete,
  resid : Int32,
) -> Unit {
  self.as_text_view().set_hint_int(resid)
}

///|
/// Returns the hint that is displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHint()>
pub fn SearchView_SearchAutoComplete::hint(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_text_view().hint()
}

///|
/// Returns if the text is constrained to a single horizontally scrolling line ignoring new line characters instead of letting it wrap onto multiple lines.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSingleLine()>
pub fn SearchView_SearchAutoComplete::is_single_line(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_single_line()
}

///|
/// Set the type of the content with a constant as defined for `EditorInfo#inputType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputType(int)>
pub fn SearchView_SearchAutoComplete::set_input_type(
  self : SearchView_SearchAutoComplete,
  type_ : Int32,
) -> Unit {
  self.as_text_view().set_input_type(type_)
}

///|
/// Directly change the content type integer of the text view, without modifying any other state.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setRawInputType(int)>
pub fn SearchView_SearchAutoComplete::set_raw_input_type(
  self : SearchView_SearchAutoComplete,
  type_ : Int32,
) -> Unit {
  self.as_text_view().set_raw_input_type(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillHints()>
pub fn SearchView_SearchAutoComplete::autofill_hints(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_text_view().autofill_hints()
}

///|
/// Get the type of the editable content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputType()>
pub fn SearchView_SearchAutoComplete::input_type(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().input_type()
}

///|
/// Change the editor type integer associated with the text view, which is reported to an Input Method Editor (IME) with `EditorInfo#imeOptions` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeOptions(int)>
pub fn SearchView_SearchAutoComplete::set_ime_options(
  self : SearchView_SearchAutoComplete,
  ime_options : Int32,
) -> Unit {
  self.as_text_view().set_ime_options(ime_options)
}

///|
/// Get the type of the Input Method Editor (IME).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeOptions()>
pub fn SearchView_SearchAutoComplete::ime_options(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().ime_options()
}

///|
/// Change the custom IME action associated with the text view, which will be reported to an IME with `EditorInfo#actionLabel` and `EditorInfo#actionId` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeActionLabel(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_ime_action_label(
  self : SearchView_SearchAutoComplete,
  label : T,
  action_id : Int32,
) -> Unit {
  self.as_text_view().set_ime_action_label(label, action_id)
}

///|
/// Get the IME action label previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionLabel()>
pub fn SearchView_SearchAutoComplete::ime_action_label(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_text_view().ime_action_label()
}

///|
/// Get the IME action ID previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionId()>
pub fn SearchView_SearchAutoComplete::ime_action_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().ime_action_id()
}

///|
/// Set a special listener to be called when an action is performed on the text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setOnEditorActionListener(android.widget.TextView.OnEditorActionListener)>
pub fn[T : @AndroidWidget.IsTextView_OnEditorActionListener] SearchView_SearchAutoComplete::set_on_editor_action_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_text_view().set_on_editor_action_listener(l)
}

///|
/// Called when an attached input method calls `InputConnection#performEditorAction(int)` InputConnection.performEditorAction()} for this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEditorAction(int)>
pub fn SearchView_SearchAutoComplete::on_editor_action(
  self : SearchView_SearchAutoComplete,
  action_code : Int32,
) -> Unit {
  self.as_text_view().on_editor_action(action_code)
}

///|
/// Set the private content type of the text, which is the `EditorInfo#privateImeOptions EditorInfo.privateImeOptions` field that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPrivateImeOptions(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_private_ime_options(
  self : SearchView_SearchAutoComplete,
  type_ : String,
) -> Unit {
  self.as_text_view().set_private_ime_options(type_)
}

///|
/// Get the private type of the content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPrivateImeOptions()>
pub fn SearchView_SearchAutoComplete::private_ime_options(
  self : SearchView_SearchAutoComplete,
) -> String? {
  self.as_text_view().private_ime_options()
}

///|
/// Set the extra input data of the text, which is the `EditorInfo#extras TextBoxAttribute.extras` Bundle that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputExtras(int)>
pub fn SearchView_SearchAutoComplete::set_input_extras(
  self : SearchView_SearchAutoComplete,
  xml_res_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_input_extras(xml_res_id)
}

///|
/// Retrieve the input extras currently associated with the text view, which can be viewed as well as modified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputExtras(boolean)>
pub fn SearchView_SearchAutoComplete::get_input_extras(
  self : SearchView_SearchAutoComplete,
  create : Bool,
) -> @AndroidOs.Bundle? {
  self.as_text_view().get_input_extras(create)
}

///|
/// Change "hint" locales associated with the text view, which will be reported to an IME with `EditorInfo#hintLocales` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeHintLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] SearchView_SearchAutoComplete::set_ime_hint_locales(
  self : SearchView_SearchAutoComplete,
  hint_locales : T?,
) -> Unit {
  self.as_text_view().set_ime_hint_locales(hint_locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeHintLocales()>
pub fn SearchView_SearchAutoComplete::ime_hint_locales(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.LocaleList? {
  self.as_text_view().ime_hint_locales()
}

///|
/// Returns the error message that was set to be displayed with `#setError`, or null if no error was set or if it the error was cleared by the widget after user input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getError()>
pub fn SearchView_SearchAutoComplete::error(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_text_view().error()
}

///|
/// Sets the right-hand compound drawable of the TextView to the "error" icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_error(
  self : SearchView_SearchAutoComplete,
  error : T,
) -> Unit {
  self.as_text_view().set_error(error)
}

///|
/// Sets the right-hand compound drawable of the TextView to the specified icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_error_drawable(
  self : SearchView_SearchAutoComplete,
  error : T0,
  icon : T1,
) -> Unit {
  self.as_text_view().set_error_drawable(error, icon)
}

///|
/// Sets the list of input filters that will be used if the buffer is Editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFilters(android.text.InputFilter[])>
pub fn SearchView_SearchAutoComplete::set_filters(
  self : SearchView_SearchAutoComplete,
  filters : @JniRuntime.JObjectArray[@AndroidText.InputFilter],
) -> Unit {
  self.as_text_view().set_filters(filters)
}

///|
/// Returns the current list of input filters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFilters()>
pub fn SearchView_SearchAutoComplete::filters(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@AndroidText.InputFilter]? {
  self.as_text_view().filters()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPreDraw()>
pub fn SearchView_SearchAutoComplete::on_pre_draw(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().on_pre_draw()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScreenStateChanged(int)>
pub fn SearchView_SearchAutoComplete::on_screen_state_changed(
  self : SearchView_SearchAutoComplete,
  screen_state : Int32,
) -> Unit {
  self.as_text_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isPaddingOffsetRequired()>
pub fn SearchView_SearchAutoComplete::is_padding_offset_required(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().is_padding_offset_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftPaddingOffset()>
pub fn SearchView_SearchAutoComplete::left_padding_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().left_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTopPaddingOffset()>
pub fn SearchView_SearchAutoComplete::top_padding_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().top_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBottomPaddingOffset()>
pub fn SearchView_SearchAutoComplete::bottom_padding_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().bottom_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightPaddingOffset()>
pub fn SearchView_SearchAutoComplete::right_padding_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().right_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::verify_drawable(
  self : SearchView_SearchAutoComplete,
  who : T,
) -> Bool {
  self.as_text_view().verify_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#jumpDrawablesToCurrentState()>
pub fn SearchView_SearchAutoComplete::jump_drawables_to_current_state(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::invalidate_drawable(
  self : SearchView_SearchAutoComplete,
  drawable : T,
) -> Unit {
  self.as_text_view().invalidate_drawable(drawable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasOverlappingRendering()>
pub fn SearchView_SearchAutoComplete::has_overlapping_rendering(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().has_overlapping_rendering()
}

///|
/// Returns the state of the `textIsSelectable` flag (See `#setTextIsSelectable setTextIsSelectable()`).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isTextSelectable()>
pub fn SearchView_SearchAutoComplete::is_text_selectable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().is_text_selectable()
}

///|
/// Sets whether the content of this view is selectable by the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextIsSelectable(boolean)>
pub fn SearchView_SearchAutoComplete::set_text_is_selectable(
  self : SearchView_SearchAutoComplete,
  selectable : Bool,
) -> Unit {
  self.as_text_view().set_text_is_selectable(selectable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateDrawableState(int)>
pub fn SearchView_SearchAutoComplete::on_create_drawable_state(
  self : SearchView_SearchAutoComplete,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_text_view().on_create_drawable_state(extra_space)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SearchView_SearchAutoComplete::on_draw(
  self : SearchView_SearchAutoComplete,
  canvas : T,
) -> Unit {
  self.as_text_view().on_draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_focused_rect(
  self : SearchView_SearchAutoComplete,
  r : T,
) -> Unit {
  self.as_text_view().get_focused_rect(r)
}

///|
/// Return the number of lines of text, or 0 if the internal Layout has not been built.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineCount()>
pub fn SearchView_SearchAutoComplete::line_count(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().line_count()
}

///|
/// Return the baseline for the specified line (0...getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_line_bounds(
  self : SearchView_SearchAutoComplete,
  line : Int32,
  bounds : T,
) -> Int32 {
  self.as_text_view().get_line_bounds(line, bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBaseline()>
pub fn SearchView_SearchAutoComplete::baseline(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().baseline()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_resolve_pointer_icon(
  self : SearchView_SearchAutoComplete,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_text_view().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_multiple(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCheckIsTextEditor()>
pub fn SearchView_SearchAutoComplete::on_check_is_text_editor(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().on_check_is_text_editor()
}

///|
/// If this TextView contains editable content, extract a portion of it based on the information in request in to outText.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#extractText(android.view.inputmethod.ExtractedTextRequest,%20android.view.inputmethod.ExtractedText)>
pub fn[
  T0 : @AndroidViewInputmethod.IsExtractedTextRequest,
  T1 : @AndroidViewInputmethod.IsExtractedText,
] SearchView_SearchAutoComplete::extract_text(
  self : SearchView_SearchAutoComplete,
  request : T0,
  out_text : T1,
) -> Bool {
  self.as_text_view().extract_text(request, out_text)
}

///|
/// Apply to this text view the given extracted text, as previously returned by `#extractText(ExtractedTextRequest, ExtractedText)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setExtractedText(android.view.inputmethod.ExtractedText)>
pub fn[T : @AndroidViewInputmethod.IsExtractedText] SearchView_SearchAutoComplete::set_extracted_text(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  self.as_text_view().set_extracted_text(text)
}

///|
/// Called by the framework in response to a text auto-correction (such as fixing a typo using a dictionary) from the current input method, provided by it calling `InputConnection#commitCorrection(CorrectionInfo) InputConnec`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCorrectionInfo] SearchView_SearchAutoComplete::on_commit_correction(
  self : SearchView_SearchAutoComplete,
  info : T,
) -> Unit {
  self.as_text_view().on_commit_correction(info)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#beginBatchEdit()>
pub fn SearchView_SearchAutoComplete::begin_batch_edit(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().begin_batch_edit()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#endBatchEdit()>
pub fn SearchView_SearchAutoComplete::end_batch_edit(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().end_batch_edit()
}

///|
/// Called by the framework in response to a request to begin a batch of edit operations through a call to link `#beginBatchEdit()`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onBeginBatchEdit()>
pub fn SearchView_SearchAutoComplete::on_begin_batch_edit(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().on_begin_batch_edit()
}

///|
/// Called by the framework in response to a request to end a batch of edit operations through a call to link `#endBatchEdit`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEndBatchEdit()>
pub fn SearchView_SearchAutoComplete::on_end_batch_edit(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().on_end_batch_edit()
}

///|
/// Called by the framework in response to a private command from the current method, provided by it calling `InputConnection#performPrivateCommand` InputConnection.performPrivateCommand()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPrivateIMECommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SearchView_SearchAutoComplete::on_private_ime_command(
  self : SearchView_SearchAutoComplete,
  action : String,
  data : T,
) -> Bool {
  self.as_text_view().on_private_ime_command(action, data)
}

///|
/// Set whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setIncludeFontPadding(boolean)>
pub fn SearchView_SearchAutoComplete::set_include_font_padding(
  self : SearchView_SearchAutoComplete,
  includepad : Bool,
) -> Unit {
  self.as_text_view().set_include_font_padding(includepad)
}

///|
/// Gets whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getIncludeFontPadding()>
pub fn SearchView_SearchAutoComplete::include_font_padding(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().include_font_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onMeasure(int,%20int)>
pub fn SearchView_SearchAutoComplete::on_measure(
  self : SearchView_SearchAutoComplete,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_text_view().on_measure(width_measure_spec, height_measure_spec)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::on_layout(
  self : SearchView_SearchAutoComplete,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().on_layout(changed, left, top, right, bottom)
}

///|
/// Move the point, specified by the offset, into the view if it is needed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int)>
pub fn SearchView_SearchAutoComplete::bring_point_into_view(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
) -> Bool {
  self.as_text_view().bring_point_into_view(offset)
}

///|
/// Move the insertion position of the given offset into visible area of the View.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int,%20boolean)>
pub fn SearchView_SearchAutoComplete::bring_point_into_view_bool(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
  request_rect_without_focus : Bool,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_text_view()
  .bring_point_into_view_bool(offset, request_rect_without_focus)
}

///|
/// Move the cursor, if needed, so that it is at an offset that is visible to the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#moveCursorToVisibleOffset()>
pub fn SearchView_SearchAutoComplete::move_cursor_to_visible_offset(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().move_cursor_to_visible_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeScroll()>
pub fn SearchView_SearchAutoComplete::compute_scroll(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().compute_scroll()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#debug(int)>
pub fn SearchView_SearchAutoComplete::debug(
  self : SearchView_SearchAutoComplete,
  depth : Int32,
) -> Unit {
  self.as_text_view().debug(depth)
}

///|
/// Convenience for `Selection#getSelectionStart`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionStart()>
pub fn SearchView_SearchAutoComplete::selection_start(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().selection_start()
}

///|
/// Convenience for `Selection#getSelectionEnd`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionEnd()>
pub fn SearchView_SearchAutoComplete::selection_end(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().selection_end()
}

///|
/// Return true iff there is a selection of nonzero length inside this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasSelection()>
pub fn SearchView_SearchAutoComplete::has_selection(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().has_selection()
}

///|
/// Sets the properties of this field (lines, horizontally scrolling, transformation method) to be for a single-line input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine()>
pub fn SearchView_SearchAutoComplete::set_single_line(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().set_single_line()
}

///|
/// Sets the properties of this field to transform input to ALL CAPS display.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAllCaps(boolean)>
pub fn SearchView_SearchAutoComplete::set_all_caps(
  self : SearchView_SearchAutoComplete,
  all_caps : Bool,
) -> Unit {
  self.as_text_view().set_all_caps(all_caps)
}

///|
/// Checks whether the transformation method applied to this TextView is set to ALL CAPS.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAllCaps()>
pub fn SearchView_SearchAutoComplete::is_all_caps(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_all_caps()
}

///|
/// If true, sets the properties of this field (number of lines, horizontally scrolling, transformation method) to be for a single-line input; if false, restores these to the default conditions.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine(boolean)>
pub fn SearchView_SearchAutoComplete::set_single_line_bool(
  self : SearchView_SearchAutoComplete,
  single_line : Bool,
) -> Unit {
  self.as_text_view().set_single_line_bool(single_line)
}

///|
/// Sets how many times to repeat the marquee animation.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMarqueeRepeatLimit(int)>
pub fn SearchView_SearchAutoComplete::set_marquee_repeat_limit(
  self : SearchView_SearchAutoComplete,
  marquee_limit : Int32,
) -> Unit {
  self.as_text_view().set_marquee_repeat_limit(marquee_limit)
}

///|
/// Gets the number of times the marquee animation is repeated.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMarqueeRepeatLimit()>
pub fn SearchView_SearchAutoComplete::marquee_repeat_limit(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().marquee_repeat_limit()
}

///|
/// Returns where, if anywhere, words that are longer than the view is wide should be ellipsized.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEllipsize()>
pub fn SearchView_SearchAutoComplete::ellipsize(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.TextUtils_TruncateAt? {
  self.as_text_view().ellipsize()
}

///|
/// Set the TextView so that when it takes focus, all the text is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelectAllOnFocus(boolean)>
pub fn SearchView_SearchAutoComplete::set_select_all_on_focus(
  self : SearchView_SearchAutoComplete,
  select_all_on_focus : Bool,
) -> Unit {
  self.as_text_view().set_select_all_on_focus(select_all_on_focus)
}

///|
/// Set whether the cursor is visible.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCursorVisible(boolean)>
pub fn SearchView_SearchAutoComplete::set_cursor_visible(
  self : SearchView_SearchAutoComplete,
  visible : Bool,
) -> Unit {
  self.as_text_view().set_cursor_visible(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isCursorVisible()>
pub fn SearchView_SearchAutoComplete::is_cursor_visible(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().is_cursor_visible()
}

///|
/// This method is called when the text is changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::on_text_changed_hook(
  self : SearchView_SearchAutoComplete,
  text : T,
  start : Int32,
  length_before : Int32,
  length_after : Int32,
) -> Unit {
  self
  .as_text_view()
  .on_text_changed_hook(text, start, length_before, length_after)
}

///|
/// This method is called when the selection has changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSelectionChanged(int,%20int)>
pub fn SearchView_SearchAutoComplete::on_selection_changed(
  self : SearchView_SearchAutoComplete,
  sel_start : Int32,
  sel_end : Int32,
) -> Unit {
  self.as_text_view().on_selection_changed(sel_start, sel_end)
}

///|
/// Adds a TextWatcher to the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] SearchView_SearchAutoComplete::add_text_changed_listener(
  self : SearchView_SearchAutoComplete,
  watcher : T,
) -> Unit {
  self.as_text_view().add_text_changed_listener(watcher)
}

///|
/// Removes the specified TextWatcher from the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#removeTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] SearchView_SearchAutoComplete::remove_text_changed_listener(
  self : SearchView_SearchAutoComplete,
  watcher : T,
) -> Unit {
  self.as_text_view().remove_text_changed_listener(watcher)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SearchView_SearchAutoComplete::on_visibility_changed(
  self : SearchView_SearchAutoComplete,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_text_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityAggregated(boolean)>
pub fn SearchView_SearchAutoComplete::on_visibility_aggregated(
  self : SearchView_SearchAutoComplete,
  is_visible : Bool,
) -> Unit {
  self.as_text_view().on_visibility_aggregated(is_visible)
}

///|
/// Use `BaseInputConnection#removeComposingSpans` BaseInputConnection.removeComposingSpans()} to remove any IME composing state from this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#clearComposingText()>
pub fn SearchView_SearchAutoComplete::clear_composing_text(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().clear_composing_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelected(boolean)>
pub fn SearchView_SearchAutoComplete::set_selected(
  self : SearchView_SearchAutoComplete,
  selected : Bool,
) -> Unit {
  self.as_text_view().set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_touch_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_text_view().on_touch_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_generic_motion_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_text_view().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] SearchView_SearchAutoComplete::on_create_context_menu(
  self : SearchView_SearchAutoComplete,
  menu : T,
) -> Unit {
  self.as_text_view().on_create_context_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu()>
pub fn SearchView_SearchAutoComplete::show_context_menu(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().show_context_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu(float,%20float)>
pub fn SearchView_SearchAutoComplete::show_context_menu_float_float(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Bool {
  self.as_text_view().show_context_menu_float_float(x, y)
}

///|
/// Returns true, only while processing a touch gesture, if the initial touch down event caused focus to move to the text view and as a result its selection changed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#didTouchFocusSelect()>
pub fn SearchView_SearchAutoComplete::did_touch_focus_select(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().did_touch_focus_select()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#cancelLongPress()>
pub fn SearchView_SearchAutoComplete::cancel_long_press(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_text_view().cancel_long_press()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_trackball_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_text_view().on_trackball_event(event)
}

///|
/// Sets the Scroller used for producing a scrolling animation
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setScroller(android.widget.Scroller)>
pub fn[T : @AndroidWidget.IsScroller] SearchView_SearchAutoComplete::set_scroller(
  self : SearchView_SearchAutoComplete,
  s : T,
) -> Unit {
  self.as_text_view().set_scroller(s)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftFadingEdgeStrength()>
pub fn SearchView_SearchAutoComplete::left_fading_edge_strength(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().left_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightFadingEdgeStrength()>
pub fn SearchView_SearchAutoComplete::right_fading_edge_strength(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_text_view().right_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeHorizontalScrollRange()>
pub fn SearchView_SearchAutoComplete::compute_horizontal_scroll_range(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compute_horizontal_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollRange()>
pub fn SearchView_SearchAutoComplete::compute_vertical_scroll_range(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollExtent()>
pub fn SearchView_SearchAutoComplete::compute_vertical_scroll_extent(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_extent()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/widget/TextView#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::find_views_with_text(
  self : SearchView_SearchAutoComplete,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  self.as_text_view().find_views_with_text(out_views, searched, flags)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAutoHandwritingEnabled()>
pub fn SearchView_SearchAutoComplete::is_auto_handwriting_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_auto_handwriting_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] SearchView_SearchAutoComplete::autofill_autofill_value(
  self : SearchView_SearchAutoComplete,
  value : T,
) -> Unit {
  self.as_text_view().autofill_autofill_value(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillType()>
pub fn SearchView_SearchAutoComplete::autofill_type(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_text_view().autofill_type()
}

///|
/// Gets the `TextView`'s current text for AutoFill.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillValue()>
pub fn SearchView_SearchAutoComplete::autofill_value(
  self : SearchView_SearchAutoComplete,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_text_view().autofill_value()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
  T2 : @AndroidOs.IsBundle,
] SearchView_SearchAutoComplete::add_extra_data_to_accessibility_node_info(
  self : SearchView_SearchAutoComplete,
  info : T0,
  extra_data_key : String,
  arguments : T2,
) -> Unit {
  self
  .as_text_view()
  .add_extra_data_to_accessibility_node_info(info, extra_data_key, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#sendAccessibilityEventUnchecked(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] SearchView_SearchAutoComplete::send_accessibility_event_unchecked(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Unit {
  self.as_text_view().send_accessibility_event_unchecked(event)
}

///|
/// Returns whether this text view is a current input method target.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isInputMethodTarget()>
pub fn SearchView_SearchAutoComplete::is_input_method_target(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().is_input_method_target()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#performLongClick()>
pub fn SearchView_SearchAutoComplete::perform_long_click(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().perform_long_click()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::on_scroll_changed(
  self : SearchView_SearchAutoComplete,
  horiz : Int32,
  vert : Int32,
  old_horiz : Int32,
  old_vert : Int32,
) -> Unit {
  self.as_text_view().on_scroll_changed(horiz, vert, old_horiz, old_vert)
}

///|
/// Return whether or not suggestions are enabled on this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSuggestionsEnabled()>
pub fn SearchView_SearchAutoComplete::is_suggestions_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_text_view().is_suggestions_enabled()
}

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text insertion is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomInsertionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SearchView_SearchAutoComplete::set_custom_insertion_action_mode_callback(
  self : SearchView_SearchAutoComplete,
  action_mode_callback : T,
) -> Unit {
  self
  .as_text_view()
  .set_custom_insertion_action_mode_callback(action_mode_callback)
}

///|
/// Retrieves the value set in `#setCustomInsertionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomInsertionActionModeCallback()>
pub fn SearchView_SearchAutoComplete::custom_insertion_action_mode_callback(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ActionMode_Callback? {
  self.as_text_view().custom_insertion_action_mode_callback()
}

///|
/// Sets the `TextClassifier` for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextClassifier(android.view.textclassifier.TextClassifier)>
pub fn[T : @AndroidViewTextclassifier.IsTextClassifier] SearchView_SearchAutoComplete::set_text_classifier(
  self : SearchView_SearchAutoComplete,
  text_classifier : T?,
) -> Unit {
  self.as_text_view().set_text_classifier(text_classifier)
}

///|
/// Returns the `TextClassifier` used by this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextClassifier()>
pub fn SearchView_SearchAutoComplete::text_classifier(
  self : SearchView_SearchAutoComplete,
) -> @AndroidViewTextclassifier.TextClassifier {
  self.as_text_view().text_classifier()
}

///|
/// Get the character offset closest to the specified absolute position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getOffsetForPosition(float,%20float)>
pub fn SearchView_SearchAutoComplete::get_offset_for_position(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Int32 {
  self.as_text_view().get_offset_for_position(x, y)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] SearchView_SearchAutoComplete::on_drag_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_text_view().on_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRtlPropertiesChanged(int)>
pub fn SearchView_SearchAutoComplete::on_rtl_properties_changed(
  self : SearchView_SearchAutoComplete,
  layout_direction : Int32,
) -> Unit {
  self.as_text_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Returns resolved `TextDirectionHeuristic` that will be used for text layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextDirectionHeuristic()>
pub fn SearchView_SearchAutoComplete::text_direction_heuristic(
  self : SearchView_SearchAutoComplete,
) -> @AndroidText.TextDirectionHeuristic raise @JniRuntime.JniError {
  self.as_text_view().text_direction_heuristic()
}

///|
/// Default `TextView` implementation for receiving content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] SearchView_SearchAutoComplete::on_receive_content(
  self : SearchView_SearchAutoComplete,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_text_view().on_receive_content(payload)
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] SearchView_SearchAutoComplete::on_create_view_translation_request(
  self : SearchView_SearchAutoComplete,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_text_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn SearchView_SearchAutoComplete::get_attribute_resolution_stack(
  self : SearchView_SearchAutoComplete,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn SearchView_SearchAutoComplete::attribute_source_resource_map(
  self : SearchView_SearchAutoComplete,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn SearchView_SearchAutoComplete::explicit_style(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn SearchView_SearchAutoComplete::is_showing_layout_bounds(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] SearchView_SearchAutoComplete::save_attribute_data_for_styleable(
  self : SearchView_SearchAutoComplete,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn SearchView_SearchAutoComplete::to_string_(
  self : SearchView_SearchAutoComplete,
) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn SearchView_SearchAutoComplete::vertical_fading_edge_length(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn SearchView_SearchAutoComplete::set_fading_edge_length(
  self : SearchView_SearchAutoComplete,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn SearchView_SearchAutoComplete::clear_pending_credential_request(
  self : SearchView_SearchAutoComplete,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] SearchView_SearchAutoComplete::set_pending_credential_request(
  self : SearchView_SearchAutoComplete,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn SearchView_SearchAutoComplete::horizontal_fading_edge_length(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn SearchView_SearchAutoComplete::vertical_scrollbar_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn SearchView_SearchAutoComplete::horizontal_scrollbar_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_vertical_scrollbar_thumb_drawable(
  self : SearchView_SearchAutoComplete,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_vertical_scrollbar_track_drawable(
  self : SearchView_SearchAutoComplete,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_horizontal_scrollbar_thumb_drawable(
  self : SearchView_SearchAutoComplete,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_horizontal_scrollbar_track_drawable(
  self : SearchView_SearchAutoComplete,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn SearchView_SearchAutoComplete::vertical_scrollbar_thumb_drawable(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn SearchView_SearchAutoComplete::vertical_scrollbar_track_drawable(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn SearchView_SearchAutoComplete::horizontal_scrollbar_thumb_drawable(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn SearchView_SearchAutoComplete::horizontal_scrollbar_track_drawable(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn SearchView_SearchAutoComplete::set_vertical_scrollbar_position(
  self : SearchView_SearchAutoComplete,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn SearchView_SearchAutoComplete::vertical_scrollbar_position(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_indicators(
  self : SearchView_SearchAutoComplete,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn SearchView_SearchAutoComplete::set_scroll_indicators_int(
  self : SearchView_SearchAutoComplete,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn SearchView_SearchAutoComplete::scroll_indicators(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] SearchView_SearchAutoComplete::set_on_scroll_change_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] SearchView_SearchAutoComplete::set_on_focus_change_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] SearchView_SearchAutoComplete::add_on_layout_change_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] SearchView_SearchAutoComplete::remove_on_layout_change_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] SearchView_SearchAutoComplete::add_on_attach_state_change_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] SearchView_SearchAutoComplete::remove_on_attach_state_change_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn SearchView_SearchAutoComplete::on_focus_change_listener(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn SearchView_SearchAutoComplete::has_on_click_listeners(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] SearchView_SearchAutoComplete::set_on_long_click_listener(
  self : SearchView_SearchAutoComplete,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn SearchView_SearchAutoComplete::has_on_long_click_listeners(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] SearchView_SearchAutoComplete::set_on_context_click_listener(
  self : SearchView_SearchAutoComplete,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] SearchView_SearchAutoComplete::set_on_create_context_menu_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn SearchView_SearchAutoComplete::perform_click(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn SearchView_SearchAutoComplete::call_on_click(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn SearchView_SearchAutoComplete::perform_long_click_float_float(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn SearchView_SearchAutoComplete::perform_context_click_float_float(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn SearchView_SearchAutoComplete::perform_context_click(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] SearchView_SearchAutoComplete::start_action_mode(
  self : SearchView_SearchAutoComplete,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] SearchView_SearchAutoComplete::start_action_mode_int(
  self : SearchView_SearchAutoComplete,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] SearchView_SearchAutoComplete::set_on_key_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] SearchView_SearchAutoComplete::set_on_touch_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] SearchView_SearchAutoComplete::set_on_generic_motion_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] SearchView_SearchAutoComplete::set_on_hover_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] SearchView_SearchAutoComplete::set_on_drag_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn SearchView_SearchAutoComplete::set_reveal_on_focus_hint(
  self : SearchView_SearchAutoComplete,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn SearchView_SearchAutoComplete::reveal_on_focus_hint(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::request_rectangle_on_screen(
  self : SearchView_SearchAutoComplete,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::request_rectangle_on_screen_bool(
  self : SearchView_SearchAutoComplete,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn SearchView_SearchAutoComplete::clear_focus(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn SearchView_SearchAutoComplete::has_focus(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn SearchView_SearchAutoComplete::has_focusable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn SearchView_SearchAutoComplete::has_explicit_focusable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_accessibility_pane_title(
  self : SearchView_SearchAutoComplete,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn SearchView_SearchAutoComplete::accessibility_pane_title(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn SearchView_SearchAutoComplete::send_accessibility_event(
  self : SearchView_SearchAutoComplete,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::announce_for_accessibility(
  self : SearchView_SearchAutoComplete,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::on_provide_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::on_provide_autofill_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::on_provide_content_capture_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::on_provide_virtual_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::on_provide_autofill_virtual_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] SearchView_SearchAutoComplete::set_on_receive_content_listener(
  self : SearchView_SearchAutoComplete,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] SearchView_SearchAutoComplete::perform_receive_content(
  self : SearchView_SearchAutoComplete,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn SearchView_SearchAutoComplete::receive_content_mime_types(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SearchView_SearchAutoComplete::autofill(
  self : SearchView_SearchAutoComplete,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn SearchView_SearchAutoComplete::autofill_id(
  self : SearchView_SearchAutoComplete,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn SearchView_SearchAutoComplete::pending_credential_request(
  self : SearchView_SearchAutoComplete,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn SearchView_SearchAutoComplete::pending_credential_callback(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] SearchView_SearchAutoComplete::set_autofill_id(
  self : SearchView_SearchAutoComplete,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn SearchView_SearchAutoComplete::important_for_autofill(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn SearchView_SearchAutoComplete::set_important_for_autofill(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn SearchView_SearchAutoComplete::is_important_for_autofill(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn SearchView_SearchAutoComplete::set_content_sensitivity(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn SearchView_SearchAutoComplete::content_sensitivity(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn SearchView_SearchAutoComplete::is_content_sensitive(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn SearchView_SearchAutoComplete::important_for_content_capture(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn SearchView_SearchAutoComplete::set_important_for_content_capture(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn SearchView_SearchAutoComplete::is_important_for_content_capture(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] SearchView_SearchAutoComplete::set_content_capture_session(
  self : SearchView_SearchAutoComplete,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn SearchView_SearchAutoComplete::content_capture_session(
  self : SearchView_SearchAutoComplete,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::dispatch_provide_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] SearchView_SearchAutoComplete::dispatch_provide_autofill_structure(
  self : SearchView_SearchAutoComplete,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn SearchView_SearchAutoComplete::is_visible_to_user_for_autofill(
  self : SearchView_SearchAutoComplete,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn SearchView_SearchAutoComplete::accessibility_delegate(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] SearchView_SearchAutoComplete::set_accessibility_delegate(
  self : SearchView_SearchAutoComplete,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn SearchView_SearchAutoComplete::state_description(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn SearchView_SearchAutoComplete::content_description(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_state_description(
  self : SearchView_SearchAutoComplete,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_content_description(
  self : SearchView_SearchAutoComplete,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn SearchView_SearchAutoComplete::set_accessibility_traversal_before(
  self : SearchView_SearchAutoComplete,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn SearchView_SearchAutoComplete::accessibility_traversal_before(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn SearchView_SearchAutoComplete::set_accessibility_traversal_after(
  self : SearchView_SearchAutoComplete,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn SearchView_SearchAutoComplete::accessibility_traversal_after(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn SearchView_SearchAutoComplete::label_for(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn SearchView_SearchAutoComplete::set_label_for(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn SearchView_SearchAutoComplete::is_focused(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn SearchView_SearchAutoComplete::find_focus(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn SearchView_SearchAutoComplete::is_scroll_container(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn SearchView_SearchAutoComplete::set_scroll_container(
  self : SearchView_SearchAutoComplete,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn SearchView_SearchAutoComplete::drawing_cache_quality(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn SearchView_SearchAutoComplete::set_drawing_cache_quality(
  self : SearchView_SearchAutoComplete,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn SearchView_SearchAutoComplete::keep_screen_on(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn SearchView_SearchAutoComplete::set_keep_screen_on(
  self : SearchView_SearchAutoComplete,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn SearchView_SearchAutoComplete::next_focus_left_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn SearchView_SearchAutoComplete::set_next_focus_left_id(
  self : SearchView_SearchAutoComplete,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn SearchView_SearchAutoComplete::next_focus_right_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn SearchView_SearchAutoComplete::set_next_focus_right_id(
  self : SearchView_SearchAutoComplete,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn SearchView_SearchAutoComplete::next_focus_up_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn SearchView_SearchAutoComplete::set_next_focus_up_id(
  self : SearchView_SearchAutoComplete,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn SearchView_SearchAutoComplete::next_focus_down_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn SearchView_SearchAutoComplete::set_next_focus_down_id(
  self : SearchView_SearchAutoComplete,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn SearchView_SearchAutoComplete::next_focus_forward_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn SearchView_SearchAutoComplete::set_next_focus_forward_id(
  self : SearchView_SearchAutoComplete,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn SearchView_SearchAutoComplete::next_cluster_forward_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn SearchView_SearchAutoComplete::set_next_cluster_forward_id(
  self : SearchView_SearchAutoComplete,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn SearchView_SearchAutoComplete::is_shown(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::fit_system_windows(
  self : SearchView_SearchAutoComplete,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] SearchView_SearchAutoComplete::on_apply_window_insets(
  self : SearchView_SearchAutoComplete,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] SearchView_SearchAutoComplete::set_on_apply_window_insets_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] SearchView_SearchAutoComplete::dispatch_apply_window_insets(
  self : SearchView_SearchAutoComplete,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] SearchView_SearchAutoComplete::set_window_insets_animation_callback(
  self : SearchView_SearchAutoComplete,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] SearchView_SearchAutoComplete::dispatch_window_insets_animation_prepare(
  self : SearchView_SearchAutoComplete,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onStart(WindowInsetsAnimation, Bounds)` when Window Insets animation is started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] SearchView_SearchAutoComplete::dispatch_window_insets_animation_start(
  self : SearchView_SearchAutoComplete,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onProgress(WindowInsets, List)` when Window Insets animation makes progress.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] SearchView_SearchAutoComplete::dispatch_window_insets_animation_progress(
  self : SearchView_SearchAutoComplete,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onEnd(WindowInsetsAnimation)` when Window Insets animation ends.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] SearchView_SearchAutoComplete::dispatch_window_insets_animation_end(
  self : SearchView_SearchAutoComplete,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] SearchView_SearchAutoComplete::set_system_gesture_exclusion_rects(
  self : SearchView_SearchAutoComplete,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn SearchView_SearchAutoComplete::system_gesture_exclusion_rects(
  self : SearchView_SearchAutoComplete,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn SearchView_SearchAutoComplete::set_prefer_keep_clear(
  self : SearchView_SearchAutoComplete,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn SearchView_SearchAutoComplete::is_prefer_keep_clear(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] SearchView_SearchAutoComplete::set_prefer_keep_clear_rects(
  self : SearchView_SearchAutoComplete,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn SearchView_SearchAutoComplete::prefer_keep_clear_rects(
  self : SearchView_SearchAutoComplete,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn SearchView_SearchAutoComplete::set_handwriting_bounds_offsets(
  self : SearchView_SearchAutoComplete,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn SearchView_SearchAutoComplete::handwriting_bounds_offset_left(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn SearchView_SearchAutoComplete::handwriting_bounds_offset_top(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn SearchView_SearchAutoComplete::handwriting_bounds_offset_right(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn SearchView_SearchAutoComplete::handwriting_bounds_offset_bottom(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::set_handwriting_delegator_callback(
  self : SearchView_SearchAutoComplete,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn SearchView_SearchAutoComplete::handwriting_delegator_callback(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_allowed_handwriting_delegate_package(
  self : SearchView_SearchAutoComplete,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn SearchView_SearchAutoComplete::allowed_handwriting_delegate_package_name(
  self : SearchView_SearchAutoComplete,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn SearchView_SearchAutoComplete::set_is_handwriting_delegate(
  self : SearchView_SearchAutoComplete,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn SearchView_SearchAutoComplete::is_handwriting_delegate(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_allowed_handwriting_delegator_package(
  self : SearchView_SearchAutoComplete,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn SearchView_SearchAutoComplete::allowed_handwriting_delegator_package_name(
  self : SearchView_SearchAutoComplete,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn SearchView_SearchAutoComplete::set_handwriting_delegate_flags(
  self : SearchView_SearchAutoComplete,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn SearchView_SearchAutoComplete::handwriting_delegate_flags(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn SearchView_SearchAutoComplete::get_location_in_surface(
  self : SearchView_SearchAutoComplete,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn SearchView_SearchAutoComplete::root_window_insets(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn SearchView_SearchAutoComplete::window_insets_controller(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn SearchView_SearchAutoComplete::find_on_back_invoked_dispatcher(
  self : SearchView_SearchAutoComplete,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::compute_system_window_insets(
  self : SearchView_SearchAutoComplete,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn SearchView_SearchAutoComplete::set_fits_system_windows(
  self : SearchView_SearchAutoComplete,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn SearchView_SearchAutoComplete::fits_system_windows(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn SearchView_SearchAutoComplete::request_fit_system_windows(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn SearchView_SearchAutoComplete::request_apply_insets(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn SearchView_SearchAutoComplete::visibility(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn SearchView_SearchAutoComplete::set_visibility(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn SearchView_SearchAutoComplete::is_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn SearchView_SearchAutoComplete::set_focusable(
  self : SearchView_SearchAutoComplete,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn SearchView_SearchAutoComplete::set_focusable_int(
  self : SearchView_SearchAutoComplete,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn SearchView_SearchAutoComplete::set_focusable_in_touch_mode(
  self : SearchView_SearchAutoComplete,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn SearchView_SearchAutoComplete::set_autofill_hints(
  self : SearchView_SearchAutoComplete,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_sound_effects_enabled(
  self : SearchView_SearchAutoComplete,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn SearchView_SearchAutoComplete::is_sound_effects_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_haptic_feedback_enabled(
  self : SearchView_SearchAutoComplete,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn SearchView_SearchAutoComplete::is_haptic_feedback_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn SearchView_SearchAutoComplete::set_layout_direction(
  self : SearchView_SearchAutoComplete,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn SearchView_SearchAutoComplete::layout_direction(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn SearchView_SearchAutoComplete::has_transient_state(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn SearchView_SearchAutoComplete::set_has_transient_state(
  self : SearchView_SearchAutoComplete,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn SearchView_SearchAutoComplete::is_attached_to_window(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn SearchView_SearchAutoComplete::is_laid_out(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn SearchView_SearchAutoComplete::set_will_not_draw(
  self : SearchView_SearchAutoComplete,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn SearchView_SearchAutoComplete::will_not_draw(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn SearchView_SearchAutoComplete::set_will_not_cache_drawing(
  self : SearchView_SearchAutoComplete,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn SearchView_SearchAutoComplete::will_not_cache_drawing(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn SearchView_SearchAutoComplete::is_clickable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn SearchView_SearchAutoComplete::set_clickable(
  self : SearchView_SearchAutoComplete,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_allow_click_when_disabled(
  self : SearchView_SearchAutoComplete,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn SearchView_SearchAutoComplete::is_long_clickable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn SearchView_SearchAutoComplete::set_long_clickable(
  self : SearchView_SearchAutoComplete,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn SearchView_SearchAutoComplete::is_context_clickable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn SearchView_SearchAutoComplete::set_context_clickable(
  self : SearchView_SearchAutoComplete,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn SearchView_SearchAutoComplete::set_pressed(
  self : SearchView_SearchAutoComplete,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_set_pressed(
  self : SearchView_SearchAutoComplete,
  pressed : Bool,
) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn SearchView_SearchAutoComplete::is_pressed(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn SearchView_SearchAutoComplete::is_save_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_save_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn SearchView_SearchAutoComplete::filter_touches_when_obscured(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn SearchView_SearchAutoComplete::set_filter_touches_when_obscured(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn SearchView_SearchAutoComplete::is_save_from_parent_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_save_from_parent_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn SearchView_SearchAutoComplete::is_focusable(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn SearchView_SearchAutoComplete::focusable(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn SearchView_SearchAutoComplete::is_focusable_in_touch_mode(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn SearchView_SearchAutoComplete::is_screen_reader_focusable(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn SearchView_SearchAutoComplete::set_screen_reader_focusable(
  self : SearchView_SearchAutoComplete,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn SearchView_SearchAutoComplete::is_accessibility_heading(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn SearchView_SearchAutoComplete::set_accessibility_heading(
  self : SearchView_SearchAutoComplete,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn SearchView_SearchAutoComplete::focus_search(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn SearchView_SearchAutoComplete::is_keyboard_navigation_cluster(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn SearchView_SearchAutoComplete::set_keyboard_navigation_cluster(
  self : SearchView_SearchAutoComplete,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn SearchView_SearchAutoComplete::is_focused_by_default(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn SearchView_SearchAutoComplete::set_focused_by_default(
  self : SearchView_SearchAutoComplete,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SearchView_SearchAutoComplete::keyboard_navigation_cluster_search(
  self : SearchView_SearchAutoComplete,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SearchView_SearchAutoComplete::dispatch_unhandled_move(
  self : SearchView_SearchAutoComplete,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_default_focus_highlight_enabled(
  self : SearchView_SearchAutoComplete,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn SearchView_SearchAutoComplete::default_focus_highlight_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn SearchView_SearchAutoComplete::get_focusables(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] SearchView_SearchAutoComplete::add_focusables(
  self : SearchView_SearchAutoComplete,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] SearchView_SearchAutoComplete::add_focusables_int(
  self : SearchView_SearchAutoComplete,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view().add_focusables_int(views, direction, focusable_mode)
}

///|
/// Adds any keyboard navigation cluster roots that are descendants of this view (possibly including this view if it is a cluster root itself) to views.
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] SearchView_SearchAutoComplete::add_keyboard_navigation_clusters(
  self : SearchView_SearchAutoComplete,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn SearchView_SearchAutoComplete::touchables(
  self : SearchView_SearchAutoComplete,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SearchView_SearchAutoComplete::add_touchables(
  self : SearchView_SearchAutoComplete,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn SearchView_SearchAutoComplete::is_accessibility_focused(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn SearchView_SearchAutoComplete::request_focus(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn SearchView_SearchAutoComplete::restore_default_focus(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn SearchView_SearchAutoComplete::request_focus_int(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::request_focus_int_rect(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn SearchView_SearchAutoComplete::request_focus_from_touch(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn SearchView_SearchAutoComplete::important_for_accessibility(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn SearchView_SearchAutoComplete::set_accessibility_live_region(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn SearchView_SearchAutoComplete::accessibility_live_region(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn SearchView_SearchAutoComplete::set_important_for_accessibility(
  self : SearchView_SearchAutoComplete,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn SearchView_SearchAutoComplete::is_important_for_accessibility(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn SearchView_SearchAutoComplete::parent_for_accessibility(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] SearchView_SearchAutoComplete::add_children_for_accessibility(
  self : SearchView_SearchAutoComplete,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn SearchView_SearchAutoComplete::is_accessibility_data_sensitive(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn SearchView_SearchAutoComplete::set_accessibility_data_sensitive(
  self : SearchView_SearchAutoComplete,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn SearchView_SearchAutoComplete::set_transition_visibility(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SearchView_SearchAutoComplete::dispatch_nested_pre_perform_accessibility_action(
  self : SearchView_SearchAutoComplete,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SearchView_SearchAutoComplete::perform_accessibility_action(
  self : SearchView_SearchAutoComplete,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn SearchView_SearchAutoComplete::is_temporarily_detached(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn SearchView_SearchAutoComplete::dispatch_start_temporary_detach(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn SearchView_SearchAutoComplete::on_start_temporary_detach(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn SearchView_SearchAutoComplete::dispatch_finish_temporary_detach(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn SearchView_SearchAutoComplete::on_finish_temporary_detach(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn SearchView_SearchAutoComplete::key_dispatcher_state(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::dispatch_key_event_pre_ime(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::dispatch_key_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::dispatch_key_shortcut_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_touch_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_filter_touch_event_for_security(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_trackball_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_captured_pointer_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_generic_motion_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_hover_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_generic_pointer_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::dispatch_generic_focused_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_window_focus_changed(
  self : SearchView_SearchAutoComplete,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn SearchView_SearchAutoComplete::has_window_focus(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] SearchView_SearchAutoComplete::dispatch_visibility_changed(
  self : SearchView_SearchAutoComplete,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn SearchView_SearchAutoComplete::dispatch_display_hint(
  self : SearchView_SearchAutoComplete,
  hint : Int32,
) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn SearchView_SearchAutoComplete::dispatch_window_visibility_changed(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn SearchView_SearchAutoComplete::on_window_visibility_changed(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn SearchView_SearchAutoComplete::window_visibility(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_window_visible_display_frame(
  self : SearchView_SearchAutoComplete,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] SearchView_SearchAutoComplete::dispatch_configuration_changed(
  self : SearchView_SearchAutoComplete,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn SearchView_SearchAutoComplete::is_in_touch_mode(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn SearchView_SearchAutoComplete::context(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] SearchView_SearchAutoComplete::on_key_long_press(
  self : SearchView_SearchAutoComplete,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] SearchView_SearchAutoComplete::check_input_connection_proxy(
  self : SearchView_SearchAutoComplete,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] SearchView_SearchAutoComplete::create_context_menu(
  self : SearchView_SearchAutoComplete,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn SearchView_SearchAutoComplete::context_menu_info(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_hover_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn SearchView_SearchAutoComplete::is_hovered(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn SearchView_SearchAutoComplete::set_hovered(
  self : SearchView_SearchAutoComplete,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn SearchView_SearchAutoComplete::on_hover_changed(
  self : SearchView_SearchAutoComplete,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] SearchView_SearchAutoComplete::set_touch_delegate(
  self : SearchView_SearchAutoComplete,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn SearchView_SearchAutoComplete::touch_delegate(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::request_unbuffered_dispatch(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn SearchView_SearchAutoComplete::request_unbuffered_dispatch_int(
  self : SearchView_SearchAutoComplete,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn SearchView_SearchAutoComplete::bring_to_front(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::on_size_changed(
  self : SearchView_SearchAutoComplete,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Called by draw to draw the child views.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SearchView_SearchAutoComplete::dispatch_draw(
  self : SearchView_SearchAutoComplete,
  canvas : T,
) -> Unit {
  self.as_view().dispatch_draw(canvas)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn SearchView_SearchAutoComplete::parent(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_x(
  self : SearchView_SearchAutoComplete,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_y(
  self : SearchView_SearchAutoComplete,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn SearchView_SearchAutoComplete::scroll_x(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn SearchView_SearchAutoComplete::scroll_y(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn SearchView_SearchAutoComplete::width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn SearchView_SearchAutoComplete::height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_drawing_rect(
  self : SearchView_SearchAutoComplete,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn SearchView_SearchAutoComplete::measured_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn SearchView_SearchAutoComplete::measured_width_and_state(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn SearchView_SearchAutoComplete::measured_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn SearchView_SearchAutoComplete::measured_height_and_state(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn SearchView_SearchAutoComplete::measured_state(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn SearchView_SearchAutoComplete::matrix(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn SearchView_SearchAutoComplete::camera_distance(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn SearchView_SearchAutoComplete::set_camera_distance(
  self : SearchView_SearchAutoComplete,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn SearchView_SearchAutoComplete::rotation(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn SearchView_SearchAutoComplete::set_rotation(
  self : SearchView_SearchAutoComplete,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn SearchView_SearchAutoComplete::rotation_y(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn SearchView_SearchAutoComplete::set_rotation_y(
  self : SearchView_SearchAutoComplete,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn SearchView_SearchAutoComplete::rotation_x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn SearchView_SearchAutoComplete::set_rotation_x(
  self : SearchView_SearchAutoComplete,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn SearchView_SearchAutoComplete::scale_x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn SearchView_SearchAutoComplete::set_scale_x(
  self : SearchView_SearchAutoComplete,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn SearchView_SearchAutoComplete::scale_y(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn SearchView_SearchAutoComplete::set_scale_y(
  self : SearchView_SearchAutoComplete,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn SearchView_SearchAutoComplete::pivot_x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn SearchView_SearchAutoComplete::set_pivot_x(
  self : SearchView_SearchAutoComplete,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn SearchView_SearchAutoComplete::pivot_y(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn SearchView_SearchAutoComplete::set_pivot_y(
  self : SearchView_SearchAutoComplete,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn SearchView_SearchAutoComplete::is_pivot_set(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn SearchView_SearchAutoComplete::reset_pivot(
  self : SearchView_SearchAutoComplete,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn SearchView_SearchAutoComplete::alpha(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn SearchView_SearchAutoComplete::force_has_overlapping_rendering(
  self : SearchView_SearchAutoComplete,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn SearchView_SearchAutoComplete::get_has_overlapping_rendering(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn SearchView_SearchAutoComplete::set_alpha(
  self : SearchView_SearchAutoComplete,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn SearchView_SearchAutoComplete::set_transition_alpha(
  self : SearchView_SearchAutoComplete,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn SearchView_SearchAutoComplete::transition_alpha(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn SearchView_SearchAutoComplete::set_force_dark_allowed(
  self : SearchView_SearchAutoComplete,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn SearchView_SearchAutoComplete::is_force_dark_allowed(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn SearchView_SearchAutoComplete::top(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn SearchView_SearchAutoComplete::set_top(
  self : SearchView_SearchAutoComplete,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn SearchView_SearchAutoComplete::bottom(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn SearchView_SearchAutoComplete::is_dirty(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn SearchView_SearchAutoComplete::set_bottom(
  self : SearchView_SearchAutoComplete,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn SearchView_SearchAutoComplete::left(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn SearchView_SearchAutoComplete::set_left(
  self : SearchView_SearchAutoComplete,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn SearchView_SearchAutoComplete::right(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn SearchView_SearchAutoComplete::set_right(
  self : SearchView_SearchAutoComplete,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn SearchView_SearchAutoComplete::x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn SearchView_SearchAutoComplete::set_x(
  self : SearchView_SearchAutoComplete,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn SearchView_SearchAutoComplete::y(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn SearchView_SearchAutoComplete::set_y(
  self : SearchView_SearchAutoComplete,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn SearchView_SearchAutoComplete::z(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn SearchView_SearchAutoComplete::set_z(
  self : SearchView_SearchAutoComplete,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn SearchView_SearchAutoComplete::elevation(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn SearchView_SearchAutoComplete::set_elevation(
  self : SearchView_SearchAutoComplete,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn SearchView_SearchAutoComplete::translation_x(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn SearchView_SearchAutoComplete::set_translation_x(
  self : SearchView_SearchAutoComplete,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn SearchView_SearchAutoComplete::translation_y(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn SearchView_SearchAutoComplete::set_translation_y(
  self : SearchView_SearchAutoComplete,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn SearchView_SearchAutoComplete::translation_z(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn SearchView_SearchAutoComplete::set_translation_z(
  self : SearchView_SearchAutoComplete,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SearchView_SearchAutoComplete::set_animation_matrix(
  self : SearchView_SearchAutoComplete,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn SearchView_SearchAutoComplete::animation_matrix(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn SearchView_SearchAutoComplete::clip_to_outline(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn SearchView_SearchAutoComplete::set_clip_to_outline(
  self : SearchView_SearchAutoComplete,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] SearchView_SearchAutoComplete::set_outline_provider(
  self : SearchView_SearchAutoComplete,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn SearchView_SearchAutoComplete::outline_provider(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn SearchView_SearchAutoComplete::invalidate_outline(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn SearchView_SearchAutoComplete::set_outline_spot_shadow_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn SearchView_SearchAutoComplete::outline_spot_shadow_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn SearchView_SearchAutoComplete::set_outline_ambient_shadow_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn SearchView_SearchAutoComplete::outline_ambient_shadow_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_hit_rect(
  self : SearchView_SearchAutoComplete,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] SearchView_SearchAutoComplete::get_global_visible_rect_point(
  self : SearchView_SearchAutoComplete,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_global_visible_rect(
  self : SearchView_SearchAutoComplete,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_local_visible_rect(
  self : SearchView_SearchAutoComplete,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn SearchView_SearchAutoComplete::offset_top_and_bottom(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn SearchView_SearchAutoComplete::offset_left_and_right(
  self : SearchView_SearchAutoComplete,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn SearchView_SearchAutoComplete::layout_params(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] SearchView_SearchAutoComplete::set_layout_params(
  self : SearchView_SearchAutoComplete,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn SearchView_SearchAutoComplete::scroll_to(
  self : SearchView_SearchAutoComplete,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn SearchView_SearchAutoComplete::scroll_by(
  self : SearchView_SearchAutoComplete,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn SearchView_SearchAutoComplete::awaken_scroll_bars(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn SearchView_SearchAutoComplete::awaken_scroll_bars_int(
  self : SearchView_SearchAutoComplete,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn SearchView_SearchAutoComplete::awaken_scroll_bars_int_bool(
  self : SearchView_SearchAutoComplete,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::invalidate_rect(
  self : SearchView_SearchAutoComplete,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::invalidate_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn SearchView_SearchAutoComplete::invalidate(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn SearchView_SearchAutoComplete::is_opaque(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn SearchView_SearchAutoComplete::handler(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::post(
  self : SearchView_SearchAutoComplete,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::post_delayed(
  self : SearchView_SearchAutoComplete,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::post_on_animation(
  self : SearchView_SearchAutoComplete,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::post_on_animation_delayed(
  self : SearchView_SearchAutoComplete,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::remove_callbacks(
  self : SearchView_SearchAutoComplete,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn SearchView_SearchAutoComplete::post_invalidate(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::post_invalidate_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn SearchView_SearchAutoComplete::post_invalidate_delayed(
  self : SearchView_SearchAutoComplete,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::post_invalidate_delayed_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn SearchView_SearchAutoComplete::post_invalidate_on_animation(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::post_invalidate_on_animation_int_int_int_int(
  self : SearchView_SearchAutoComplete,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn SearchView_SearchAutoComplete::is_horizontal_fading_edge_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_horizontal_fading_edge_enabled(
  self : SearchView_SearchAutoComplete,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn SearchView_SearchAutoComplete::is_vertical_fading_edge_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_vertical_fading_edge_enabled(
  self : SearchView_SearchAutoComplete,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn SearchView_SearchAutoComplete::top_fading_edge_strength(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn SearchView_SearchAutoComplete::bottom_fading_edge_strength(
  self : SearchView_SearchAutoComplete,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn SearchView_SearchAutoComplete::is_horizontal_scroll_bar_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_horizontal_scroll_bar_enabled(
  self : SearchView_SearchAutoComplete,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn SearchView_SearchAutoComplete::is_vertical_scroll_bar_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_vertical_scroll_bar_enabled(
  self : SearchView_SearchAutoComplete,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_scrollbar_fading_enabled(
  self : SearchView_SearchAutoComplete,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn SearchView_SearchAutoComplete::is_scrollbar_fading_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn SearchView_SearchAutoComplete::scroll_bar_default_delay_before_fade(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_bar_default_delay_before_fade(
  self : SearchView_SearchAutoComplete,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn SearchView_SearchAutoComplete::scroll_bar_fade_duration(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_bar_fade_duration(
  self : SearchView_SearchAutoComplete,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn SearchView_SearchAutoComplete::scroll_bar_size(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_bar_size(
  self : SearchView_SearchAutoComplete,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_bar_style(
  self : SearchView_SearchAutoComplete,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn SearchView_SearchAutoComplete::scroll_bar_style(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn SearchView_SearchAutoComplete::compute_horizontal_scroll_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn SearchView_SearchAutoComplete::compute_horizontal_scroll_extent(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn SearchView_SearchAutoComplete::compute_vertical_scroll_offset(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn SearchView_SearchAutoComplete::can_scroll_horizontally(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn SearchView_SearchAutoComplete::can_scroll_vertically(
  self : SearchView_SearchAutoComplete,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SearchView_SearchAutoComplete::on_draw_scroll_bars(
  self : SearchView_SearchAutoComplete,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn SearchView_SearchAutoComplete::can_resolve_layout_direction(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn SearchView_SearchAutoComplete::is_layout_direction_resolved(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn SearchView_SearchAutoComplete::window_attach_count(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn SearchView_SearchAutoComplete::window_token(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn SearchView_SearchAutoComplete::window_id(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn SearchView_SearchAutoComplete::application_window_token(
  self : SearchView_SearchAutoComplete,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn SearchView_SearchAutoComplete::display(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn SearchView_SearchAutoComplete::cancel_pending_input_events(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn SearchView_SearchAutoComplete::on_cancel_pending_input_events(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SearchView_SearchAutoComplete::save_hierarchy_state(
  self : SearchView_SearchAutoComplete,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SearchView_SearchAutoComplete::dispatch_save_instance_state(
  self : SearchView_SearchAutoComplete,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SearchView_SearchAutoComplete::restore_hierarchy_state(
  self : SearchView_SearchAutoComplete,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] SearchView_SearchAutoComplete::dispatch_restore_instance_state(
  self : SearchView_SearchAutoComplete,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn SearchView_SearchAutoComplete::drawing_time(
  self : SearchView_SearchAutoComplete,
) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_duplicate_parent_state_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn SearchView_SearchAutoComplete::is_duplicate_parent_state_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] SearchView_SearchAutoComplete::set_layer_type(
  self : SearchView_SearchAutoComplete,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] SearchView_SearchAutoComplete::set_render_effect(
  self : SearchView_SearchAutoComplete,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] SearchView_SearchAutoComplete::set_layer_paint(
  self : SearchView_SearchAutoComplete,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn SearchView_SearchAutoComplete::layer_type(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn SearchView_SearchAutoComplete::build_layer(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_drawing_cache_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn SearchView_SearchAutoComplete::is_drawing_cache_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn SearchView_SearchAutoComplete::drawing_cache(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn SearchView_SearchAutoComplete::get_drawing_cache(
  self : SearchView_SearchAutoComplete,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn SearchView_SearchAutoComplete::destroy_drawing_cache(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn SearchView_SearchAutoComplete::set_drawing_cache_background_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn SearchView_SearchAutoComplete::drawing_cache_background_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn SearchView_SearchAutoComplete::build_drawing_cache(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn SearchView_SearchAutoComplete::build_drawing_cache_bool(
  self : SearchView_SearchAutoComplete,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn SearchView_SearchAutoComplete::is_in_edit_mode(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn SearchView_SearchAutoComplete::is_hardware_accelerated(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::set_clip_bounds(
  self : SearchView_SearchAutoComplete,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn SearchView_SearchAutoComplete::clip_bounds(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] SearchView_SearchAutoComplete::get_clip_bounds(
  self : SearchView_SearchAutoComplete,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SearchView_SearchAutoComplete::draw(
  self : SearchView_SearchAutoComplete,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn SearchView_SearchAutoComplete::overlay(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn SearchView_SearchAutoComplete::solid_color(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn SearchView_SearchAutoComplete::is_layout_requested(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::layout(
  self : SearchView_SearchAutoComplete,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().layout(l, t, r, b)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn SearchView_SearchAutoComplete::set_left_top_right_bottom(
  self : SearchView_SearchAutoComplete,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn SearchView_SearchAutoComplete::resources(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::schedule_drawable(
  self : SearchView_SearchAutoComplete,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] SearchView_SearchAutoComplete::unschedule_drawable_runnable(
  self : SearchView_SearchAutoComplete,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::unschedule_drawable(
  self : SearchView_SearchAutoComplete,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn SearchView_SearchAutoComplete::dispatch_drawable_hotspot_changed(
  self : SearchView_SearchAutoComplete,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn SearchView_SearchAutoComplete::refresh_drawable_state(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn SearchView_SearchAutoComplete::drawable_state(
  self : SearchView_SearchAutoComplete,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn SearchView_SearchAutoComplete::set_background_color(
  self : SearchView_SearchAutoComplete,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_background(
  self : SearchView_SearchAutoComplete,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn SearchView_SearchAutoComplete::background(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_background_tint_list(
  self : SearchView_SearchAutoComplete,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn SearchView_SearchAutoComplete::background_tint_list(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SearchView_SearchAutoComplete::set_background_tint_mode(
  self : SearchView_SearchAutoComplete,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SearchView_SearchAutoComplete::set_background_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn SearchView_SearchAutoComplete::background_tint_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn SearchView_SearchAutoComplete::background_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn SearchView_SearchAutoComplete::foreground(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SearchView_SearchAutoComplete::set_foreground(
  self : SearchView_SearchAutoComplete,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn SearchView_SearchAutoComplete::foreground_gravity(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn SearchView_SearchAutoComplete::set_foreground_gravity(
  self : SearchView_SearchAutoComplete,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] SearchView_SearchAutoComplete::set_foreground_tint_list(
  self : SearchView_SearchAutoComplete,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn SearchView_SearchAutoComplete::foreground_tint_list(
  self : SearchView_SearchAutoComplete,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] SearchView_SearchAutoComplete::set_foreground_tint_mode(
  self : SearchView_SearchAutoComplete,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] SearchView_SearchAutoComplete::set_foreground_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn SearchView_SearchAutoComplete::foreground_tint_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn SearchView_SearchAutoComplete::foreground_tint_blend_mode(
  self : SearchView_SearchAutoComplete,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] SearchView_SearchAutoComplete::on_draw_foreground(
  self : SearchView_SearchAutoComplete,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn SearchView_SearchAutoComplete::source_layout_res_id(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn SearchView_SearchAutoComplete::padding_top(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn SearchView_SearchAutoComplete::padding_bottom(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn SearchView_SearchAutoComplete::padding_left(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn SearchView_SearchAutoComplete::padding_start(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn SearchView_SearchAutoComplete::padding_right(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn SearchView_SearchAutoComplete::padding_end(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn SearchView_SearchAutoComplete::is_padding_relative(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_set_selected(
  self : SearchView_SearchAutoComplete,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn SearchView_SearchAutoComplete::is_selected(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn SearchView_SearchAutoComplete::set_activated(
  self : SearchView_SearchAutoComplete,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_set_activated(
  self : SearchView_SearchAutoComplete,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn SearchView_SearchAutoComplete::is_activated(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn SearchView_SearchAutoComplete::view_tree_observer(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn SearchView_SearchAutoComplete::root_view(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SearchView_SearchAutoComplete::transform_matrix_to_global(
  self : SearchView_SearchAutoComplete,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] SearchView_SearchAutoComplete::transform_matrix_to_local(
  self : SearchView_SearchAutoComplete,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn SearchView_SearchAutoComplete::get_location_on_screen(
  self : SearchView_SearchAutoComplete,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn SearchView_SearchAutoComplete::get_location_in_window(
  self : SearchView_SearchAutoComplete,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn SearchView_SearchAutoComplete::find_view_by_id(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn SearchView_SearchAutoComplete::require_view_by_id(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] SearchView_SearchAutoComplete::find_view_with_tag(
  self : SearchView_SearchAutoComplete,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn SearchView_SearchAutoComplete::set_id(
  self : SearchView_SearchAutoComplete,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn SearchView_SearchAutoComplete::id(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn SearchView_SearchAutoComplete::unique_drawing_id(
  self : SearchView_SearchAutoComplete,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn SearchView_SearchAutoComplete::tag(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SearchView_SearchAutoComplete::set_tag(
  self : SearchView_SearchAutoComplete,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn SearchView_SearchAutoComplete::get_tag(
  self : SearchView_SearchAutoComplete,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SearchView_SearchAutoComplete::set_tag_int_object(
  self : SearchView_SearchAutoComplete,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn SearchView_SearchAutoComplete::is_in_layout(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn SearchView_SearchAutoComplete::request_layout(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn SearchView_SearchAutoComplete::force_layout(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn SearchView_SearchAutoComplete::measure(
  self : SearchView_SearchAutoComplete,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn SearchView_SearchAutoComplete::set_measured_dimension(
  self : SearchView_SearchAutoComplete,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn SearchView_SearchAutoComplete::suggested_minimum_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn SearchView_SearchAutoComplete::suggested_minimum_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn SearchView_SearchAutoComplete::minimum_height(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn SearchView_SearchAutoComplete::set_minimum_height(
  self : SearchView_SearchAutoComplete,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn SearchView_SearchAutoComplete::minimum_width(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn SearchView_SearchAutoComplete::set_minimum_width(
  self : SearchView_SearchAutoComplete,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn SearchView_SearchAutoComplete::clear_animation(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn SearchView_SearchAutoComplete::on_animation_start(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn SearchView_SearchAutoComplete::on_animation_end(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn SearchView_SearchAutoComplete::on_set_alpha(
  self : SearchView_SearchAutoComplete,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] SearchView_SearchAutoComplete::gather_transparent_region(
  self : SearchView_SearchAutoComplete,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().gather_transparent_region(region)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn SearchView_SearchAutoComplete::play_sound_effect(
  self : SearchView_SearchAutoComplete,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn SearchView_SearchAutoComplete::perform_haptic_feedback(
  self : SearchView_SearchAutoComplete,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn SearchView_SearchAutoComplete::perform_haptic_feedback_int(
  self : SearchView_SearchAutoComplete,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn SearchView_SearchAutoComplete::set_system_ui_visibility(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn SearchView_SearchAutoComplete::system_ui_visibility(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn SearchView_SearchAutoComplete::window_system_ui_visibility(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn SearchView_SearchAutoComplete::on_window_system_ui_visibility_changed(
  self : SearchView_SearchAutoComplete,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn SearchView_SearchAutoComplete::dispatch_window_system_ui_visiblity_changed(
  self : SearchView_SearchAutoComplete,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] SearchView_SearchAutoComplete::set_on_system_ui_visibility_change_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn SearchView_SearchAutoComplete::dispatch_system_ui_visibility_changed(
  self : SearchView_SearchAutoComplete,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_system_ui_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] SearchView_SearchAutoComplete::start_drag(
  self : SearchView_SearchAutoComplete,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] SearchView_SearchAutoComplete::start_drag_and_drop(
  self : SearchView_SearchAutoComplete,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn SearchView_SearchAutoComplete::cancel_drag_and_drop(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] SearchView_SearchAutoComplete::update_drag_shadow(
  self : SearchView_SearchAutoComplete,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] SearchView_SearchAutoComplete::dispatch_drag_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn SearchView_SearchAutoComplete::over_scroll_by(
  self : SearchView_SearchAutoComplete,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn SearchView_SearchAutoComplete::on_over_scrolled(
  self : SearchView_SearchAutoComplete,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn SearchView_SearchAutoComplete::over_scroll_mode(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn SearchView_SearchAutoComplete::set_over_scroll_mode(
  self : SearchView_SearchAutoComplete,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_nested_scrolling_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn SearchView_SearchAutoComplete::is_nested_scrolling_enabled(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn SearchView_SearchAutoComplete::start_nested_scroll(
  self : SearchView_SearchAutoComplete,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn SearchView_SearchAutoComplete::stop_nested_scroll(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn SearchView_SearchAutoComplete::has_nested_scrolling_parent(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn SearchView_SearchAutoComplete::dispatch_nested_scroll(
  self : SearchView_SearchAutoComplete,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn SearchView_SearchAutoComplete::dispatch_nested_pre_scroll(
  self : SearchView_SearchAutoComplete,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_nested_fling(
  self : SearchView_SearchAutoComplete,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn SearchView_SearchAutoComplete::dispatch_nested_pre_fling(
  self : SearchView_SearchAutoComplete,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn SearchView_SearchAutoComplete::set_text_direction(
  self : SearchView_SearchAutoComplete,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn SearchView_SearchAutoComplete::text_direction(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn SearchView_SearchAutoComplete::can_resolve_text_direction(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn SearchView_SearchAutoComplete::is_text_direction_resolved(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn SearchView_SearchAutoComplete::set_text_alignment(
  self : SearchView_SearchAutoComplete,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn SearchView_SearchAutoComplete::text_alignment(
  self : SearchView_SearchAutoComplete,
) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn SearchView_SearchAutoComplete::can_resolve_text_alignment(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn SearchView_SearchAutoComplete::is_text_alignment_resolved(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] SearchView_SearchAutoComplete::set_pointer_icon(
  self : SearchView_SearchAutoComplete,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn SearchView_SearchAutoComplete::pointer_icon(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn SearchView_SearchAutoComplete::has_pointer_capture(
  self : SearchView_SearchAutoComplete,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn SearchView_SearchAutoComplete::request_pointer_capture(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn SearchView_SearchAutoComplete::release_pointer_capture(
  self : SearchView_SearchAutoComplete,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn SearchView_SearchAutoComplete::on_pointer_capture_change(
  self : SearchView_SearchAutoComplete,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn SearchView_SearchAutoComplete::dispatch_pointer_capture_changed(
  self : SearchView_SearchAutoComplete,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] SearchView_SearchAutoComplete::on_captured_pointer_event(
  self : SearchView_SearchAutoComplete,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] SearchView_SearchAutoComplete::set_on_captured_pointer_listener(
  self : SearchView_SearchAutoComplete,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn SearchView_SearchAutoComplete::animate(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn SearchView_SearchAutoComplete::set_transition_name(
  self : SearchView_SearchAutoComplete,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn SearchView_SearchAutoComplete::transition_name(
  self : SearchView_SearchAutoComplete,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn SearchView_SearchAutoComplete::scroll_capture_hint(
  self : SearchView_SearchAutoComplete,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn SearchView_SearchAutoComplete::set_scroll_capture_hint(
  self : SearchView_SearchAutoComplete,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] SearchView_SearchAutoComplete::set_scroll_capture_callback(
  self : SearchView_SearchAutoComplete,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Dispatch a scroll capture search request down the view hierarchy.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] SearchView_SearchAutoComplete::dispatch_scroll_capture_search(
  self : SearchView_SearchAutoComplete,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] SearchView_SearchAutoComplete::on_scroll_capture_search(
  self : SearchView_SearchAutoComplete,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SearchView_SearchAutoComplete::set_tooltip_text(
  self : SearchView_SearchAutoComplete,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn SearchView_SearchAutoComplete::tooltip_text(
  self : SearchView_SearchAutoComplete,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] SearchView_SearchAutoComplete::add_on_unhandled_key_event_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] SearchView_SearchAutoComplete::remove_on_unhandled_key_event_listener(
  self : SearchView_SearchAutoComplete,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn SearchView_SearchAutoComplete::set_is_credential(
  self : SearchView_SearchAutoComplete,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn SearchView_SearchAutoComplete::is_credential(
  self : SearchView_SearchAutoComplete,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn SearchView_SearchAutoComplete::set_auto_handwriting_enabled(
  self : SearchView_SearchAutoComplete,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] SearchView_SearchAutoComplete::on_create_virtual_view_translation_requests(
  self : SearchView_SearchAutoComplete,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] SearchView_SearchAutoComplete::set_view_translation_callback(
  self : SearchView_SearchAutoComplete,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn SearchView_SearchAutoComplete::clear_view_translation_callback(
  self : SearchView_SearchAutoComplete,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn SearchView_SearchAutoComplete::view_translation_response(
  self : SearchView_SearchAutoComplete,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] SearchView_SearchAutoComplete::on_view_translation_response(
  self : SearchView_SearchAutoComplete,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] SearchView_SearchAutoComplete::on_virtual_view_translation_responses(
  self : SearchView_SearchAutoComplete,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Dispatch to collect the `ViewTranslationRequest`s for translation purpose by traversing the hierarchy when the app requests ui translation.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] SearchView_SearchAutoComplete::dispatch_create_view_translation_request(
  self : SearchView_SearchAutoComplete,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] SearchView_SearchAutoComplete::generate_display_hash(
  self : SearchView_SearchAutoComplete,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn SearchView_SearchAutoComplete::root_surface_control(
  self : SearchView_SearchAutoComplete,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn SearchView_SearchAutoComplete::set_frame_content_velocity(
  self : SearchView_SearchAutoComplete,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn SearchView_SearchAutoComplete::frame_content_velocity(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn SearchView_SearchAutoComplete::set_requested_frame_rate(
  self : SearchView_SearchAutoComplete,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn SearchView_SearchAutoComplete::requested_frame_rate(
  self : SearchView_SearchAutoComplete,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
