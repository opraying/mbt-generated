///|
/// An editable text view that shows completion suggestions automatically while the user is typing.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView>
/// java: android.widget.AutoCompleteTextView
pub struct AutoCompleteTextView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView with fn from_jobject(
  obj,
) {
  AutoCompleteTextView(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoCompleteTextView with fn static_class_name() {
  Some(b"android/widget/AutoCompleteTextView")
}

///|
pub impl Eq for AutoCompleteTextView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoCompleteTextView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoCompleteTextView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoCompleteTextView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoCompleteTextView with Eq::{equal, not_equal}

///|
pub extend AutoCompleteTextView with Hash::{hash_combine, hash}

///|
pub extend AutoCompleteTextView with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoCompleteTextView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutoCompleteTextView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoCompleteTextView with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoCompleteTextView {
  fn as_auto_complete_text_view(Self) -> AutoCompleteTextView
}

///|
pub impl IsAutoCompleteTextView for AutoCompleteTextView with fn as_auto_complete_text_view(
  self,
) {
  self
}

///|
pub extend AutoCompleteTextView with IsAutoCompleteTextView::{
  as_auto_complete_text_view,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for AutoCompleteTextView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for AutoCompleteTextView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for AutoCompleteTextView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewTreeObserver_OnPreDrawListener for AutoCompleteTextView with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnPreDrawListener::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @AndroidView.IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for AutoCompleteTextView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl IsEditText for AutoCompleteTextView with fn as_edit_text(self) {
  EditText::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with IsEditText::{as_edit_text}

///|
pub impl IsFilter_FilterListener for AutoCompleteTextView with fn as_filter_filter_listener(
  self,
) {
  Filter_FilterListener::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with IsFilter_FilterListener::{
  as_filter_filter_listener,
}

///|
pub impl IsTextView for AutoCompleteTextView with fn as_text_view(self) {
  TextView::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with IsTextView::{as_text_view}

///|
pub impl @JavaLang.IsObject for AutoCompleteTextView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoCompleteTextView with @JavaLang.IsObject::{as_object}

///|
let m_auto_complete_text_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getAccessibilityClassName()>
pub fn AutoCompleteTextView::accessibility_class_name(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  let value = m_auto_complete_text_view__accessibility_class_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getAdapter", b"()Landroid/widget/ListAdapter;",
  false,
)

///|
/// Returns a filterable list adapter used for auto completion.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getAdapter()>
pub fn AutoCompleteTextView::adapter(
  self : AutoCompleteTextView,
) -> ListAdapter? {
  let value = m_auto_complete_text_view__adapter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ListAdapter::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__clear_list_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"clearListSelection", b"()V", false,
)

///|
/// Clear the list selection.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#clearListSelection()>
pub fn AutoCompleteTextView::clear_list_selection(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__clear_list_selection.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__completion_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getCompletionHint", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets the optional hint text displayed at the bottom of the the matching list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getCompletionHint()>
pub fn AutoCompleteTextView::completion_hint(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  let value = m_auto_complete_text_view__completion_hint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__convert_selection_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"convertSelectionToString", b"(Ljava/lang/Object;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Converts the selected item from the drop down list into a sequence of character that can be used in the edit box.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#convertSelectionToString(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AutoCompleteTextView::convert_selection_to_string(
  self : AutoCompleteTextView,
  selected_item : T,
) -> @JavaLang.CharSequence? {
  let value = m_auto_complete_text_view__convert_selection_to_string.invoke_obj_obj(
    self.0,
    selected_item.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__dismiss_drop_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"dismissDropDown", b"()V", false,
)

///|
/// Closes the drop down if present on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#dismissDropDown()>
pub fn AutoCompleteTextView::dismiss_drop_down(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__dismiss_drop_down.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__drop_down_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownAnchor", b"()I", false,
)

///|
/// Returns the id for the view that the auto-complete drop down list is anchored to.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownAnchor()>
pub fn AutoCompleteTextView::drop_down_anchor(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__drop_down_anchor.invoke_i32_0(self.0)
  value
}

///|
let m_auto_complete_text_view__drop_down_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownBackground", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Gets the background of the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownBackground()>
pub fn AutoCompleteTextView::drop_down_background(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_auto_complete_text_view__drop_down_background.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__drop_down_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownHeight", b"()I", false,
)

///|
/// Returns the current height for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownHeight()>
pub fn AutoCompleteTextView::drop_down_height(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__drop_down_height.invoke_i32_0(self.0)
  value
}

///|
let m_auto_complete_text_view__drop_down_horizontal_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownHorizontalOffset", b"()I",
  false,
)

///|
/// Gets the horizontal offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownHorizontalOffset()>
pub fn AutoCompleteTextView::drop_down_horizontal_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__drop_down_horizontal_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_complete_text_view__drop_down_vertical_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownVerticalOffset", b"()I", false,
)

///|
/// Gets the vertical offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownVerticalOffset()>
pub fn AutoCompleteTextView::drop_down_vertical_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__drop_down_vertical_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_complete_text_view__drop_down_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getDropDownWidth", b"()I", false,
)

///|
/// Returns the current width for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getDropDownWidth()>
pub fn AutoCompleteTextView::drop_down_width(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__drop_down_width.invoke_i32_0(self.0)
  value
}

///|
let m_auto_complete_text_view__enough_to_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"enoughToFilter", b"()Z", false,
)

///|
/// Returns true if the amount of text in the field meets or exceeds the `#getThreshold` requirement.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#enoughToFilter()>
pub fn AutoCompleteTextView::enough_to_filter(
  self : AutoCompleteTextView,
) -> Bool {
  let value = m_auto_complete_text_view__enough_to_filter.invoke_bool_0(self.0)
  value
}

///|
let m_auto_complete_text_view__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getFilter", b"()Landroid/widget/Filter;",
  false,
)

///|
/// Returns the Filter obtained from `Filterable#getFilter`, or null if `#setAdapter` was not called with a Filterable.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getFilter()>
pub fn AutoCompleteTextView::filter(self : AutoCompleteTextView) -> Filter? {
  let value = m_auto_complete_text_view__filter.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Filter::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getInputMethodMode", b"()I", false,
)

///|
/// Returns the input method mode used by the auto complete dropdown.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getInputMethodMode()>
pub fn AutoCompleteTextView::input_method_mode(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_auto_complete_text_view__input_method_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn AutoCompleteTextView::input_method_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_auto_complete_text_view__is_performing_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"isPerformingCompletion", b"()Z", false,
)

///|
/// Identifies whether the view is currently performing a text completion, so subclasses can decide whether to respond to text changed events.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#isPerformingCompletion()>
pub fn AutoCompleteTextView::is_performing_completion(
  self : AutoCompleteTextView,
) -> Bool {
  let value = m_auto_complete_text_view__is_performing_completion.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_auto_complete_text_view__is_popup_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"isPopupShowing", b"()Z", false,
)

///|
/// Indicates whether the popup menu is showing.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#isPopupShowing()>
pub fn AutoCompleteTextView::is_popup_showing(
  self : AutoCompleteTextView,
) -> Bool {
  let value = m_auto_complete_text_view__is_popup_showing.invoke_bool_0(self.0)
  value
}

///|
let m_auto_complete_text_view__item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getItemClickListener", b"()Landroid/widget/AdapterView$OnItemClickListener;",
  false,
)

///|
/// Returns the listener that is notified whenever the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getItemClickListener()>
pub fn AutoCompleteTextView::item_click_listener(
  self : AutoCompleteTextView,
) -> AdapterView_OnItemClickListener? {
  let value = m_auto_complete_text_view__item_click_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AdapterView_OnItemClickListener::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__item_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getItemSelectedListener", b"()Landroid/widget/AdapterView$OnItemSelectedListener;",
  false,
)

///|
/// Returns the listener that is notified whenever the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getItemSelectedListener()>
pub fn AutoCompleteTextView::item_selected_listener(
  self : AutoCompleteTextView,
) -> AdapterView_OnItemSelectedListener? {
  let value = m_auto_complete_text_view__item_selected_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AdapterView_OnItemSelectedListener::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__list_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getListSelection", b"()I", false,
)

///|
/// Get the position of the dropdown view selection, if there is one.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getListSelection()>
pub fn AutoCompleteTextView::list_selection(
  self : AutoCompleteTextView,
) -> Int32 {
  let value = m_auto_complete_text_view__list_selection.invoke_i32_0(self.0)
  value
}

///|
let m_auto_complete_text_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Constructs a new auto-complete text view with the given context's theme.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#AutoCompleteTextView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AutoCompleteTextView::new(
  context : T,
) -> AutoCompleteTextView {
  let made = m_auto_complete_text_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AutoCompleteTextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_complete_text_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Constructs a new auto-complete text view with the given context's theme and the supplied attribute set.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#AutoCompleteTextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AutoCompleteTextView::new_attribute_set(
  context : T0,
  attrs : T1,
) -> AutoCompleteTextView {
  let args = m_auto_complete_text_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_auto_complete_text_view__new_attribute_set.invoke_new(args)
  m_auto_complete_text_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AutoCompleteTextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_complete_text_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Constructs a new auto-complete text view with the given context's theme, the supplied attribute set, and default style attribute.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#AutoCompleteTextView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AutoCompleteTextView::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> AutoCompleteTextView {
  let args = m_auto_complete_text_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_auto_complete_text_view__new_attribute_set_int.invoke_new(args)
  m_auto_complete_text_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AutoCompleteTextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_complete_text_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Constructs a new auto-complete text view with the given context's theme, the supplied attribute set, and default styles.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#AutoCompleteTextView(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AutoCompleteTextView::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> AutoCompleteTextView {
  let args = m_auto_complete_text_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_auto_complete_text_view__new_attribute_set_int_int.invoke_new(
    args,
  )
  m_auto_complete_text_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AutoCompleteTextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_complete_text_view__new_attribute_set_int_int_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;IILandroid/content/res/Resources$Theme;)V",
  false,
)

///|
/// Constructs a new auto-complete text view with the given context, the supplied attribute set, default styles, and the theme against which the completion popup should be inflated.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#AutoCompleteTextView(android.content.Context,%20android.util.AttributeSet,%20int,%20int,%20android.content.res.Resources.Theme)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidUtil.IsAttributeSet,
  T4 : @AndroidContentRes.IsResources_Theme,
] AutoCompleteTextView::new_attribute_set_int_int_theme(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
  popup_theme : T4,
) -> AutoCompleteTextView {
  let args = m_auto_complete_text_view__new_attribute_set_int_int_theme.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let held4 = popup_theme.as_resources_theme().as_jobject()
  args.set_obj(4, held4)
  let made = m_auto_complete_text_view__new_attribute_set_int_int_theme.invoke_new(
    args,
  )
  m_auto_complete_text_view__new_attribute_set_int_int_theme.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => AutoCompleteTextView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auto_complete_text_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onAttachedToWindow()>
pub fn AutoCompleteTextView::on_attached_to_window(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__on_commit_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onCommitCompletion", b"(Landroid/view/inputmethod/CompletionInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onCommitCompletion(android.view.inputmethod.CompletionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCompletionInfo] AutoCompleteTextView::on_commit_completion(
  self : AutoCompleteTextView,
  completion : T,
) -> Unit {
  m_auto_complete_text_view__on_commit_completion.invoke_void_obj(
    self.0,
    completion.as_completion_info().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onDetachedFromWindow()>
pub fn AutoCompleteTextView::on_detached_from_window(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__on_display_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onDisplayHint", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onDisplayHint(int)>
pub fn AutoCompleteTextView::on_display_hint(
  self : AutoCompleteTextView,
  hint : Int32,
) -> Unit {
  m_auto_complete_text_view__on_display_hint.invoke_void_i32(self.0, hint)
}

///|
let m_auto_complete_text_view__on_filter_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onFilterComplete", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onFilterComplete(int)>
pub fn AutoCompleteTextView::on_filter_complete(
  self : AutoCompleteTextView,
  count : Int32,
) -> Unit {
  m_auto_complete_text_view__on_filter_complete.invoke_void_i32(self.0, count)
}

///|
let m_auto_complete_text_view__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onFocusChanged", b"(ZILandroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::on_focus_changed(
  self : AutoCompleteTextView,
  focused : Bool,
  direction : Int32,
  previously_focused_rect : T,
) -> Unit {
  let args = m_auto_complete_text_view__on_focus_changed.borrow_args(3)
  args.set_bool(0, focused)
  args.set_i32(1, direction)
  let held2 = previously_focused_rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_auto_complete_text_view__on_focus_changed.invoke_void(self.0, args)
  m_auto_complete_text_view__on_focus_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_auto_complete_text_view__on_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getOnItemClickListener", b"()Landroid/widget/AdapterView$OnItemClickListener;",
  false,
)

///|
/// Returns the listener that is notified whenever the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getOnItemClickListener()>
pub fn AutoCompleteTextView::on_item_click_listener(
  self : AutoCompleteTextView,
) -> AdapterView_OnItemClickListener? {
  let value = m_auto_complete_text_view__on_item_click_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AdapterView_OnItemClickListener::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__on_item_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getOnItemSelectedListener", b"()Landroid/widget/AdapterView$OnItemSelectedListener;",
  false,
)

///|
/// Returns the listener that is notified whenever the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getOnItemSelectedListener()>
pub fn AutoCompleteTextView::on_item_selected_listener(
  self : AutoCompleteTextView,
) -> AdapterView_OnItemSelectedListener? {
  let value = m_auto_complete_text_view__on_item_selected_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AdapterView_OnItemSelectedListener::from_jobject(obj))
  }
}

///|
let m_auto_complete_text_view__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_down(
  self : AutoCompleteTextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_auto_complete_text_view__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_auto_complete_text_view__on_key_down.invoke_bool(self.0, args)
  m_auto_complete_text_view__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_auto_complete_text_view__on_key_pre_ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onKeyPreIme", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_pre_ime(
  self : AutoCompleteTextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_auto_complete_text_view__on_key_pre_ime.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_auto_complete_text_view__on_key_pre_ime.invoke_bool(
    self.0,
    args,
  )
  m_auto_complete_text_view__on_key_pre_ime.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_auto_complete_text_view__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_up(
  self : AutoCompleteTextView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_auto_complete_text_view__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_auto_complete_text_view__on_key_up.invoke_bool(self.0, args)
  m_auto_complete_text_view__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_auto_complete_text_view__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"onWindowFocusChanged", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#onWindowFocusChanged(boolean)>
pub fn AutoCompleteTextView::on_window_focus_changed(
  self : AutoCompleteTextView,
  has_window_focus : Bool,
) -> Unit {
  m_auto_complete_text_view__on_window_focus_changed.invoke_void_bool(
    self.0,
    has_window_focus,
  )
}

///|
let m_auto_complete_text_view__perform_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"performCompletion", b"()V", false,
)

///|
/// Performs the text completion by converting the selected item from the drop down list into a string, replacing the text box's content with this string and finally dismissing the drop
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#performCompletion()>
pub fn AutoCompleteTextView::perform_completion(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__perform_completion.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__perform_filtering : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"performFiltering", b"(Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Starts filtering the content of the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#performFiltering(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::perform_filtering(
  self : AutoCompleteTextView,
  text : T,
  key_code : Int32,
) -> Unit {
  m_auto_complete_text_view__perform_filtering.invoke_void_obj_i32(
    self.0,
    text.to_char_sequence(),
    key_code,
  )
}

///|
let m_auto_complete_text_view__perform_validation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"performValidation", b"()V", false,
)

///|
/// If a validator was set on this view and the current string is not valid, ask the validator to fix it.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#performValidation()>
pub fn AutoCompleteTextView::perform_validation(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__perform_validation.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__refresh_auto_complete_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"refreshAutoCompleteResults", b"()V",
  false,
)

///|
/// Refreshes the auto complete results.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#refreshAutoCompleteResults()>
pub fn AutoCompleteTextView::refresh_auto_complete_results(
  self : AutoCompleteTextView,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_auto_complete_text_view__refresh_auto_complete_results.invoke_void_0(self.0)
}

///|
pub fn AutoCompleteTextView::refresh_auto_complete_results_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_auto_complete_text_view__replace_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"replaceText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Performs the text completion by replacing the current text by the selected item.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#replaceText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::replace_text(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  m_auto_complete_text_view__replace_text.invoke_void_obj(
    self.0,
    text.to_char_sequence(),
  )
}

///|
let m_auto_complete_text_view__set_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setAdapter", b"(Landroid/widget/ListAdapter;)V",
  false,
)

///|
/// Changes the list of data used for auto completion.
/// signature: <T::Landroid/widget/ListAdapter;:Landroid/widget/Filterable;>(TT;)V
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setAdapter(android.widget.ListAdapter)>
pub fn[T : @JniRuntime.JavaObject] AutoCompleteTextView::set_adapter(
  self : AutoCompleteTextView,
  adapter : T,
) -> Unit {
  m_auto_complete_text_view__set_adapter.invoke_void_obj(
    self.0,
    adapter.as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_completion_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setCompletionHint", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the optional hint text that is displayed at the bottom of the the matching list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setCompletionHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_completion_hint(
  self : AutoCompleteTextView,
  hint : T,
) -> Unit {
  m_auto_complete_text_view__set_completion_hint.invoke_void_obj(
    self.0,
    hint.to_char_sequence(),
  )
}

///|
let m_auto_complete_text_view__set_drop_down_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownAnchor", b"(I)V", false,
)

///|
/// Sets the view to which the auto-complete drop down list should anchor.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownAnchor(int)>
pub fn AutoCompleteTextView::set_drop_down_anchor(
  self : AutoCompleteTextView,
  id : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_anchor.invoke_void_i32(self.0, id)
}

///|
let m_auto_complete_text_view__set_drop_down_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownBackgroundDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the background of the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_drop_down_background_drawable(
  self : AutoCompleteTextView,
  d : T,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_background_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_drop_down_background_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownBackgroundResource", b"(I)V",
  false,
)

///|
/// Sets the background of the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownBackgroundResource(int)>
pub fn AutoCompleteTextView::set_drop_down_background_resource(
  self : AutoCompleteTextView,
  id : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_background_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_auto_complete_text_view__set_drop_down_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownHeight", b"(I)V", false,
)

///|
/// Sets the current height for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownHeight(int)>
pub fn AutoCompleteTextView::set_drop_down_height(
  self : AutoCompleteTextView,
  height : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_height.invoke_void_i32(
    self.0,
    height,
  )
}

///|
let m_auto_complete_text_view__set_drop_down_horizontal_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownHorizontalOffset", b"(I)V",
  false,
)

///|
/// Sets the horizontal offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownHorizontalOffset(int)>
pub fn AutoCompleteTextView::set_drop_down_horizontal_offset(
  self : AutoCompleteTextView,
  offset : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_horizontal_offset.invoke_void_i32(
    self.0,
    offset,
  )
}

///|
let m_auto_complete_text_view__set_drop_down_vertical_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownVerticalOffset", b"(I)V",
  false,
)

///|
/// Sets the vertical offset used for the auto-complete drop-down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownVerticalOffset(int)>
pub fn AutoCompleteTextView::set_drop_down_vertical_offset(
  self : AutoCompleteTextView,
  offset : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_vertical_offset.invoke_void_i32(
    self.0,
    offset,
  )
}

///|
let m_auto_complete_text_view__set_drop_down_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setDropDownWidth", b"(I)V", false,
)

///|
/// Sets the current width for the auto-complete drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setDropDownWidth(int)>
pub fn AutoCompleteTextView::set_drop_down_width(
  self : AutoCompleteTextView,
  width : Int32,
) -> Unit {
  m_auto_complete_text_view__set_drop_down_width.invoke_void_i32(self.0, width)
}

///|
let m_auto_complete_text_view__set_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setFrame", b"(IIII)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setFrame(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_frame(
  self : AutoCompleteTextView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Bool {
  let args = m_auto_complete_text_view__set_frame.borrow_args(4)
  args.set_i32(0, l)
  args.set_i32(1, t)
  args.set_i32(2, r)
  args.set_i32(3, b)
  let value = m_auto_complete_text_view__set_frame.invoke_bool(self.0, args)
  m_auto_complete_text_view__set_frame.release_args()
  value
}

///|
let m_auto_complete_text_view__set_input_method_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setInputMethodMode", b"(I)V", false,
)

///|
/// Use this method to specify when the IME should be displayed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setInputMethodMode(int)>
pub fn AutoCompleteTextView::set_input_method_mode(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_auto_complete_text_view__set_input_method_mode.invoke_void_i32(self.0, mode)
}

///|
pub fn AutoCompleteTextView::set_input_method_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_auto_complete_text_view__set_list_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setListSelection", b"(I)V", false,
)

///|
/// Set the position of the dropdown view selection.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setListSelection(int)>
pub fn AutoCompleteTextView::set_list_selection(
  self : AutoCompleteTextView,
  position : Int32,
) -> Unit {
  m_auto_complete_text_view__set_list_selection.invoke_void_i32(
    self.0,
    position,
  )
}

///|
let m_auto_complete_text_view__set_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setOnClickListener", b"(Landroid/view/View$OnClickListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] AutoCompleteTextView::set_on_click_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  m_auto_complete_text_view__set_on_click_listener.invoke_void_obj(
    self.0,
    listener.as_view_on_click_listener().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setOnDismissListener", b"(Landroid/widget/AutoCompleteTextView$OnDismissListener;)V",
  false,
)

///|
/// Set a listener that will be invoked whenever the AutoCompleteTextView's list of completions is dismissed.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnDismissListener(android.widget.AutoCompleteTextView.OnDismissListener)>
pub fn[T : IsAutoCompleteTextView_OnDismissListener] AutoCompleteTextView::set_on_dismiss_listener(
  self : AutoCompleteTextView,
  dismiss_listener : T,
) -> Unit {
  m_auto_complete_text_view__set_on_dismiss_listener.invoke_void_obj(
    self.0,
    dismiss_listener
    .as_auto_complete_text_view_on_dismiss_listener()
    .as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_on_item_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setOnItemClickListener", b"(Landroid/widget/AdapterView$OnItemClickListener;)V",
  false,
)

///|
/// Sets the listener that will be notified when the user clicks an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnItemClickListener(android.widget.AdapterView.OnItemClickListener)>
pub fn[T : IsAdapterView_OnItemClickListener] AutoCompleteTextView::set_on_item_click_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  m_auto_complete_text_view__set_on_item_click_listener.invoke_void_obj(
    self.0,
    l.as_adapter_view_on_item_click_listener().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_on_item_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setOnItemSelectedListener", b"(Landroid/widget/AdapterView$OnItemSelectedListener;)V",
  false,
)

///|
/// Sets the listener that will be notified when the user selects an item in the drop down list.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : IsAdapterView_OnItemSelectedListener] AutoCompleteTextView::set_on_item_selected_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  m_auto_complete_text_view__set_on_item_selected_listener.invoke_void_obj(
    self.0,
    l.as_adapter_view_on_item_selected_listener().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__set_text_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setText", b"(Ljava/lang/CharSequence;Z)V",
  false,
)

///|
/// Like `#setText(CharSequence)`, except that it can disable filtering.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setText(java.lang.CharSequence,%20boolean)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_text_bool(
  self : AutoCompleteTextView,
  text : T,
  filter : Bool,
) -> Unit {
  let args = m_auto_complete_text_view__set_text_bool.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_bool(1, filter)
  m_auto_complete_text_view__set_text_bool.invoke_void(self.0, args)
  m_auto_complete_text_view__set_text_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_auto_complete_text_view__set_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setThreshold", b"(I)V", false,
)

///|
/// Specifies the minimum number of characters the user has to type in the edit box before the drop down list is shown.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setThreshold(int)>
pub fn AutoCompleteTextView::set_threshold(
  self : AutoCompleteTextView,
  threshold : Int32,
) -> Unit {
  m_auto_complete_text_view__set_threshold.invoke_void_i32(self.0, threshold)
}

///|
let m_auto_complete_text_view__set_validator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"setValidator", b"(Landroid/widget/AutoCompleteTextView$Validator;)V",
  false,
)

///|
/// Sets the validator used to perform text validation.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#setValidator(android.widget.AutoCompleteTextView.Validator)>
pub fn[T : IsAutoCompleteTextView_Validator] AutoCompleteTextView::set_validator(
  self : AutoCompleteTextView,
  validator : T,
) -> Unit {
  m_auto_complete_text_view__set_validator.invoke_void_obj(
    self.0,
    validator.as_auto_complete_text_view_validator().as_jobject(),
  )
}

///|
let m_auto_complete_text_view__show_drop_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"showDropDown", b"()V", false,
)

///|
/// Displays the drop down on screen.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#showDropDown()>
pub fn AutoCompleteTextView::show_drop_down(
  self : AutoCompleteTextView,
) -> Unit {
  m_auto_complete_text_view__show_drop_down.invoke_void_0(self.0)
}

///|
let m_auto_complete_text_view__threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getThreshold", b"()I", false,
)

///|
/// Returns the number of characters the user must type before the drop down list is shown.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getThreshold()>
pub fn AutoCompleteTextView::threshold(self : AutoCompleteTextView) -> Int32 {
  let value = m_auto_complete_text_view__threshold.invoke_i32_0(self.0)
  value
}

///|
let m_auto_complete_text_view__validator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AutoCompleteTextView", b"getValidator", b"()Landroid/widget/AutoCompleteTextView$Validator;",
  false,
)

///|
/// Returns the Validator set with `#setValidator`, or null if it was not set.
/// Docs: <https://developer.android.com/reference/android/widget/AutoCompleteTextView#getValidator()>
pub fn AutoCompleteTextView::validator(
  self : AutoCompleteTextView,
) -> AutoCompleteTextView_Validator? {
  let value = m_auto_complete_text_view__validator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AutoCompleteTextView_Validator::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoCompleteTextView::cast(
  obj : T,
) -> AutoCompleteTextView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getFreezesText()>
pub fn AutoCompleteTextView::freezes_text(self : AutoCompleteTextView) -> Bool {
  self.as_edit_text().freezes_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getDefaultEditable()>
pub fn AutoCompleteTextView::default_editable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_edit_text().default_editable()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getDefaultMovementMethod()>
pub fn AutoCompleteTextView::default_movement_method(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObject? {
  self.as_edit_text().default_movement_method()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#getText()>
pub fn AutoCompleteTextView::text(
  self : AutoCompleteTextView,
) -> @AndroidText.Editable? {
  self.as_edit_text().text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setText(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextView_BufferType] AutoCompleteTextView::set_text_buffer_type(
  self : AutoCompleteTextView,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_edit_text().set_text_buffer_type(text, type_)
}

///|
/// Convenience for `Selection#setSelection(Spannable, int, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setSelection(int,%20int)>
pub fn AutoCompleteTextView::set_selection_int(
  self : AutoCompleteTextView,
  start : Int32,
  stop : Int32,
) -> Unit {
  self.as_edit_text().set_selection_int(start, stop)
}

///|
/// Convenience for `Selection#setSelection(Spannable, int)`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setSelection(int)>
pub fn AutoCompleteTextView::set_selection(
  self : AutoCompleteTextView,
  index : Int32,
) -> Unit {
  self.as_edit_text().set_selection(index)
}

///|
/// Convenience for `Selection#selectAll`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#selectAll()>
pub fn AutoCompleteTextView::select_all(self : AutoCompleteTextView) -> Unit {
  self.as_edit_text().select_all()
}

///|
/// Convenience for `Selection#extendSelection`.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#extendSelection(int)>
pub fn AutoCompleteTextView::extend_selection(
  self : AutoCompleteTextView,
  index : Int32,
) -> Unit {
  self.as_edit_text().extend_selection(index)
}

///|
/// Causes words in the text that are longer than the view's width to be ellipsized instead of broken in the middle.
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : @AndroidText.IsTextUtils_TruncateAt] AutoCompleteTextView::set_ellipsize(
  self : AutoCompleteTextView,
  ellipsis : T,
) -> Unit {
  self.as_edit_text().set_ellipsize(ellipsis)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_shortcut(
  self : AutoCompleteTextView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_edit_text().on_key_shortcut(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/EditText#onTextContextMenuItem(int)>
pub fn AutoCompleteTextView::on_text_context_menu_item(
  self : AutoCompleteTextView,
  id : Int32,
) -> Bool {
  self.as_edit_text().on_text_context_menu_item(id)
}

///|
/// Enables styls shortcuts, e.g.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EditText#setStyleShortcutsEnabled(boolean)>
pub fn AutoCompleteTextView::set_style_shortcuts_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_edit_text().set_style_shortcuts_enabled(enabled)
}

///|
/// Return true if style shortcut is enabled, otherwise returns false.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/EditText#isStyleShortcutEnabled()>
pub fn AutoCompleteTextView::is_style_shortcut_enabled(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_edit_text().is_style_shortcut_enabled()
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn AutoCompleteTextView::set_auto_size_text_type_with_defaults(
  self : AutoCompleteTextView,
  auto_size_text_type : Int32,
) -> Unit {
  self.as_text_view().set_auto_size_text_type_with_defaults(auto_size_text_type)
}

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_auto_size_text_type_uniform_with_configuration(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::set_auto_size_text_type_uniform_with_preset_sizes(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::auto_size_text_type(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().auto_size_text_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeStepGranularity()>
pub fn AutoCompleteTextView::auto_size_step_granularity(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().auto_size_step_granularity()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMinTextSize()>
pub fn AutoCompleteTextView::auto_size_min_text_size(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().auto_size_min_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeMaxTextSize()>
pub fn AutoCompleteTextView::auto_size_max_text_size(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().auto_size_max_text_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoSizeTextAvailableSizes()>
pub fn AutoCompleteTextView::auto_size_text_available_sizes(
  self : AutoCompleteTextView,
) -> @JniRuntime.JIntArray? {
  self.as_text_view().auto_size_text_available_sizes()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEnabled(boolean)>
pub fn AutoCompleteTextView::set_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_text_view().set_enabled(enabled)
}

///|
/// Sets the typeface and style in which the text should be displayed, and turns on the fake bold and italic bits in the Paint if the Typeface that you provided does not have all the bits
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface,%20int)>
pub fn[T : @AndroidGraphics.IsTypeface] AutoCompleteTextView::set_typeface_int(
  self : AutoCompleteTextView,
  tf : T?,
  style : Int32,
) -> Unit {
  self.as_text_view().set_typeface_int(tf, style)
}

///|
/// Returns the length, in characters, of the text managed by this TextView
/// Docs: <https://developer.android.com/reference/android/widget/TextView#length()>
pub fn AutoCompleteTextView::length(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().length()
}

///|
/// Return the text that TextView is displaying as an Editable object.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEditableText()>
pub fn AutoCompleteTextView::editable_text(
  self : AutoCompleteTextView,
) -> @AndroidText.Editable? {
  self.as_text_view().editable_text()
}

///|
/// Gets the vertical distance between lines of text, in pixels.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineHeight()>
pub fn AutoCompleteTextView::line_height(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().line_height()
}

///|
/// Gets the `android.text.Layout` that is currently being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLayout()>
pub fn AutoCompleteTextView::get_layout(
  self : AutoCompleteTextView,
) -> @AndroidText.Layout? {
  self.as_text_view().get_layout()
}

///|
/// Gets the current `KeyListener` for the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getKeyListener()>
pub fn AutoCompleteTextView::key_listener(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObject? {
  self.as_text_view().key_listener()
}

///|
/// Sets the key listener to be used with this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setKeyListener(android.text.method.KeyListener)>
pub fn AutoCompleteTextView::set_key_listener(
  self : AutoCompleteTextView,
  input : @JniRuntime.JObject,
) -> Unit {
  self.as_text_view().set_key_listener(input)
}

///|
/// Gets the `android.text.method.MovementMethod` being used for this TextView, which provides positioning, scrolling, and text selection functionality.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMovementMethod()>
pub fn AutoCompleteTextView::movement_method(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObject? {
  self.as_text_view().movement_method()
}

///|
/// Sets the `android.text.method.MovementMethod` for handling arrow key movement for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMovementMethod(android.text.method.MovementMethod)>
pub fn AutoCompleteTextView::set_movement_method(
  self : AutoCompleteTextView,
  movement : @JniRuntime.JObject,
) -> Unit {
  self.as_text_view().set_movement_method(movement)
}

///|
/// Gets the current `android.text.method.TransformationMethod` for the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTransformationMethod()>
pub fn AutoCompleteTextView::transformation_method(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObject? {
  self.as_text_view().transformation_method()
}

///|
/// Sets the transformation that is applied to the text that this TextView is displaying.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTransformationMethod(android.text.method.TransformationMethod)>
pub fn AutoCompleteTextView::set_transformation_method(
  self : AutoCompleteTextView,
  method_ : @JniRuntime.JObject,
) -> Unit {
  self.as_text_view().set_transformation_method(method_)
}

///|
/// Returns the top padding of the view, plus space for the top Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingTop()>
pub fn AutoCompleteTextView::compound_padding_top(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_top()
}

///|
/// Returns the bottom padding of the view, plus space for the bottom Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingBottom()>
pub fn AutoCompleteTextView::compound_padding_bottom(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_bottom()
}

///|
/// Returns the left padding of the view, plus space for the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingLeft()>
pub fn AutoCompleteTextView::compound_padding_left(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_left()
}

///|
/// Returns the right padding of the view, plus space for the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingRight()>
pub fn AutoCompleteTextView::compound_padding_right(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_right()
}

///|
/// Returns the start padding of the view, plus space for the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingStart()>
pub fn AutoCompleteTextView::compound_padding_start(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_start()
}

///|
/// Returns the end padding of the view, plus space for the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundPaddingEnd()>
pub fn AutoCompleteTextView::compound_padding_end(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_padding_end()
}

///|
/// Returns the extended top padding of the view, including both the top Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingTop()>
pub fn AutoCompleteTextView::extended_padding_top(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().extended_padding_top()
}

///|
/// Returns the extended bottom padding of the view, including both the bottom Drawable if any and any extra space to keep more than maxLines of text from showing.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getExtendedPaddingBottom()>
pub fn AutoCompleteTextView::extended_padding_bottom(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().extended_padding_bottom()
}

///|
/// Returns the total left padding of the view, including the left Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingLeft()>
pub fn AutoCompleteTextView::total_padding_left(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_left()
}

///|
/// Returns the total right padding of the view, including the right Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingRight()>
pub fn AutoCompleteTextView::total_padding_right(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_right()
}

///|
/// Returns the total start padding of the view, including the start Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingStart()>
pub fn AutoCompleteTextView::total_padding_start(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_start()
}

///|
/// Returns the total end padding of the view, including the end Drawable if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingEnd()>
pub fn AutoCompleteTextView::total_padding_end(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_end()
}

///|
/// Returns the total top padding of the view, including the top Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingTop()>
pub fn AutoCompleteTextView::total_padding_top(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_top()
}

///|
/// Returns the total bottom padding of the view, including the bottom Drawable if any, the extra space to keep more than maxLines from showing, and the vertical offset for gravity, if
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTotalPaddingBottom()>
pub fn AutoCompleteTextView::total_padding_bottom(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().total_padding_bottom()
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawables(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] AutoCompleteTextView::set_compound_drawables(
  self : AutoCompleteTextView,
  left : T0?,
  top : T1?,
  right : T2?,
  bottom : T3?,
) -> Unit {
  self.as_text_view().set_compound_drawables(left, top, right, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the left of, above, to the right of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_compound_drawables_with_intrinsic_bounds_int_int_int_int(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::set_compound_drawables_with_intrinsic_bounds(
  self : AutoCompleteTextView,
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
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelative(android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidGraphicsDrawable.IsDrawable,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
] AutoCompleteTextView::set_compound_drawables_relative(
  self : AutoCompleteTextView,
  start : T0?,
  top : T1?,
  end : T2?,
  bottom : T3?,
) -> Unit {
  self.as_text_view().set_compound_drawables_relative(start, top, end, bottom)
}

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablesRelativeWithIntrinsicBounds(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::set_compound_drawables_relative_with_intrinsic_bounds(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::compound_drawables(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables()
}

///|
/// Returns drawables for the start, top, end, and bottom borders.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablesRelative()>
pub fn AutoCompleteTextView::compound_drawables_relative(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  self.as_text_view().compound_drawables_relative()
}

///|
/// Sets the size of the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawablePadding(int)>
pub fn AutoCompleteTextView::set_compound_drawable_padding(
  self : AutoCompleteTextView,
  pad : Int32,
) -> Unit {
  self.as_text_view().set_compound_drawable_padding(pad)
}

///|
/// Returns the padding between the compound drawables and the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawablePadding()>
pub fn AutoCompleteTextView::compound_drawable_padding(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compound_drawable_padding()
}

///|
/// Applies a tint to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_compound_drawable_tint_list(
  self : AutoCompleteTextView,
  tint : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_list(tint)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintList()>
pub fn AutoCompleteTextView::compound_drawable_tint_list(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().compound_drawable_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AutoCompleteTextView::set_compound_drawable_tint_mode(
  self : AutoCompleteTextView,
  tint_mode : T?,
) -> Unit {
  self.as_text_view().set_compound_drawable_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setCompoundDrawableTintList(ColorStateList)` to the compound drawables.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCompoundDrawableTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AutoCompleteTextView::set_compound_drawable_tint_blend_mode(
  self : AutoCompleteTextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_compound_drawable_tint_blend_mode(blend_mode)
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintMode()>
pub fn AutoCompleteTextView::compound_drawable_tint_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_text_view().compound_drawable_tint_mode()
}

///|
/// Returns the blending mode used to apply the tint to the compound drawables, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCompoundDrawableTintBlendMode()>
pub fn AutoCompleteTextView::compound_drawable_tint_blend_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_text_view().compound_drawable_tint_blend_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPadding(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_padding(
  self : AutoCompleteTextView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_text_view().set_padding(left, top, right, bottom)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::set_padding_relative(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::set_first_baseline_to_top_height(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::set_last_baseline_to_bottom_height(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::first_baseline_to_top_height(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().first_baseline_to_top_height()
}

///|
/// Returns the distance between the last text baseline and the bottom of this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLastBaselineToBottomHeight()>
pub fn AutoCompleteTextView::last_baseline_to_bottom_height(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().last_baseline_to_bottom_height()
}

///|
/// Gets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutoLinkMask()>
pub fn AutoCompleteTextView::auto_link_mask(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().auto_link_mask()
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_text_select_handle(
  self : AutoCompleteTextView,
  text_select_handle : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle(text_select_handle)
}

///|
/// Sets the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandle(int)>
pub fn AutoCompleteTextView::set_text_select_handle_int(
  self : AutoCompleteTextView,
  text_select_handle : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_int(text_select_handle)
}

///|
/// Returns the Drawable corresponding to the selection handle used for positioning the cursor within text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandle()>
pub fn AutoCompleteTextView::text_select_handle(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle()
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_text_select_handle_left(
  self : AutoCompleteTextView,
  text_select_handle_left : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left(text_select_handle_left)
}

///|
/// Sets the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleLeft(int)>
pub fn AutoCompleteTextView::set_text_select_handle_left_int(
  self : AutoCompleteTextView,
  text_select_handle_left : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_left_int(text_select_handle_left)
}

///|
/// Returns the Drawable corresponding to the left handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleLeft()>
pub fn AutoCompleteTextView::text_select_handle_left(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_left()
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_text_select_handle_right(
  self : AutoCompleteTextView,
  text_select_handle_right : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right(text_select_handle_right)
}

///|
/// Sets the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSelectHandleRight(int)>
pub fn AutoCompleteTextView::set_text_select_handle_right_int(
  self : AutoCompleteTextView,
  text_select_handle_right : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_select_handle_right_int(text_select_handle_right)
}

///|
/// Returns the Drawable corresponding to the right handle used for selecting text.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSelectHandleRight()>
pub fn AutoCompleteTextView::text_select_handle_right(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_select_handle_right()
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_text_cursor_drawable(
  self : AutoCompleteTextView,
  text_cursor_drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable(text_cursor_drawable)
}

///|
/// Sets the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextCursorDrawable(int)>
pub fn AutoCompleteTextView::set_text_cursor_drawable_int(
  self : AutoCompleteTextView,
  text_cursor_drawable : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_cursor_drawable_int(text_cursor_drawable)
}

///|
/// Returns the Drawable corresponding to the text cursor.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextCursorDrawable()>
pub fn AutoCompleteTextView::text_cursor_drawable(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_text_view().text_cursor_drawable()
}

///|
/// Sets the text appearance from the specified style resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(int)>
pub fn AutoCompleteTextView::set_text_appearance(
  self : AutoCompleteTextView,
  res_id : Int32,
) -> Unit {
  self.as_text_view().set_text_appearance(res_id)
}

///|
/// Sets the text color, size, style, hint color, and highlight color from the specified TextAppearance resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextAppearance(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AutoCompleteTextView::set_text_appearance_context_int(
  self : AutoCompleteTextView,
  context : T,
  res_id : Int32,
) -> Unit {
  self.as_text_view().set_text_appearance_context_int(context, res_id)
}

///|
/// Get the default primary `Locale` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocale()>
pub fn AutoCompleteTextView::text_locale(
  self : AutoCompleteTextView,
) -> @JavaUtil.Locale {
  self.as_text_view().text_locale()
}

///|
/// Get the default `LocaleList` of the text in this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextLocales()>
pub fn AutoCompleteTextView::text_locales(
  self : AutoCompleteTextView,
) -> @AndroidOs.LocaleList {
  self.as_text_view().text_locales()
}

///|
/// Set the default `Locale` of the text in this TextView to a one-member `LocaleList` containing just the given Locale.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] AutoCompleteTextView::set_text_locale(
  self : AutoCompleteTextView,
  locale : T,
) -> Unit {
  self.as_text_view().set_text_locale(locale)
}

///|
/// Set the default `LocaleList` of the text in this TextView to the given value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] AutoCompleteTextView::set_text_locales(
  self : AutoCompleteTextView,
  locales : T,
) -> Unit {
  self.as_text_view().set_text_locales(locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AutoCompleteTextView::on_configuration_changed(
  self : AutoCompleteTextView,
  new_config : T,
) -> Unit {
  self.as_text_view().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSize()>
pub fn AutoCompleteTextView::text_size(self : AutoCompleteTextView) -> Float {
  self.as_text_view().text_size()
}

///|
/// Set the default text size to the given value, interpreted as "scaled pixel" units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(float)>
pub fn AutoCompleteTextView::set_text_size(
  self : AutoCompleteTextView,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_size(size)
}

///|
/// Set the default text size to a given unit and value.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextSize(int,%20float)>
pub fn AutoCompleteTextView::set_text_size_int_float(
  self : AutoCompleteTextView,
  unit : Int32,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_size_int_float(unit, size)
}

///|
/// Gets the text size unit defined by the developer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextSizeUnit()>
pub fn AutoCompleteTextView::text_size_unit(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().text_size_unit()
}

///|
/// Gets the extent by which text should be stretched horizontally.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextScaleX()>
pub fn AutoCompleteTextView::text_scale_x(self : AutoCompleteTextView) -> Float {
  self.as_text_view().text_scale_x()
}

///|
/// Sets the horizontal scale factor for text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextScaleX(float)>
pub fn AutoCompleteTextView::set_text_scale_x(
  self : AutoCompleteTextView,
  size : Float,
) -> Unit {
  self.as_text_view().set_text_scale_x(size)
}

///|
/// Sets the typeface and style in which the text should be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTypeface(android.graphics.Typeface)>
pub fn[T : @AndroidGraphics.IsTypeface] AutoCompleteTextView::set_typeface(
  self : AutoCompleteTextView,
  tf : T?,
) -> Unit {
  self.as_text_view().set_typeface(tf)
}

///|
/// Gets the current `Typeface` that is used to style the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTypeface()>
pub fn AutoCompleteTextView::typeface(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Typeface? {
  self.as_text_view().typeface()
}

///|
/// Set the TextView's elegant height metrics flag.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setElegantTextHeight(boolean)>
pub fn AutoCompleteTextView::set_elegant_text_height(
  self : AutoCompleteTextView,
  elegant : Bool,
) -> Unit {
  self.as_text_view().set_elegant_text_height(elegant)
}

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFallbackLineSpacing(boolean)>
pub fn AutoCompleteTextView::set_fallback_line_spacing(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_fallback_line_spacing(enabled)
}

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setUseBoundsForWidth(boolean)>
pub fn AutoCompleteTextView::set_use_bounds_for_width(
  self : AutoCompleteTextView,
  use_bounds_for_width : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_use_bounds_for_width(use_bounds_for_width)
}

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUseBoundsForWidth()>
pub fn AutoCompleteTextView::use_bounds_for_width(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().use_bounds_for_width()
}

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn AutoCompleteTextView::set_shift_drawing_offset_for_start_overhang(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::shift_drawing_offset_for_start_overhang(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().shift_drawing_offset_for_start_overhang()
}

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] AutoCompleteTextView::set_minimum_font_metrics(
  self : AutoCompleteTextView,
  minimum_font_metrics : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_minimum_font_metrics(minimum_font_metrics)
}

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinimumFontMetrics()>
pub fn AutoCompleteTextView::minimum_font_metrics(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  self.as_text_view().minimum_font_metrics()
}

///|
/// Returns true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isLocalePreferredLineHeightForMinimumUsed()>
pub fn AutoCompleteTextView::is_locale_preferred_line_height_for_minimum_used(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_locale_preferred_line_height_for_minimum_used()
}

///|
/// Set true if the locale preferred line height is used for the minimum line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLocalePreferredLineHeightForMinimumUsed(boolean)>
pub fn AutoCompleteTextView::set_locale_preferred_line_height_for_minimum_used(
  self : AutoCompleteTextView,
  flag : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_locale_preferred_line_height_for_minimum_used(flag)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isFallbackLineSpacing()>
pub fn AutoCompleteTextView::is_fallback_line_spacing(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_fallback_line_spacing()
}

///|
/// Get the value of the TextView's elegant height metrics flag.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isElegantTextHeight()>
pub fn AutoCompleteTextView::is_elegant_text_height(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_elegant_text_height()
}

///|
/// Gets the text letter-space value, which determines the spacing between characters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLetterSpacing()>
pub fn AutoCompleteTextView::letter_spacing(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().letter_spacing()
}

///|
/// Sets text letter-spacing in em units.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLetterSpacing(float)>
pub fn AutoCompleteTextView::set_letter_spacing(
  self : AutoCompleteTextView,
  letter_spacing : Float,
) -> Unit {
  self.as_text_view().set_letter_spacing(letter_spacing)
}

///|
/// Returns the font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontFeatureSettings()>
pub fn AutoCompleteTextView::font_feature_settings(
  self : AutoCompleteTextView,
) -> String? {
  self.as_text_view().font_feature_settings()
}

///|
/// Returns the font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFontVariationSettings()>
pub fn AutoCompleteTextView::font_variation_settings(
  self : AutoCompleteTextView,
) -> String? {
  self.as_text_view().font_variation_settings()
}

///|
/// Sets the break strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setBreakStrategy(int)>
pub fn AutoCompleteTextView::set_break_strategy(
  self : AutoCompleteTextView,
  break_strategy : Int32,
) -> Unit {
  self.as_text_view().set_break_strategy(break_strategy)
}

///|
/// Gets the current strategy for breaking paragraphs into lines.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBreakStrategy()>
pub fn AutoCompleteTextView::break_strategy(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().break_strategy()
}

///|
/// Sets the frequency of automatic hyphenation to use when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHyphenationFrequency(int)>
pub fn AutoCompleteTextView::set_hyphenation_frequency(
  self : AutoCompleteTextView,
  hyphenation_frequency : Int32,
) -> Unit {
  self.as_text_view().set_hyphenation_frequency(hyphenation_frequency)
}

///|
/// Gets the current frequency of automatic hyphenation to be used when determining word breaks.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHyphenationFrequency()>
pub fn AutoCompleteTextView::hyphenation_frequency(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().hyphenation_frequency()
}

///|
/// Sets the line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakStyle(int)>
pub fn AutoCompleteTextView::set_line_break_style(
  self : AutoCompleteTextView,
  line_break_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_style(line_break_style)
}

///|
/// Sets the line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineBreakWordStyle(int)>
pub fn AutoCompleteTextView::set_line_break_word_style(
  self : AutoCompleteTextView,
  line_break_word_style : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_break_word_style(line_break_word_style)
}

///|
/// Gets the current line-break style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakStyle()>
pub fn AutoCompleteTextView::line_break_style(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_style()
}

///|
/// Gets the current line-break word style for text wrapping.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBreakWordStyle()>
pub fn AutoCompleteTextView::line_break_word_style(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().line_break_word_style()
}

///|
/// Gets the parameters for text layout precomputation, for use with `PrecomputedText`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextMetricsParams()>
pub fn AutoCompleteTextView::text_metrics_params(
  self : AutoCompleteTextView,
) -> @AndroidText.PrecomputedText_Params raise @JniRuntime.JniError {
  self.as_text_view().text_metrics_params()
}

///|
/// Apply the text layout parameter.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextMetricsParams(android.text.PrecomputedText.Params)>
pub fn[T : @AndroidText.IsPrecomputedText_Params] AutoCompleteTextView::set_text_metrics_params(
  self : AutoCompleteTextView,
  params : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_text_metrics_params(params)
}

///|
/// Set justification mode.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setJustificationMode(int)>
pub fn AutoCompleteTextView::set_justification_mode(
  self : AutoCompleteTextView,
  justification_mode : Int32,
) -> Unit {
  self.as_text_view().set_justification_mode(justification_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getJustificationMode()>
pub fn AutoCompleteTextView::justification_mode(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().justification_mode()
}

///|
/// Sets font feature settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontFeatureSettings(java.lang.String)>
pub fn AutoCompleteTextView::set_font_feature_settings(
  self : AutoCompleteTextView,
  font_feature_settings : String?,
) -> Unit {
  self.as_text_view().set_font_feature_settings(font_feature_settings)
}

///|
/// Sets TrueType or OpenType font variation settings.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFontVariationSettings(java.lang.String)>
pub fn AutoCompleteTextView::set_font_variation_settings(
  self : AutoCompleteTextView,
  font_variation_settings : String?,
) -> Bool {
  self.as_text_view().set_font_variation_settings(font_variation_settings)
}

///|
/// Sets the text color for all the states (normal, selected, focused) to be this color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(int)>
pub fn AutoCompleteTextView::set_text_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_text_view().set_text_color(color)
}

///|
/// Sets the text color.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_text_color_color_state_list(
  self : AutoCompleteTextView,
  colors : T,
) -> Unit {
  self.as_text_view().set_text_color_color_state_list(colors)
}

///|
/// Gets the text colors for the different states (normal, selected, focused) of the TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextColors()>
pub fn AutoCompleteTextView::text_colors(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().text_colors()
}

///|
/// Return the current color selected for normal text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentTextColor()>
pub fn AutoCompleteTextView::current_text_color(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().current_text_color()
}

///|
/// Sets the color used to display the selection highlight.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlightColor(int)>
pub fn AutoCompleteTextView::set_highlight_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_text_view().set_highlight_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlightColor()>
pub fn AutoCompleteTextView::highlight_color(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().highlight_color()
}

///|
/// Sets whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShowSoftInputOnFocus(boolean)>
pub fn AutoCompleteTextView::set_show_soft_input_on_focus(
  self : AutoCompleteTextView,
  show : Bool,
) -> Unit {
  self.as_text_view().set_show_soft_input_on_focus(show)
}

///|
/// Returns whether the soft input method will be made visible when this TextView gets focused.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShowSoftInputOnFocus()>
pub fn AutoCompleteTextView::show_soft_input_on_focus(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().show_soft_input_on_focus()
}

///|
/// Gives the text a shadow of the specified blur radius and color, the specified distance from its drawn position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setShadowLayer(float,%20float,%20float,%20int)>
pub fn AutoCompleteTextView::set_shadow_layer(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::shadow_radius(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().shadow_radius()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDx()>
pub fn AutoCompleteTextView::shadow_dx(self : AutoCompleteTextView) -> Float {
  self.as_text_view().shadow_dx()
}

///|
/// Gets the vertical offset of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowDy()>
pub fn AutoCompleteTextView::shadow_dy(self : AutoCompleteTextView) -> Float {
  self.as_text_view().shadow_dy()
}

///|
/// Gets the color of the shadow layer.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getShadowColor()>
pub fn AutoCompleteTextView::shadow_color(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().shadow_color()
}

///|
/// Gets the `TextPaint` used for the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaint()>
pub fn AutoCompleteTextView::paint(
  self : AutoCompleteTextView,
) -> @AndroidText.TextPaint? {
  self.as_text_view().paint()
}

///|
/// Sets the autolink mask of the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAutoLinkMask(int)>
pub fn AutoCompleteTextView::set_auto_link_mask(
  self : AutoCompleteTextView,
  mask : Int32,
) -> Unit {
  self.as_text_view().set_auto_link_mask(mask)
}

///|
/// Sets whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinksClickable(boolean)>
pub fn AutoCompleteTextView::set_links_clickable(
  self : AutoCompleteTextView,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_links_clickable(whether)
}

///|
/// Returns whether the movement method will automatically be set to `LinkMovementMethod` if `#setAutoLinkMask` has been set to nonzero and links are detected in `#setText`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinksClickable()>
pub fn AutoCompleteTextView::links_clickable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().links_clickable()
}

///|
/// Returns the list of `android.text.style.URLSpan URLSpans` attached to the text (by `Linkify` or otherwise) if any.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getUrls()>
pub fn AutoCompleteTextView::urls(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@AndroidTextStyle.URLSpan]? {
  self.as_text_view().urls()
}

///|
/// Sets the color of the hint text for all the states (disabled, focussed, selected...) of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(int)>
pub fn AutoCompleteTextView::set_hint_text_color_int(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_text_view().set_hint_text_color_int(color)
}

///|
/// Sets the color of the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHintTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_hint_text_color(
  self : AutoCompleteTextView,
  colors : T,
) -> Unit {
  self.as_text_view().set_hint_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHintTextColors()>
pub fn AutoCompleteTextView::hint_text_colors(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().hint_text_colors()
}

///|
/// Return the current color selected to paint the hint text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCurrentHintTextColor()>
pub fn AutoCompleteTextView::current_hint_text_color(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().current_hint_text_color()
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(int)>
pub fn AutoCompleteTextView::set_link_text_color_int(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_text_view().set_link_text_color_int(color)
}

///|
/// Sets the color of links in the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLinkTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_link_text_color(
  self : AutoCompleteTextView,
  colors : T,
) -> Unit {
  self.as_text_view().set_link_text_color(colors)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLinkTextColors()>
pub fn AutoCompleteTextView::link_text_colors(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_text_view().link_text_colors()
}

///|
/// Sets the horizontal alignment of the text and the vertical gravity that will be used when there is extra space in the TextView beyond what is required for the text itself.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setGravity(int)>
pub fn AutoCompleteTextView::set_gravity(
  self : AutoCompleteTextView,
  gravity : Int32,
) -> Unit {
  self.as_text_view().set_gravity(gravity)
}

///|
/// Returns the horizontal and vertical alignment of this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getGravity()>
pub fn AutoCompleteTextView::gravity(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().gravity()
}

///|
/// Gets the flags on the Paint being used to display the text.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPaintFlags()>
pub fn AutoCompleteTextView::paint_flags(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().paint_flags()
}

///|
/// Sets flags on the Paint being used to display the text and reflows the text if they are different from the old flags.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPaintFlags(int)>
pub fn AutoCompleteTextView::set_paint_flags(
  self : AutoCompleteTextView,
  flags : Int32,
) -> Unit {
  self.as_text_view().set_paint_flags(flags)
}

///|
/// Sets whether the text should be allowed to be wider than the View is.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHorizontallyScrolling(boolean)>
pub fn AutoCompleteTextView::set_horizontally_scrolling(
  self : AutoCompleteTextView,
  whether : Bool,
) -> Unit {
  self.as_text_view().set_horizontally_scrolling(whether)
}

///|
/// Returns whether the text is allowed to be wider than the View.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isHorizontallyScrollable()>
pub fn AutoCompleteTextView::is_horizontally_scrollable(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_horizontally_scrollable()
}

///|
/// Sets the height of the TextView to be at least `minLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinLines(int)>
pub fn AutoCompleteTextView::set_min_lines(
  self : AutoCompleteTextView,
  min_lines : Int32,
) -> Unit {
  self.as_text_view().set_min_lines(min_lines)
}

///|
/// Returns the minimum height of TextView in terms of number of lines or -1 if the minimum height was set using `#setMinHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinLines()>
pub fn AutoCompleteTextView::min_lines(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().min_lines()
}

///|
/// Sets the height of the TextView to be at least `minPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinHeight(int)>
pub fn AutoCompleteTextView::set_min_height(
  self : AutoCompleteTextView,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_height(min_pixels)
}

///|
/// Returns the minimum height of TextView in terms of pixels or -1 if the minimum height was set using `#setMinLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinHeight()>
pub fn AutoCompleteTextView::min_height(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().min_height()
}

///|
/// Sets the height of the TextView to be at most `maxLines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxLines(int)>
pub fn AutoCompleteTextView::set_max_lines(
  self : AutoCompleteTextView,
  max_lines : Int32,
) -> Unit {
  self.as_text_view().set_max_lines(max_lines)
}

///|
/// Returns the maximum height of TextView in terms of number of lines or -1 if the maximum height was set using `#setMaxHeight(int)` or `#setHeight(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxLines()>
pub fn AutoCompleteTextView::max_lines(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().max_lines()
}

///|
/// Sets the height of the TextView to be at most `maxPixels` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxHeight(int)>
pub fn AutoCompleteTextView::set_max_height(
  self : AutoCompleteTextView,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_height(max_pixels)
}

///|
/// Returns the maximum height of TextView in terms of pixels or -1 if the maximum height was set using `#setMaxLines(int)` or `#setLines(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxHeight()>
pub fn AutoCompleteTextView::max_height(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().max_height()
}

///|
/// Sets the height of the TextView to be exactly `lines` tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLines(int)>
pub fn AutoCompleteTextView::set_lines(
  self : AutoCompleteTextView,
  lines : Int32,
) -> Unit {
  self.as_text_view().set_lines(lines)
}

///|
/// Sets the height of the TextView to be exactly pixels tall.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHeight(int)>
pub fn AutoCompleteTextView::set_height(
  self : AutoCompleteTextView,
  pixels : Int32,
) -> Unit {
  self.as_text_view().set_height(pixels)
}

///|
/// Sets the width of the TextView to be at least `minEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinEms(int)>
pub fn AutoCompleteTextView::set_min_ems(
  self : AutoCompleteTextView,
  min_ems : Int32,
) -> Unit {
  self.as_text_view().set_min_ems(min_ems)
}

///|
/// Returns the minimum width of TextView in terms of ems or -1 if the minimum width was set using `#setMinWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinEms()>
pub fn AutoCompleteTextView::min_ems(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().min_ems()
}

///|
/// Sets the width of the TextView to be at least `minPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMinWidth(int)>
pub fn AutoCompleteTextView::set_min_width(
  self : AutoCompleteTextView,
  min_pixels : Int32,
) -> Unit {
  self.as_text_view().set_min_width(min_pixels)
}

///|
/// Returns the minimum width of TextView in terms of pixels or -1 if the minimum width was set using `#setMinEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMinWidth()>
pub fn AutoCompleteTextView::min_width(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().min_width()
}

///|
/// Sets the width of the TextView to be at most `maxEms` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxEms(int)>
pub fn AutoCompleteTextView::set_max_ems(
  self : AutoCompleteTextView,
  max_ems : Int32,
) -> Unit {
  self.as_text_view().set_max_ems(max_ems)
}

///|
/// Returns the maximum width of TextView in terms of ems or -1 if the maximum width was set using `#setMaxWidth(int)` or `#setWidth(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxEms()>
pub fn AutoCompleteTextView::max_ems(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().max_ems()
}

///|
/// Sets the width of the TextView to be at most `maxPixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMaxWidth(int)>
pub fn AutoCompleteTextView::set_max_width(
  self : AutoCompleteTextView,
  max_pixels : Int32,
) -> Unit {
  self.as_text_view().set_max_width(max_pixels)
}

///|
/// Returns the maximum width of TextView in terms of pixels or -1 if the maximum width was set using `#setMaxEms(int)` or `#setEms(int)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMaxWidth()>
pub fn AutoCompleteTextView::max_width(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().max_width()
}

///|
/// Sets the width of the TextView to be exactly `ems` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEms(int)>
pub fn AutoCompleteTextView::set_ems(
  self : AutoCompleteTextView,
  ems : Int32,
) -> Unit {
  self.as_text_view().set_ems(ems)
}

///|
/// Sets the width of the TextView to be exactly `pixels` wide.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setWidth(int)>
pub fn AutoCompleteTextView::set_width(
  self : AutoCompleteTextView,
  pixels : Int32,
) -> Unit {
  self.as_text_view().set_width(pixels)
}

///|
/// Sets line spacing for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineSpacing(float,%20float)>
pub fn AutoCompleteTextView::set_line_spacing(
  self : AutoCompleteTextView,
  add : Float,
  mult : Float,
) -> Unit {
  self.as_text_view().set_line_spacing(add, mult)
}

///|
/// Gets the line spacing multiplier
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingMultiplier()>
pub fn AutoCompleteTextView::line_spacing_multiplier(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().line_spacing_multiplier()
}

///|
/// Gets the line spacing extra space
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineSpacingExtra()>
pub fn AutoCompleteTextView::line_spacing_extra(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().line_spacing_extra()
}

///|
/// Sets an explicit line height for this TextView.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int)>
pub fn AutoCompleteTextView::set_line_height(
  self : AutoCompleteTextView,
  line_height : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height(line_height)
}

///|
/// Sets an explicit line height to a given unit and value for this TextView.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setLineHeight(int,%20float)>
pub fn AutoCompleteTextView::set_line_height_float(
  self : AutoCompleteTextView,
  unit : Int32,
  line_height : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_line_height_float(unit, line_height)
}

///|
/// Set Highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHighlights(android.text.Highlights)>
pub fn[T : @AndroidText.IsHighlights] AutoCompleteTextView::set_highlights(
  self : AutoCompleteTextView,
  highlights : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_highlights(highlights)
}

///|
/// Returns highlights
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHighlights()>
pub fn AutoCompleteTextView::highlights(
  self : AutoCompleteTextView,
) -> @AndroidText.Highlights? raise @JniRuntime.JniError {
  self.as_text_view().highlights()
}

///|
/// Sets the search result ranges with flatten range representation.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlights(int[])>
pub fn AutoCompleteTextView::set_search_result_highlights(
  self : AutoCompleteTextView,
  ranges : @JniRuntime.JIntArray?,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlights(ranges)
}

///|
/// Gets the current search result ranges.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlights()>
pub fn AutoCompleteTextView::search_result_highlights(
  self : AutoCompleteTextView,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlights()
}

///|
/// Sets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultIndex(int)>
pub fn AutoCompleteTextView::set_focused_search_result_index(
  self : AutoCompleteTextView,
  index : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_index(index)
}

///|
/// Gets the focused search result index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultIndex()>
pub fn AutoCompleteTextView::focused_search_result_index(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_index()
}

///|
/// Sets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSearchResultHighlightColor(int)>
pub fn AutoCompleteTextView::set_search_result_highlight_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_search_result_highlight_color(color)
}

///|
/// Gets the search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSearchResultHighlightColor()>
pub fn AutoCompleteTextView::search_result_highlight_color(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().search_result_highlight_color()
}

///|
/// Sets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFocusedSearchResultHighlightColor(int)>
pub fn AutoCompleteTextView::set_focused_search_result_highlight_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_focused_search_result_highlight_color(color)
}

///|
/// Gets focused search result highlight color.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedSearchResultHighlightColor()>
pub fn AutoCompleteTextView::focused_search_result_highlight_color(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_text_view().focused_search_result_highlight_color()
}

///|
/// Convenience method to append the specified text to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::append(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  self.as_text_view().append(text)
}

///|
/// Convenience method to append the specified text slice to the TextView's display buffer, upgrading it to `android.widget.TextView.BufferType#EDITABLE` if it was not already editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::append_int_int(
  self : AutoCompleteTextView,
  text : T,
  start : Int32,
  end : Int32,
) -> Unit {
  self.as_text_view().append_int_int(text, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#drawableStateChanged()>
pub fn AutoCompleteTextView::drawable_state_changed(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#drawableHotspotChanged(float,%20float)>
pub fn AutoCompleteTextView::drawable_hotspot_changed(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_text_view().drawable_hotspot_changed(x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onSaveInstanceState()>
pub fn AutoCompleteTextView::on_save_instance_state(
  self : AutoCompleteTextView,
) -> @AndroidOs.Parcelable? {
  self.as_text_view().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] AutoCompleteTextView::on_restore_instance_state(
  self : AutoCompleteTextView,
  state : T,
) -> Unit {
  self.as_text_view().on_restore_instance_state(state)
}

///|
/// Control whether this text view saves its entire text contents when freezing to an icicle, in addition to dynamic state such as cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFreezesText(boolean)>
pub fn AutoCompleteTextView::set_freezes_text(
  self : AutoCompleteTextView,
  freezes_text : Bool,
) -> Unit {
  self.as_text_view().set_freezes_text(freezes_text)
}

///|
/// Sets the Factory used to create new `Editable Editables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setEditableFactory(android.text.Editable.Factory)>
pub fn[T : @AndroidText.IsEditable_Factory] AutoCompleteTextView::set_editable_factory(
  self : AutoCompleteTextView,
  factory : T,
) -> Unit {
  self.as_text_view().set_editable_factory(factory)
}

///|
/// Sets the Factory used to create new `Spannable Spannables`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSpannableFactory(android.text.Spannable.Factory)>
pub fn[T : @AndroidText.IsSpannable_Factory] AutoCompleteTextView::set_spannable_factory(
  self : AutoCompleteTextView,
  factory : T,
) -> Unit {
  self.as_text_view().set_spannable_factory(factory)
}

///|
/// Sets the text to be displayed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_text(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  self.as_text_view().set_text(text)
}

///|
/// Sets the text to be displayed but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_text_keep_state(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  self.as_text_view().set_text_keep_state(text)
}

///|
/// Sets the TextView to display the specified slice of the specified char array.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(char[],%20int,%20int)>
pub fn AutoCompleteTextView::set_text_array_char_int_int(
  self : AutoCompleteTextView,
  text : @JniRuntime.JCharArray,
  start : Int32,
  len : Int32,
) -> Unit {
  self.as_text_view().set_text_array_char_int_int(text, start, len)
}

///|
/// Sets the text to be displayed and the `android.widget.TextView.BufferType` but retains the cursor position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextKeepState(java.lang.CharSequence,%20android.widget.TextView.BufferType)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextView_BufferType] AutoCompleteTextView::set_text_keep_state_buffer_type(
  self : AutoCompleteTextView,
  text : T0,
  type_ : T1,
) -> Unit {
  self.as_text_view().set_text_keep_state_buffer_type(text, type_)
}

///|
/// Sets the text to be displayed using a string resource identifier.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int)>
pub fn AutoCompleteTextView::set_text_int(
  self : AutoCompleteTextView,
  resid : Int32,
) -> Unit {
  self.as_text_view().set_text_int(resid)
}

///|
/// Sets the text to be displayed using a string resource identifier and the `android.widget.TextView.BufferType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setText(int,%20android.widget.TextView.BufferType)>
pub fn[T : IsTextView_BufferType] AutoCompleteTextView::set_text_int_buffer_type(
  self : AutoCompleteTextView,
  resid : Int32,
  type_ : T,
) -> Unit {
  self.as_text_view().set_text_int_buffer_type(resid, type_)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_hint(
  self : AutoCompleteTextView,
  hint : T,
) -> Unit {
  self.as_text_view().set_hint(hint)
}

///|
/// Sets the text to be displayed when the text of the TextView is empty, from a resource.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setHint(int)>
pub fn AutoCompleteTextView::set_hint_int(
  self : AutoCompleteTextView,
  resid : Int32,
) -> Unit {
  self.as_text_view().set_hint_int(resid)
}

///|
/// Returns the hint that is displayed when the text of the TextView is empty.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getHint()>
pub fn AutoCompleteTextView::hint(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  self.as_text_view().hint()
}

///|
/// Returns if the text is constrained to a single horizontally scrolling line ignoring new line characters instead of letting it wrap onto multiple lines.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isSingleLine()>
pub fn AutoCompleteTextView::is_single_line(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_single_line()
}

///|
/// Set the type of the content with a constant as defined for `EditorInfo#inputType`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputType(int)>
pub fn AutoCompleteTextView::set_input_type(
  self : AutoCompleteTextView,
  type_ : Int32,
) -> Unit {
  self.as_text_view().set_input_type(type_)
}

///|
/// Directly change the content type integer of the text view, without modifying any other state.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setRawInputType(int)>
pub fn AutoCompleteTextView::set_raw_input_type(
  self : AutoCompleteTextView,
  type_ : Int32,
) -> Unit {
  self.as_text_view().set_raw_input_type(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillHints()>
pub fn AutoCompleteTextView::autofill_hints(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_text_view().autofill_hints()
}

///|
/// Get the type of the editable content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputType()>
pub fn AutoCompleteTextView::input_type(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().input_type()
}

///|
/// Change the editor type integer associated with the text view, which is reported to an Input Method Editor (IME) with `EditorInfo#imeOptions` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeOptions(int)>
pub fn AutoCompleteTextView::set_ime_options(
  self : AutoCompleteTextView,
  ime_options : Int32,
) -> Unit {
  self.as_text_view().set_ime_options(ime_options)
}

///|
/// Get the type of the Input Method Editor (IME).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeOptions()>
pub fn AutoCompleteTextView::ime_options(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().ime_options()
}

///|
/// Change the custom IME action associated with the text view, which will be reported to an IME with `EditorInfo#actionLabel` and `EditorInfo#actionId` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeActionLabel(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_ime_action_label(
  self : AutoCompleteTextView,
  label : T,
  action_id : Int32,
) -> Unit {
  self.as_text_view().set_ime_action_label(label, action_id)
}

///|
/// Get the IME action label previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionLabel()>
pub fn AutoCompleteTextView::ime_action_label(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  self.as_text_view().ime_action_label()
}

///|
/// Get the IME action ID previous set with `#setImeActionLabel`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeActionId()>
pub fn AutoCompleteTextView::ime_action_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().ime_action_id()
}

///|
/// Set a special listener to be called when an action is performed on the text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setOnEditorActionListener(android.widget.TextView.OnEditorActionListener)>
pub fn[T : IsTextView_OnEditorActionListener] AutoCompleteTextView::set_on_editor_action_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_text_view().set_on_editor_action_listener(l)
}

///|
/// Called when an attached input method calls `InputConnection#performEditorAction(int)` InputConnection.performEditorAction()} for this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEditorAction(int)>
pub fn AutoCompleteTextView::on_editor_action(
  self : AutoCompleteTextView,
  action_code : Int32,
) -> Unit {
  self.as_text_view().on_editor_action(action_code)
}

///|
/// Set the private content type of the text, which is the `EditorInfo#privateImeOptions EditorInfo.privateImeOptions` field that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setPrivateImeOptions(java.lang.String)>
pub fn AutoCompleteTextView::set_private_ime_options(
  self : AutoCompleteTextView,
  type_ : String,
) -> Unit {
  self.as_text_view().set_private_ime_options(type_)
}

///|
/// Get the private type of the content.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getPrivateImeOptions()>
pub fn AutoCompleteTextView::private_ime_options(
  self : AutoCompleteTextView,
) -> String? {
  self.as_text_view().private_ime_options()
}

///|
/// Set the extra input data of the text, which is the `EditorInfo#extras TextBoxAttribute.extras` Bundle that will be filled in when creating an input connection.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setInputExtras(int)>
pub fn AutoCompleteTextView::set_input_extras(
  self : AutoCompleteTextView,
  xml_res_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_text_view().set_input_extras(xml_res_id)
}

///|
/// Retrieve the input extras currently associated with the text view, which can be viewed as well as modified.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getInputExtras(boolean)>
pub fn AutoCompleteTextView::get_input_extras(
  self : AutoCompleteTextView,
  create : Bool,
) -> @AndroidOs.Bundle? {
  self.as_text_view().get_input_extras(create)
}

///|
/// Change "hint" locales associated with the text view, which will be reported to an IME with `EditorInfo#hintLocales` when it has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setImeHintLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] AutoCompleteTextView::set_ime_hint_locales(
  self : AutoCompleteTextView,
  hint_locales : T?,
) -> Unit {
  self.as_text_view().set_ime_hint_locales(hint_locales)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getImeHintLocales()>
pub fn AutoCompleteTextView::ime_hint_locales(
  self : AutoCompleteTextView,
) -> @AndroidOs.LocaleList? {
  self.as_text_view().ime_hint_locales()
}

///|
/// Returns the error message that was set to be displayed with `#setError`, or null if no error was set or if it the error was cleared by the widget after user input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getError()>
pub fn AutoCompleteTextView::error(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  self.as_text_view().error()
}

///|
/// Sets the right-hand compound drawable of the TextView to the "error" icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_error(
  self : AutoCompleteTextView,
  error : T,
) -> Unit {
  self.as_text_view().set_error(error)
}

///|
/// Sets the right-hand compound drawable of the TextView to the specified icon and sets an error message that will be displayed in a popup when the TextView has focus.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setError(java.lang.CharSequence,%20android.graphics.drawable.Drawable)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_error_drawable(
  self : AutoCompleteTextView,
  error : T0,
  icon : T1,
) -> Unit {
  self.as_text_view().set_error_drawable(error, icon)
}

///|
/// Sets the list of input filters that will be used if the buffer is Editable.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setFilters(android.text.InputFilter[])>
pub fn AutoCompleteTextView::set_filters(
  self : AutoCompleteTextView,
  filters : @JniRuntime.JObjectArray[@AndroidText.InputFilter],
) -> Unit {
  self.as_text_view().set_filters(filters)
}

///|
/// Returns the current list of input filters.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFilters()>
pub fn AutoCompleteTextView::filters(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@AndroidText.InputFilter]? {
  self.as_text_view().filters()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPreDraw()>
pub fn AutoCompleteTextView::on_pre_draw(self : AutoCompleteTextView) -> Bool {
  self.as_text_view().on_pre_draw()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScreenStateChanged(int)>
pub fn AutoCompleteTextView::on_screen_state_changed(
  self : AutoCompleteTextView,
  screen_state : Int32,
) -> Unit {
  self.as_text_view().on_screen_state_changed(screen_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isPaddingOffsetRequired()>
pub fn AutoCompleteTextView::is_padding_offset_required(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().is_padding_offset_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftPaddingOffset()>
pub fn AutoCompleteTextView::left_padding_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().left_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTopPaddingOffset()>
pub fn AutoCompleteTextView::top_padding_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().top_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBottomPaddingOffset()>
pub fn AutoCompleteTextView::bottom_padding_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().bottom_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightPaddingOffset()>
pub fn AutoCompleteTextView::right_padding_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().right_padding_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::verify_drawable(
  self : AutoCompleteTextView,
  who : T,
) -> Bool {
  self.as_text_view().verify_drawable(who)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#jumpDrawablesToCurrentState()>
pub fn AutoCompleteTextView::jump_drawables_to_current_state(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::invalidate_drawable(
  self : AutoCompleteTextView,
  drawable : T,
) -> Unit {
  self.as_text_view().invalidate_drawable(drawable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasOverlappingRendering()>
pub fn AutoCompleteTextView::has_overlapping_rendering(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().has_overlapping_rendering()
}

///|
/// Returns the state of the `textIsSelectable` flag (See `#setTextIsSelectable setTextIsSelectable()`).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isTextSelectable()>
pub fn AutoCompleteTextView::is_text_selectable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().is_text_selectable()
}

///|
/// Sets whether the content of this view is selectable by the user.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextIsSelectable(boolean)>
pub fn AutoCompleteTextView::set_text_is_selectable(
  self : AutoCompleteTextView,
  selectable : Bool,
) -> Unit {
  self.as_text_view().set_text_is_selectable(selectable)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateDrawableState(int)>
pub fn AutoCompleteTextView::on_create_drawable_state(
  self : AutoCompleteTextView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_text_view().on_create_drawable_state(extra_space)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AutoCompleteTextView::on_draw(
  self : AutoCompleteTextView,
  canvas : T,
) -> Unit {
  self.as_text_view().on_draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_focused_rect(
  self : AutoCompleteTextView,
  r : T,
) -> Unit {
  self.as_text_view().get_focused_rect(r)
}

///|
/// Return the number of lines of text, or 0 if the internal Layout has not been built.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineCount()>
pub fn AutoCompleteTextView::line_count(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().line_count()
}

///|
/// Return the baseline for the specified line (0...getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_line_bounds(
  self : AutoCompleteTextView,
  line : Int32,
  bounds : T,
) -> Int32 {
  self.as_text_view().get_line_bounds(line, bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getBaseline()>
pub fn AutoCompleteTextView::baseline(self : AutoCompleteTextView) -> Int32 {
  self.as_text_view().baseline()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_resolve_pointer_icon(
  self : AutoCompleteTextView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_text_view().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_multiple(
  self : AutoCompleteTextView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_text_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCheckIsTextEditor()>
pub fn AutoCompleteTextView::on_check_is_text_editor(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().on_check_is_text_editor()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateInputConnection(android.view.inputmethod.EditorInfo)>
pub fn[T : @AndroidViewInputmethod.IsEditorInfo] AutoCompleteTextView::on_create_input_connection(
  self : AutoCompleteTextView,
  out_attrs : T,
) -> @AndroidViewInputmethod.InputConnection? {
  self.as_text_view().on_create_input_connection(out_attrs)
}

///|
/// If this TextView contains editable content, extract a portion of it based on the information in request in to outText.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#extractText(android.view.inputmethod.ExtractedTextRequest,%20android.view.inputmethod.ExtractedText)>
pub fn[
  T0 : @AndroidViewInputmethod.IsExtractedTextRequest,
  T1 : @AndroidViewInputmethod.IsExtractedText,
] AutoCompleteTextView::extract_text(
  self : AutoCompleteTextView,
  request : T0,
  out_text : T1,
) -> Bool {
  self.as_text_view().extract_text(request, out_text)
}

///|
/// Apply to this text view the given extracted text, as previously returned by `#extractText(ExtractedTextRequest, ExtractedText)`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setExtractedText(android.view.inputmethod.ExtractedText)>
pub fn[T : @AndroidViewInputmethod.IsExtractedText] AutoCompleteTextView::set_extracted_text(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  self.as_text_view().set_extracted_text(text)
}

///|
/// Called by the framework in response to a text auto-correction (such as fixing a typo using a dictionary) from the current input method, provided by it calling `InputConnection#commitCorrection(CorrectionInfo) InputConnec`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCommitCorrection(android.view.inputmethod.CorrectionInfo)>
pub fn[T : @AndroidViewInputmethod.IsCorrectionInfo] AutoCompleteTextView::on_commit_correction(
  self : AutoCompleteTextView,
  info : T,
) -> Unit {
  self.as_text_view().on_commit_correction(info)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#beginBatchEdit()>
pub fn AutoCompleteTextView::begin_batch_edit(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().begin_batch_edit()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#endBatchEdit()>
pub fn AutoCompleteTextView::end_batch_edit(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().end_batch_edit()
}

///|
/// Called by the framework in response to a request to begin a batch of edit operations through a call to link `#beginBatchEdit()`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onBeginBatchEdit()>
pub fn AutoCompleteTextView::on_begin_batch_edit(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().on_begin_batch_edit()
}

///|
/// Called by the framework in response to a request to end a batch of edit operations through a call to link `#endBatchEdit`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onEndBatchEdit()>
pub fn AutoCompleteTextView::on_end_batch_edit(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().on_end_batch_edit()
}

///|
/// Called by the framework in response to a private command from the current method, provided by it calling `InputConnection#performPrivateCommand` InputConnection.performPrivateCommand()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onPrivateIMECommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AutoCompleteTextView::on_private_ime_command(
  self : AutoCompleteTextView,
  action : String,
  data : T,
) -> Bool {
  self.as_text_view().on_private_ime_command(action, data)
}

///|
/// Set whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setIncludeFontPadding(boolean)>
pub fn AutoCompleteTextView::set_include_font_padding(
  self : AutoCompleteTextView,
  includepad : Bool,
) -> Unit {
  self.as_text_view().set_include_font_padding(includepad)
}

///|
/// Gets whether the TextView includes extra top and bottom padding to make room for accents that go above the normal ascent and descent.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getIncludeFontPadding()>
pub fn AutoCompleteTextView::include_font_padding(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().include_font_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onMeasure(int,%20int)>
pub fn AutoCompleteTextView::on_measure(
  self : AutoCompleteTextView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_text_view().on_measure(width_measure_spec, height_measure_spec)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::on_layout(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::bring_point_into_view(
  self : AutoCompleteTextView,
  offset : Int32,
) -> Bool {
  self.as_text_view().bring_point_into_view(offset)
}

///|
/// Move the insertion position of the given offset into visible area of the View.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#bringPointIntoView(int,%20boolean)>
pub fn AutoCompleteTextView::bring_point_into_view_bool(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::move_cursor_to_visible_offset(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().move_cursor_to_visible_offset()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeScroll()>
pub fn AutoCompleteTextView::compute_scroll(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().compute_scroll()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#debug(int)>
pub fn AutoCompleteTextView::debug(
  self : AutoCompleteTextView,
  depth : Int32,
) -> Unit {
  self.as_text_view().debug(depth)
}

///|
/// Convenience for `Selection#getSelectionStart`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionStart()>
pub fn AutoCompleteTextView::selection_start(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().selection_start()
}

///|
/// Convenience for `Selection#getSelectionEnd`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getSelectionEnd()>
pub fn AutoCompleteTextView::selection_end(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().selection_end()
}

///|
/// Return true iff there is a selection of nonzero length inside this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#hasSelection()>
pub fn AutoCompleteTextView::has_selection(self : AutoCompleteTextView) -> Bool {
  self.as_text_view().has_selection()
}

///|
/// Sets the properties of this field (lines, horizontally scrolling, transformation method) to be for a single-line input.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine()>
pub fn AutoCompleteTextView::set_single_line(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().set_single_line()
}

///|
/// Sets the properties of this field to transform input to ALL CAPS display.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setAllCaps(boolean)>
pub fn AutoCompleteTextView::set_all_caps(
  self : AutoCompleteTextView,
  all_caps : Bool,
) -> Unit {
  self.as_text_view().set_all_caps(all_caps)
}

///|
/// Checks whether the transformation method applied to this TextView is set to ALL CAPS.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAllCaps()>
pub fn AutoCompleteTextView::is_all_caps(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_all_caps()
}

///|
/// If true, sets the properties of this field (number of lines, horizontally scrolling, transformation method) to be for a single-line input; if false, restores these to the default conditions.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSingleLine(boolean)>
pub fn AutoCompleteTextView::set_single_line_bool(
  self : AutoCompleteTextView,
  single_line : Bool,
) -> Unit {
  self.as_text_view().set_single_line_bool(single_line)
}

///|
/// Sets how many times to repeat the marquee animation.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setMarqueeRepeatLimit(int)>
pub fn AutoCompleteTextView::set_marquee_repeat_limit(
  self : AutoCompleteTextView,
  marquee_limit : Int32,
) -> Unit {
  self.as_text_view().set_marquee_repeat_limit(marquee_limit)
}

///|
/// Gets the number of times the marquee animation is repeated.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getMarqueeRepeatLimit()>
pub fn AutoCompleteTextView::marquee_repeat_limit(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().marquee_repeat_limit()
}

///|
/// Returns where, if anywhere, words that are longer than the view is wide should be ellipsized.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getEllipsize()>
pub fn AutoCompleteTextView::ellipsize(
  self : AutoCompleteTextView,
) -> @AndroidText.TextUtils_TruncateAt? {
  self.as_text_view().ellipsize()
}

///|
/// Set the TextView so that when it takes focus, all the text is selected.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelectAllOnFocus(boolean)>
pub fn AutoCompleteTextView::set_select_all_on_focus(
  self : AutoCompleteTextView,
  select_all_on_focus : Bool,
) -> Unit {
  self.as_text_view().set_select_all_on_focus(select_all_on_focus)
}

///|
/// Set whether the cursor is visible.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCursorVisible(boolean)>
pub fn AutoCompleteTextView::set_cursor_visible(
  self : AutoCompleteTextView,
  visible : Bool,
) -> Unit {
  self.as_text_view().set_cursor_visible(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isCursorVisible()>
pub fn AutoCompleteTextView::is_cursor_visible(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().is_cursor_visible()
}

///|
/// This method is called when the text is changed, in case any subclasses would like to know.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::on_text_changed_hook(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::on_selection_changed(
  self : AutoCompleteTextView,
  sel_start : Int32,
  sel_end : Int32,
) -> Unit {
  self.as_text_view().on_selection_changed(sel_start, sel_end)
}

///|
/// Adds a TextWatcher to the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] AutoCompleteTextView::add_text_changed_listener(
  self : AutoCompleteTextView,
  watcher : T,
) -> Unit {
  self.as_text_view().add_text_changed_listener(watcher)
}

///|
/// Removes the specified TextWatcher from the list of those whose methods are called whenever this TextView's text changes.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#removeTextChangedListener(android.text.TextWatcher)>
pub fn[T : @AndroidText.IsTextWatcher] AutoCompleteTextView::remove_text_changed_listener(
  self : AutoCompleteTextView,
  watcher : T,
) -> Unit {
  self.as_text_view().remove_text_changed_listener(watcher)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AutoCompleteTextView::on_visibility_changed(
  self : AutoCompleteTextView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_text_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onVisibilityAggregated(boolean)>
pub fn AutoCompleteTextView::on_visibility_aggregated(
  self : AutoCompleteTextView,
  is_visible : Bool,
) -> Unit {
  self.as_text_view().on_visibility_aggregated(is_visible)
}

///|
/// Use `BaseInputConnection#removeComposingSpans` BaseInputConnection.removeComposingSpans()} to remove any IME composing state from this text view.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#clearComposingText()>
pub fn AutoCompleteTextView::clear_composing_text(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().clear_composing_text()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setSelected(boolean)>
pub fn AutoCompleteTextView::set_selected(
  self : AutoCompleteTextView,
  selected : Bool,
) -> Unit {
  self.as_text_view().set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_touch_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_text_view().on_touch_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_generic_motion_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_text_view().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] AutoCompleteTextView::on_create_context_menu(
  self : AutoCompleteTextView,
  menu : T,
) -> Unit {
  self.as_text_view().on_create_context_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu()>
pub fn AutoCompleteTextView::show_context_menu(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().show_context_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#showContextMenu(float,%20float)>
pub fn AutoCompleteTextView::show_context_menu_float_float(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_text_view().show_context_menu_float_float(x, y)
}

///|
/// Returns true, only while processing a touch gesture, if the initial touch down event caused focus to move to the text view and as a result its selection changed.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#didTouchFocusSelect()>
pub fn AutoCompleteTextView::did_touch_focus_select(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().did_touch_focus_select()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#cancelLongPress()>
pub fn AutoCompleteTextView::cancel_long_press(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_text_view().cancel_long_press()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_trackball_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_text_view().on_trackball_event(event)
}

///|
/// Sets the Scroller used for producing a scrolling animation
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setScroller(android.widget.Scroller)>
pub fn[T : IsScroller] AutoCompleteTextView::set_scroller(
  self : AutoCompleteTextView,
  s : T,
) -> Unit {
  self.as_text_view().set_scroller(s)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getLeftFadingEdgeStrength()>
pub fn AutoCompleteTextView::left_fading_edge_strength(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().left_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getRightFadingEdgeStrength()>
pub fn AutoCompleteTextView::right_fading_edge_strength(
  self : AutoCompleteTextView,
) -> Float {
  self.as_text_view().right_fading_edge_strength()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeHorizontalScrollRange()>
pub fn AutoCompleteTextView::compute_horizontal_scroll_range(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compute_horizontal_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollRange()>
pub fn AutoCompleteTextView::compute_vertical_scroll_range(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_range()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#computeVerticalScrollExtent()>
pub fn AutoCompleteTextView::compute_vertical_scroll_extent(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().compute_vertical_scroll_extent()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/widget/TextView#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] AutoCompleteTextView::find_views_with_text(
  self : AutoCompleteTextView,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  self.as_text_view().find_views_with_text(out_views, searched, flags)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isAutoHandwritingEnabled()>
pub fn AutoCompleteTextView::is_auto_handwriting_enabled(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_text_view().is_auto_handwriting_enabled()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] AutoCompleteTextView::autofill_autofill_value(
  self : AutoCompleteTextView,
  value : T,
) -> Unit {
  self.as_text_view().autofill_autofill_value(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillType()>
pub fn AutoCompleteTextView::autofill_type(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_text_view().autofill_type()
}

///|
/// Gets the `TextView`'s current text for AutoFill.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getAutofillValue()>
pub fn AutoCompleteTextView::autofill_value(
  self : AutoCompleteTextView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_text_view().autofill_value()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#addExtraDataToAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidViewAccessibility.IsAccessibilityNodeInfo,
  T2 : @AndroidOs.IsBundle,
] AutoCompleteTextView::add_extra_data_to_accessibility_node_info(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] AutoCompleteTextView::send_accessibility_event_unchecked(
  self : AutoCompleteTextView,
  event : T,
) -> Unit {
  self.as_text_view().send_accessibility_event_unchecked(event)
}

///|
/// Returns whether this text view is a current input method target.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#isInputMethodTarget()>
pub fn AutoCompleteTextView::is_input_method_target(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().is_input_method_target()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#performLongClick()>
pub fn AutoCompleteTextView::perform_long_click(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().perform_long_click()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onScrollChanged(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::on_scroll_changed(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::is_suggestions_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_text_view().is_suggestions_enabled()
}

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text selection is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomSelectionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AutoCompleteTextView::set_custom_selection_action_mode_callback(
  self : AutoCompleteTextView,
  action_mode_callback : T,
) -> Unit {
  self
  .as_text_view()
  .set_custom_selection_action_mode_callback(action_mode_callback)
}

///|
/// Retrieves the value set in `#setCustomSelectionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomSelectionActionModeCallback()>
pub fn AutoCompleteTextView::custom_selection_action_mode_callback(
  self : AutoCompleteTextView,
) -> @AndroidView.ActionMode_Callback? {
  self.as_text_view().custom_selection_action_mode_callback()
}

///|
/// If provided, this ActionMode.Callback will be used to create the ActionMode when text insertion is initiated in this View.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setCustomInsertionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AutoCompleteTextView::set_custom_insertion_action_mode_callback(
  self : AutoCompleteTextView,
  action_mode_callback : T,
) -> Unit {
  self
  .as_text_view()
  .set_custom_insertion_action_mode_callback(action_mode_callback)
}

///|
/// Retrieves the value set in `#setCustomInsertionActionModeCallback`.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getCustomInsertionActionModeCallback()>
pub fn AutoCompleteTextView::custom_insertion_action_mode_callback(
  self : AutoCompleteTextView,
) -> @AndroidView.ActionMode_Callback? {
  self.as_text_view().custom_insertion_action_mode_callback()
}

///|
/// Sets the `TextClassifier` for this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#setTextClassifier(android.view.textclassifier.TextClassifier)>
pub fn[T : @AndroidViewTextclassifier.IsTextClassifier] AutoCompleteTextView::set_text_classifier(
  self : AutoCompleteTextView,
  text_classifier : T?,
) -> Unit {
  self.as_text_view().set_text_classifier(text_classifier)
}

///|
/// Returns the `TextClassifier` used by this TextView.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextClassifier()>
pub fn AutoCompleteTextView::text_classifier(
  self : AutoCompleteTextView,
) -> @AndroidViewTextclassifier.TextClassifier {
  self.as_text_view().text_classifier()
}

///|
/// Get the character offset closest to the specified absolute position.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getOffsetForPosition(float,%20float)>
pub fn AutoCompleteTextView::get_offset_for_position(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Int32 {
  self.as_text_view().get_offset_for_position(x, y)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] AutoCompleteTextView::on_drag_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_text_view().on_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onRtlPropertiesChanged(int)>
pub fn AutoCompleteTextView::on_rtl_properties_changed(
  self : AutoCompleteTextView,
  layout_direction : Int32,
) -> Unit {
  self.as_text_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Returns resolved `TextDirectionHeuristic` that will be used for text layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#getTextDirectionHeuristic()>
pub fn AutoCompleteTextView::text_direction_heuristic(
  self : AutoCompleteTextView,
) -> @AndroidText.TextDirectionHeuristic raise @JniRuntime.JniError {
  self.as_text_view().text_direction_heuristic()
}

///|
/// Default `TextView` implementation for receiving content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] AutoCompleteTextView::on_receive_content(
  self : AutoCompleteTextView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_text_view().on_receive_content(payload)
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/TextView#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] AutoCompleteTextView::on_create_view_translation_request(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::get_attribute_resolution_stack(
  self : AutoCompleteTextView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn AutoCompleteTextView::attribute_source_resource_map(
  self : AutoCompleteTextView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn AutoCompleteTextView::explicit_style(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn AutoCompleteTextView::is_showing_layout_bounds(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::save_attribute_data_for_styleable(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::to_string_(self : AutoCompleteTextView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn AutoCompleteTextView::vertical_fading_edge_length(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn AutoCompleteTextView::set_fading_edge_length(
  self : AutoCompleteTextView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn AutoCompleteTextView::clear_pending_credential_request(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::set_pending_credential_request(
  self : AutoCompleteTextView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn AutoCompleteTextView::horizontal_fading_edge_length(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn AutoCompleteTextView::vertical_scrollbar_width(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn AutoCompleteTextView::horizontal_scrollbar_height(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_vertical_scrollbar_thumb_drawable(
  self : AutoCompleteTextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_vertical_scrollbar_track_drawable(
  self : AutoCompleteTextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_horizontal_scrollbar_thumb_drawable(
  self : AutoCompleteTextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_horizontal_scrollbar_track_drawable(
  self : AutoCompleteTextView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn AutoCompleteTextView::vertical_scrollbar_thumb_drawable(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn AutoCompleteTextView::vertical_scrollbar_track_drawable(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn AutoCompleteTextView::horizontal_scrollbar_thumb_drawable(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn AutoCompleteTextView::horizontal_scrollbar_track_drawable(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn AutoCompleteTextView::set_vertical_scrollbar_position(
  self : AutoCompleteTextView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn AutoCompleteTextView::vertical_scrollbar_position(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn AutoCompleteTextView::set_scroll_indicators(
  self : AutoCompleteTextView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn AutoCompleteTextView::set_scroll_indicators_int(
  self : AutoCompleteTextView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn AutoCompleteTextView::scroll_indicators(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] AutoCompleteTextView::set_on_scroll_change_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] AutoCompleteTextView::set_on_focus_change_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] AutoCompleteTextView::add_on_layout_change_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] AutoCompleteTextView::remove_on_layout_change_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] AutoCompleteTextView::add_on_attach_state_change_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] AutoCompleteTextView::remove_on_attach_state_change_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn AutoCompleteTextView::on_focus_change_listener(
  self : AutoCompleteTextView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn AutoCompleteTextView::has_on_click_listeners(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] AutoCompleteTextView::set_on_long_click_listener(
  self : AutoCompleteTextView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn AutoCompleteTextView::has_on_long_click_listeners(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] AutoCompleteTextView::set_on_context_click_listener(
  self : AutoCompleteTextView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] AutoCompleteTextView::set_on_create_context_menu_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn AutoCompleteTextView::perform_click(self : AutoCompleteTextView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn AutoCompleteTextView::call_on_click(self : AutoCompleteTextView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn AutoCompleteTextView::perform_long_click_float_float(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn AutoCompleteTextView::perform_context_click_float_float(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn AutoCompleteTextView::perform_context_click(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AutoCompleteTextView::start_action_mode(
  self : AutoCompleteTextView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AutoCompleteTextView::start_action_mode_int(
  self : AutoCompleteTextView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] AutoCompleteTextView::set_on_key_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] AutoCompleteTextView::set_on_touch_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] AutoCompleteTextView::set_on_generic_motion_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] AutoCompleteTextView::set_on_hover_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] AutoCompleteTextView::set_on_drag_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn AutoCompleteTextView::set_reveal_on_focus_hint(
  self : AutoCompleteTextView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn AutoCompleteTextView::reveal_on_focus_hint(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::request_rectangle_on_screen(
  self : AutoCompleteTextView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::request_rectangle_on_screen_bool(
  self : AutoCompleteTextView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn AutoCompleteTextView::clear_focus(self : AutoCompleteTextView) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn AutoCompleteTextView::has_focus(self : AutoCompleteTextView) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn AutoCompleteTextView::has_focusable(self : AutoCompleteTextView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn AutoCompleteTextView::has_explicit_focusable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_accessibility_pane_title(
  self : AutoCompleteTextView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn AutoCompleteTextView::accessibility_pane_title(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn AutoCompleteTextView::send_accessibility_event(
  self : AutoCompleteTextView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::announce_for_accessibility(
  self : AutoCompleteTextView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::on_provide_structure(
  self : AutoCompleteTextView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::on_provide_autofill_structure(
  self : AutoCompleteTextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::on_provide_content_capture_structure(
  self : AutoCompleteTextView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::on_provide_virtual_structure(
  self : AutoCompleteTextView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::on_provide_autofill_virtual_structure(
  self : AutoCompleteTextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] AutoCompleteTextView::set_on_receive_content_listener(
  self : AutoCompleteTextView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] AutoCompleteTextView::perform_receive_content(
  self : AutoCompleteTextView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn AutoCompleteTextView::receive_content_mime_types(
  self : AutoCompleteTextView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AutoCompleteTextView::autofill(
  self : AutoCompleteTextView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn AutoCompleteTextView::autofill_id(
  self : AutoCompleteTextView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn AutoCompleteTextView::pending_credential_request(
  self : AutoCompleteTextView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn AutoCompleteTextView::pending_credential_callback(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] AutoCompleteTextView::set_autofill_id(
  self : AutoCompleteTextView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn AutoCompleteTextView::important_for_autofill(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn AutoCompleteTextView::set_important_for_autofill(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn AutoCompleteTextView::is_important_for_autofill(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn AutoCompleteTextView::set_content_sensitivity(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn AutoCompleteTextView::content_sensitivity(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn AutoCompleteTextView::is_content_sensitive(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn AutoCompleteTextView::important_for_content_capture(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn AutoCompleteTextView::set_important_for_content_capture(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn AutoCompleteTextView::is_important_for_content_capture(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] AutoCompleteTextView::set_content_capture_session(
  self : AutoCompleteTextView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn AutoCompleteTextView::content_capture_session(
  self : AutoCompleteTextView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::dispatch_provide_structure(
  self : AutoCompleteTextView,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] AutoCompleteTextView::dispatch_provide_autofill_structure(
  self : AutoCompleteTextView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn AutoCompleteTextView::is_visible_to_user_for_autofill(
  self : AutoCompleteTextView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn AutoCompleteTextView::accessibility_delegate(
  self : AutoCompleteTextView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] AutoCompleteTextView::set_accessibility_delegate(
  self : AutoCompleteTextView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn AutoCompleteTextView::state_description(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn AutoCompleteTextView::content_description(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_state_description(
  self : AutoCompleteTextView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_content_description(
  self : AutoCompleteTextView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn AutoCompleteTextView::set_accessibility_traversal_before(
  self : AutoCompleteTextView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn AutoCompleteTextView::accessibility_traversal_before(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn AutoCompleteTextView::set_accessibility_traversal_after(
  self : AutoCompleteTextView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn AutoCompleteTextView::accessibility_traversal_after(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn AutoCompleteTextView::label_for(self : AutoCompleteTextView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn AutoCompleteTextView::set_label_for(
  self : AutoCompleteTextView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn AutoCompleteTextView::is_focused(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn AutoCompleteTextView::find_focus(
  self : AutoCompleteTextView,
) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn AutoCompleteTextView::is_scroll_container(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn AutoCompleteTextView::set_scroll_container(
  self : AutoCompleteTextView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn AutoCompleteTextView::drawing_cache_quality(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn AutoCompleteTextView::set_drawing_cache_quality(
  self : AutoCompleteTextView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn AutoCompleteTextView::keep_screen_on(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn AutoCompleteTextView::set_keep_screen_on(
  self : AutoCompleteTextView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn AutoCompleteTextView::next_focus_left_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn AutoCompleteTextView::set_next_focus_left_id(
  self : AutoCompleteTextView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn AutoCompleteTextView::next_focus_right_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn AutoCompleteTextView::set_next_focus_right_id(
  self : AutoCompleteTextView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn AutoCompleteTextView::next_focus_up_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn AutoCompleteTextView::set_next_focus_up_id(
  self : AutoCompleteTextView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn AutoCompleteTextView::next_focus_down_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn AutoCompleteTextView::set_next_focus_down_id(
  self : AutoCompleteTextView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn AutoCompleteTextView::next_focus_forward_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn AutoCompleteTextView::set_next_focus_forward_id(
  self : AutoCompleteTextView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn AutoCompleteTextView::next_cluster_forward_id(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn AutoCompleteTextView::set_next_cluster_forward_id(
  self : AutoCompleteTextView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn AutoCompleteTextView::is_shown(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::fit_system_windows(
  self : AutoCompleteTextView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] AutoCompleteTextView::on_apply_window_insets(
  self : AutoCompleteTextView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] AutoCompleteTextView::set_on_apply_window_insets_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] AutoCompleteTextView::dispatch_apply_window_insets(
  self : AutoCompleteTextView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] AutoCompleteTextView::set_window_insets_animation_callback(
  self : AutoCompleteTextView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] AutoCompleteTextView::dispatch_window_insets_animation_prepare(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::dispatch_window_insets_animation_start(
  self : AutoCompleteTextView,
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
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] AutoCompleteTextView::dispatch_window_insets_animation_progress(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] AutoCompleteTextView::dispatch_window_insets_animation_end(
  self : AutoCompleteTextView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] AutoCompleteTextView::set_system_gesture_exclusion_rects(
  self : AutoCompleteTextView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn AutoCompleteTextView::system_gesture_exclusion_rects(
  self : AutoCompleteTextView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn AutoCompleteTextView::set_prefer_keep_clear(
  self : AutoCompleteTextView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn AutoCompleteTextView::is_prefer_keep_clear(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] AutoCompleteTextView::set_prefer_keep_clear_rects(
  self : AutoCompleteTextView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn AutoCompleteTextView::prefer_keep_clear_rects(
  self : AutoCompleteTextView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn AutoCompleteTextView::set_handwriting_bounds_offsets(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::handwriting_bounds_offset_left(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn AutoCompleteTextView::handwriting_bounds_offset_top(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn AutoCompleteTextView::handwriting_bounds_offset_right(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn AutoCompleteTextView::handwriting_bounds_offset_bottom(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::set_handwriting_delegator_callback(
  self : AutoCompleteTextView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn AutoCompleteTextView::handwriting_delegator_callback(
  self : AutoCompleteTextView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn AutoCompleteTextView::set_allowed_handwriting_delegate_package(
  self : AutoCompleteTextView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn AutoCompleteTextView::allowed_handwriting_delegate_package_name(
  self : AutoCompleteTextView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn AutoCompleteTextView::set_is_handwriting_delegate(
  self : AutoCompleteTextView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn AutoCompleteTextView::is_handwriting_delegate(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn AutoCompleteTextView::set_allowed_handwriting_delegator_package(
  self : AutoCompleteTextView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn AutoCompleteTextView::allowed_handwriting_delegator_package_name(
  self : AutoCompleteTextView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn AutoCompleteTextView::set_handwriting_delegate_flags(
  self : AutoCompleteTextView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn AutoCompleteTextView::handwriting_delegate_flags(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn AutoCompleteTextView::get_location_in_surface(
  self : AutoCompleteTextView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn AutoCompleteTextView::root_window_insets(
  self : AutoCompleteTextView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn AutoCompleteTextView::window_insets_controller(
  self : AutoCompleteTextView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn AutoCompleteTextView::find_on_back_invoked_dispatcher(
  self : AutoCompleteTextView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] AutoCompleteTextView::compute_system_window_insets(
  self : AutoCompleteTextView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn AutoCompleteTextView::set_fits_system_windows(
  self : AutoCompleteTextView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn AutoCompleteTextView::fits_system_windows(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn AutoCompleteTextView::request_fit_system_windows(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn AutoCompleteTextView::request_apply_insets(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn AutoCompleteTextView::visibility(self : AutoCompleteTextView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn AutoCompleteTextView::set_visibility(
  self : AutoCompleteTextView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn AutoCompleteTextView::is_enabled(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn AutoCompleteTextView::set_focusable(
  self : AutoCompleteTextView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn AutoCompleteTextView::set_focusable_int(
  self : AutoCompleteTextView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn AutoCompleteTextView::set_focusable_in_touch_mode(
  self : AutoCompleteTextView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn AutoCompleteTextView::set_autofill_hints(
  self : AutoCompleteTextView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn AutoCompleteTextView::set_sound_effects_enabled(
  self : AutoCompleteTextView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn AutoCompleteTextView::is_sound_effects_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn AutoCompleteTextView::set_haptic_feedback_enabled(
  self : AutoCompleteTextView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn AutoCompleteTextView::is_haptic_feedback_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn AutoCompleteTextView::set_layout_direction(
  self : AutoCompleteTextView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn AutoCompleteTextView::layout_direction(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn AutoCompleteTextView::has_transient_state(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn AutoCompleteTextView::set_has_transient_state(
  self : AutoCompleteTextView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn AutoCompleteTextView::is_attached_to_window(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn AutoCompleteTextView::is_laid_out(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn AutoCompleteTextView::set_will_not_draw(
  self : AutoCompleteTextView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn AutoCompleteTextView::will_not_draw(self : AutoCompleteTextView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn AutoCompleteTextView::set_will_not_cache_drawing(
  self : AutoCompleteTextView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn AutoCompleteTextView::will_not_cache_drawing(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn AutoCompleteTextView::is_clickable(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn AutoCompleteTextView::set_clickable(
  self : AutoCompleteTextView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn AutoCompleteTextView::set_allow_click_when_disabled(
  self : AutoCompleteTextView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn AutoCompleteTextView::is_long_clickable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn AutoCompleteTextView::set_long_clickable(
  self : AutoCompleteTextView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn AutoCompleteTextView::is_context_clickable(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn AutoCompleteTextView::set_context_clickable(
  self : AutoCompleteTextView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn AutoCompleteTextView::set_pressed(
  self : AutoCompleteTextView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn AutoCompleteTextView::dispatch_set_pressed(
  self : AutoCompleteTextView,
  pressed : Bool,
) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn AutoCompleteTextView::is_pressed(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn AutoCompleteTextView::is_save_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn AutoCompleteTextView::set_save_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn AutoCompleteTextView::filter_touches_when_obscured(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn AutoCompleteTextView::set_filter_touches_when_obscured(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn AutoCompleteTextView::is_save_from_parent_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn AutoCompleteTextView::set_save_from_parent_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn AutoCompleteTextView::is_focusable(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn AutoCompleteTextView::focusable(self : AutoCompleteTextView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn AutoCompleteTextView::is_focusable_in_touch_mode(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn AutoCompleteTextView::is_screen_reader_focusable(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn AutoCompleteTextView::set_screen_reader_focusable(
  self : AutoCompleteTextView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn AutoCompleteTextView::is_accessibility_heading(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn AutoCompleteTextView::set_accessibility_heading(
  self : AutoCompleteTextView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn AutoCompleteTextView::focus_search(
  self : AutoCompleteTextView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn AutoCompleteTextView::is_keyboard_navigation_cluster(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn AutoCompleteTextView::set_keyboard_navigation_cluster(
  self : AutoCompleteTextView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn AutoCompleteTextView::is_focused_by_default(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn AutoCompleteTextView::set_focused_by_default(
  self : AutoCompleteTextView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AutoCompleteTextView::keyboard_navigation_cluster_search(
  self : AutoCompleteTextView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AutoCompleteTextView::dispatch_unhandled_move(
  self : AutoCompleteTextView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn AutoCompleteTextView::set_default_focus_highlight_enabled(
  self : AutoCompleteTextView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn AutoCompleteTextView::default_focus_highlight_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn AutoCompleteTextView::get_focusables(
  self : AutoCompleteTextView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] AutoCompleteTextView::add_focusables(
  self : AutoCompleteTextView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] AutoCompleteTextView::add_focusables_int(
  self : AutoCompleteTextView,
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
pub fn[T : @JavaUtil.IsCollection] AutoCompleteTextView::add_keyboard_navigation_clusters(
  self : AutoCompleteTextView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn AutoCompleteTextView::touchables(
  self : AutoCompleteTextView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] AutoCompleteTextView::add_touchables(
  self : AutoCompleteTextView,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn AutoCompleteTextView::is_accessibility_focused(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn AutoCompleteTextView::request_focus(self : AutoCompleteTextView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn AutoCompleteTextView::restore_default_focus(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn AutoCompleteTextView::request_focus_int(
  self : AutoCompleteTextView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::request_focus_int_rect(
  self : AutoCompleteTextView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn AutoCompleteTextView::request_focus_from_touch(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn AutoCompleteTextView::important_for_accessibility(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn AutoCompleteTextView::set_accessibility_live_region(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn AutoCompleteTextView::accessibility_live_region(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn AutoCompleteTextView::set_important_for_accessibility(
  self : AutoCompleteTextView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn AutoCompleteTextView::is_important_for_accessibility(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn AutoCompleteTextView::parent_for_accessibility(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] AutoCompleteTextView::add_children_for_accessibility(
  self : AutoCompleteTextView,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn AutoCompleteTextView::is_accessibility_data_sensitive(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn AutoCompleteTextView::set_accessibility_data_sensitive(
  self : AutoCompleteTextView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn AutoCompleteTextView::set_transition_visibility(
  self : AutoCompleteTextView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AutoCompleteTextView::dispatch_nested_pre_perform_accessibility_action(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidOs.IsBundle] AutoCompleteTextView::perform_accessibility_action(
  self : AutoCompleteTextView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn AutoCompleteTextView::is_temporarily_detached(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn AutoCompleteTextView::dispatch_start_temporary_detach(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn AutoCompleteTextView::on_start_temporary_detach(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn AutoCompleteTextView::dispatch_finish_temporary_detach(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn AutoCompleteTextView::on_finish_temporary_detach(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn AutoCompleteTextView::key_dispatcher_state(
  self : AutoCompleteTextView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::dispatch_key_event_pre_ime(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::dispatch_key_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::dispatch_key_shortcut_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_touch_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_filter_touch_event_for_security(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_trackball_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_captured_pointer_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_generic_motion_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_hover_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_generic_pointer_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::dispatch_generic_focused_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn AutoCompleteTextView::dispatch_window_focus_changed(
  self : AutoCompleteTextView,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn AutoCompleteTextView::has_window_focus(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] AutoCompleteTextView::dispatch_visibility_changed(
  self : AutoCompleteTextView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn AutoCompleteTextView::dispatch_display_hint(
  self : AutoCompleteTextView,
  hint : Int32,
) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn AutoCompleteTextView::dispatch_window_visibility_changed(
  self : AutoCompleteTextView,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn AutoCompleteTextView::on_window_visibility_changed(
  self : AutoCompleteTextView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn AutoCompleteTextView::window_visibility(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_window_visible_display_frame(
  self : AutoCompleteTextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] AutoCompleteTextView::dispatch_configuration_changed(
  self : AutoCompleteTextView,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn AutoCompleteTextView::is_in_touch_mode(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn AutoCompleteTextView::context(
  self : AutoCompleteTextView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AutoCompleteTextView::on_key_long_press(
  self : AutoCompleteTextView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] AutoCompleteTextView::check_input_connection_proxy(
  self : AutoCompleteTextView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] AutoCompleteTextView::create_context_menu(
  self : AutoCompleteTextView,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn AutoCompleteTextView::context_menu_info(
  self : AutoCompleteTextView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_hover_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn AutoCompleteTextView::is_hovered(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn AutoCompleteTextView::set_hovered(
  self : AutoCompleteTextView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn AutoCompleteTextView::on_hover_changed(
  self : AutoCompleteTextView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] AutoCompleteTextView::set_touch_delegate(
  self : AutoCompleteTextView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn AutoCompleteTextView::touch_delegate(
  self : AutoCompleteTextView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::request_unbuffered_dispatch(
  self : AutoCompleteTextView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn AutoCompleteTextView::request_unbuffered_dispatch_int(
  self : AutoCompleteTextView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn AutoCompleteTextView::bring_to_front(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::on_size_changed(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidGraphics.IsCanvas] AutoCompleteTextView::dispatch_draw(
  self : AutoCompleteTextView,
  canvas : T,
) -> Unit {
  self.as_view().dispatch_draw(canvas)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn AutoCompleteTextView::parent(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn AutoCompleteTextView::set_scroll_x(
  self : AutoCompleteTextView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn AutoCompleteTextView::set_scroll_y(
  self : AutoCompleteTextView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn AutoCompleteTextView::scroll_x(self : AutoCompleteTextView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn AutoCompleteTextView::scroll_y(self : AutoCompleteTextView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn AutoCompleteTextView::width(self : AutoCompleteTextView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn AutoCompleteTextView::height(self : AutoCompleteTextView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_drawing_rect(
  self : AutoCompleteTextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn AutoCompleteTextView::measured_width(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn AutoCompleteTextView::measured_width_and_state(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn AutoCompleteTextView::measured_height(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn AutoCompleteTextView::measured_height_and_state(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn AutoCompleteTextView::measured_state(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn AutoCompleteTextView::matrix(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn AutoCompleteTextView::camera_distance(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn AutoCompleteTextView::set_camera_distance(
  self : AutoCompleteTextView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn AutoCompleteTextView::rotation(self : AutoCompleteTextView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn AutoCompleteTextView::set_rotation(
  self : AutoCompleteTextView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn AutoCompleteTextView::rotation_y(self : AutoCompleteTextView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn AutoCompleteTextView::set_rotation_y(
  self : AutoCompleteTextView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn AutoCompleteTextView::rotation_x(self : AutoCompleteTextView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn AutoCompleteTextView::set_rotation_x(
  self : AutoCompleteTextView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn AutoCompleteTextView::scale_x(self : AutoCompleteTextView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn AutoCompleteTextView::set_scale_x(
  self : AutoCompleteTextView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn AutoCompleteTextView::scale_y(self : AutoCompleteTextView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn AutoCompleteTextView::set_scale_y(
  self : AutoCompleteTextView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn AutoCompleteTextView::pivot_x(self : AutoCompleteTextView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn AutoCompleteTextView::set_pivot_x(
  self : AutoCompleteTextView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn AutoCompleteTextView::pivot_y(self : AutoCompleteTextView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn AutoCompleteTextView::set_pivot_y(
  self : AutoCompleteTextView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn AutoCompleteTextView::is_pivot_set(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn AutoCompleteTextView::reset_pivot(
  self : AutoCompleteTextView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn AutoCompleteTextView::alpha(self : AutoCompleteTextView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn AutoCompleteTextView::force_has_overlapping_rendering(
  self : AutoCompleteTextView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn AutoCompleteTextView::get_has_overlapping_rendering(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn AutoCompleteTextView::set_alpha(
  self : AutoCompleteTextView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn AutoCompleteTextView::set_transition_alpha(
  self : AutoCompleteTextView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn AutoCompleteTextView::transition_alpha(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn AutoCompleteTextView::set_force_dark_allowed(
  self : AutoCompleteTextView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn AutoCompleteTextView::is_force_dark_allowed(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn AutoCompleteTextView::top(self : AutoCompleteTextView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn AutoCompleteTextView::set_top(
  self : AutoCompleteTextView,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn AutoCompleteTextView::bottom(self : AutoCompleteTextView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn AutoCompleteTextView::is_dirty(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn AutoCompleteTextView::set_bottom(
  self : AutoCompleteTextView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn AutoCompleteTextView::left(self : AutoCompleteTextView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn AutoCompleteTextView::set_left(
  self : AutoCompleteTextView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn AutoCompleteTextView::right(self : AutoCompleteTextView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn AutoCompleteTextView::set_right(
  self : AutoCompleteTextView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn AutoCompleteTextView::x(self : AutoCompleteTextView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn AutoCompleteTextView::set_x(
  self : AutoCompleteTextView,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn AutoCompleteTextView::y(self : AutoCompleteTextView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn AutoCompleteTextView::set_y(
  self : AutoCompleteTextView,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn AutoCompleteTextView::z(self : AutoCompleteTextView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn AutoCompleteTextView::set_z(
  self : AutoCompleteTextView,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn AutoCompleteTextView::elevation(self : AutoCompleteTextView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn AutoCompleteTextView::set_elevation(
  self : AutoCompleteTextView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn AutoCompleteTextView::translation_x(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn AutoCompleteTextView::set_translation_x(
  self : AutoCompleteTextView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn AutoCompleteTextView::translation_y(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn AutoCompleteTextView::set_translation_y(
  self : AutoCompleteTextView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn AutoCompleteTextView::translation_z(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn AutoCompleteTextView::set_translation_z(
  self : AutoCompleteTextView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AutoCompleteTextView::set_animation_matrix(
  self : AutoCompleteTextView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn AutoCompleteTextView::animation_matrix(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn AutoCompleteTextView::clip_to_outline(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn AutoCompleteTextView::set_clip_to_outline(
  self : AutoCompleteTextView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] AutoCompleteTextView::set_outline_provider(
  self : AutoCompleteTextView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn AutoCompleteTextView::outline_provider(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn AutoCompleteTextView::invalidate_outline(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn AutoCompleteTextView::set_outline_spot_shadow_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn AutoCompleteTextView::outline_spot_shadow_color(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn AutoCompleteTextView::set_outline_ambient_shadow_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn AutoCompleteTextView::outline_ambient_shadow_color(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_hit_rect(
  self : AutoCompleteTextView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] AutoCompleteTextView::get_global_visible_rect_point(
  self : AutoCompleteTextView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_global_visible_rect(
  self : AutoCompleteTextView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_local_visible_rect(
  self : AutoCompleteTextView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn AutoCompleteTextView::offset_top_and_bottom(
  self : AutoCompleteTextView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn AutoCompleteTextView::offset_left_and_right(
  self : AutoCompleteTextView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn AutoCompleteTextView::layout_params(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AutoCompleteTextView::set_layout_params(
  self : AutoCompleteTextView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn AutoCompleteTextView::scroll_to(
  self : AutoCompleteTextView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn AutoCompleteTextView::scroll_by(
  self : AutoCompleteTextView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn AutoCompleteTextView::awaken_scroll_bars(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn AutoCompleteTextView::awaken_scroll_bars_int(
  self : AutoCompleteTextView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn AutoCompleteTextView::awaken_scroll_bars_int_bool(
  self : AutoCompleteTextView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::invalidate_rect(
  self : AutoCompleteTextView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::invalidate_int_int_int_int(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::invalidate(self : AutoCompleteTextView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn AutoCompleteTextView::is_opaque(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn AutoCompleteTextView::handler(
  self : AutoCompleteTextView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::post(
  self : AutoCompleteTextView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::post_delayed(
  self : AutoCompleteTextView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::post_on_animation(
  self : AutoCompleteTextView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::post_on_animation_delayed(
  self : AutoCompleteTextView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] AutoCompleteTextView::remove_callbacks(
  self : AutoCompleteTextView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn AutoCompleteTextView::post_invalidate(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::post_invalidate_int_int_int_int(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::post_invalidate_delayed(
  self : AutoCompleteTextView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::post_invalidate_delayed_int_int_int_int(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::post_invalidate_on_animation(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::post_invalidate_on_animation_int_int_int_int(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::is_horizontal_fading_edge_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn AutoCompleteTextView::set_horizontal_fading_edge_enabled(
  self : AutoCompleteTextView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn AutoCompleteTextView::is_vertical_fading_edge_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn AutoCompleteTextView::set_vertical_fading_edge_enabled(
  self : AutoCompleteTextView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn AutoCompleteTextView::top_fading_edge_strength(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn AutoCompleteTextView::bottom_fading_edge_strength(
  self : AutoCompleteTextView,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn AutoCompleteTextView::is_horizontal_scroll_bar_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn AutoCompleteTextView::set_horizontal_scroll_bar_enabled(
  self : AutoCompleteTextView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn AutoCompleteTextView::is_vertical_scroll_bar_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn AutoCompleteTextView::set_vertical_scroll_bar_enabled(
  self : AutoCompleteTextView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn AutoCompleteTextView::set_scrollbar_fading_enabled(
  self : AutoCompleteTextView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn AutoCompleteTextView::is_scrollbar_fading_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn AutoCompleteTextView::scroll_bar_default_delay_before_fade(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn AutoCompleteTextView::set_scroll_bar_default_delay_before_fade(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::scroll_bar_fade_duration(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn AutoCompleteTextView::set_scroll_bar_fade_duration(
  self : AutoCompleteTextView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn AutoCompleteTextView::scroll_bar_size(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn AutoCompleteTextView::set_scroll_bar_size(
  self : AutoCompleteTextView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn AutoCompleteTextView::set_scroll_bar_style(
  self : AutoCompleteTextView,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn AutoCompleteTextView::scroll_bar_style(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn AutoCompleteTextView::compute_horizontal_scroll_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn AutoCompleteTextView::compute_horizontal_scroll_extent(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn AutoCompleteTextView::compute_vertical_scroll_offset(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn AutoCompleteTextView::can_scroll_horizontally(
  self : AutoCompleteTextView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn AutoCompleteTextView::can_scroll_vertically(
  self : AutoCompleteTextView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AutoCompleteTextView::on_draw_scroll_bars(
  self : AutoCompleteTextView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn AutoCompleteTextView::can_resolve_layout_direction(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn AutoCompleteTextView::is_layout_direction_resolved(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn AutoCompleteTextView::window_attach_count(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn AutoCompleteTextView::window_token(
  self : AutoCompleteTextView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn AutoCompleteTextView::window_id(
  self : AutoCompleteTextView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn AutoCompleteTextView::application_window_token(
  self : AutoCompleteTextView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn AutoCompleteTextView::display(
  self : AutoCompleteTextView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn AutoCompleteTextView::cancel_pending_input_events(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn AutoCompleteTextView::on_cancel_pending_input_events(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AutoCompleteTextView::save_hierarchy_state(
  self : AutoCompleteTextView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AutoCompleteTextView::dispatch_save_instance_state(
  self : AutoCompleteTextView,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AutoCompleteTextView::restore_hierarchy_state(
  self : AutoCompleteTextView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] AutoCompleteTextView::dispatch_restore_instance_state(
  self : AutoCompleteTextView,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn AutoCompleteTextView::drawing_time(self : AutoCompleteTextView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn AutoCompleteTextView::set_duplicate_parent_state_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn AutoCompleteTextView::is_duplicate_parent_state_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] AutoCompleteTextView::set_layer_type(
  self : AutoCompleteTextView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] AutoCompleteTextView::set_render_effect(
  self : AutoCompleteTextView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] AutoCompleteTextView::set_layer_paint(
  self : AutoCompleteTextView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn AutoCompleteTextView::layer_type(self : AutoCompleteTextView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn AutoCompleteTextView::build_layer(self : AutoCompleteTextView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn AutoCompleteTextView::set_drawing_cache_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn AutoCompleteTextView::is_drawing_cache_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn AutoCompleteTextView::drawing_cache(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn AutoCompleteTextView::get_drawing_cache(
  self : AutoCompleteTextView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn AutoCompleteTextView::destroy_drawing_cache(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn AutoCompleteTextView::set_drawing_cache_background_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn AutoCompleteTextView::drawing_cache_background_color(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn AutoCompleteTextView::build_drawing_cache(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn AutoCompleteTextView::build_drawing_cache_bool(
  self : AutoCompleteTextView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn AutoCompleteTextView::is_in_edit_mode(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn AutoCompleteTextView::is_hardware_accelerated(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::set_clip_bounds(
  self : AutoCompleteTextView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn AutoCompleteTextView::clip_bounds(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] AutoCompleteTextView::get_clip_bounds(
  self : AutoCompleteTextView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AutoCompleteTextView::draw(
  self : AutoCompleteTextView,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn AutoCompleteTextView::overlay(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn AutoCompleteTextView::solid_color(self : AutoCompleteTextView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn AutoCompleteTextView::is_layout_requested(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn AutoCompleteTextView::layout(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::set_left_top_right_bottom(
  self : AutoCompleteTextView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn AutoCompleteTextView::on_finish_inflate(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn AutoCompleteTextView::resources(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] AutoCompleteTextView::schedule_drawable(
  self : AutoCompleteTextView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] AutoCompleteTextView::unschedule_drawable_runnable(
  self : AutoCompleteTextView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::unschedule_drawable(
  self : AutoCompleteTextView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn AutoCompleteTextView::dispatch_drawable_hotspot_changed(
  self : AutoCompleteTextView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn AutoCompleteTextView::refresh_drawable_state(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn AutoCompleteTextView::drawable_state(
  self : AutoCompleteTextView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn AutoCompleteTextView::set_background_color(
  self : AutoCompleteTextView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn AutoCompleteTextView::set_background_resource(
  self : AutoCompleteTextView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_background(
  self : AutoCompleteTextView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_background_drawable(
  self : AutoCompleteTextView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn AutoCompleteTextView::background(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_background_tint_list(
  self : AutoCompleteTextView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn AutoCompleteTextView::background_tint_list(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AutoCompleteTextView::set_background_tint_mode(
  self : AutoCompleteTextView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AutoCompleteTextView::set_background_tint_blend_mode(
  self : AutoCompleteTextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn AutoCompleteTextView::background_tint_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn AutoCompleteTextView::background_tint_blend_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn AutoCompleteTextView::foreground(
  self : AutoCompleteTextView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AutoCompleteTextView::set_foreground(
  self : AutoCompleteTextView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn AutoCompleteTextView::foreground_gravity(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn AutoCompleteTextView::set_foreground_gravity(
  self : AutoCompleteTextView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] AutoCompleteTextView::set_foreground_tint_list(
  self : AutoCompleteTextView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn AutoCompleteTextView::foreground_tint_list(
  self : AutoCompleteTextView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] AutoCompleteTextView::set_foreground_tint_mode(
  self : AutoCompleteTextView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] AutoCompleteTextView::set_foreground_tint_blend_mode(
  self : AutoCompleteTextView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn AutoCompleteTextView::foreground_tint_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn AutoCompleteTextView::foreground_tint_blend_mode(
  self : AutoCompleteTextView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] AutoCompleteTextView::on_draw_foreground(
  self : AutoCompleteTextView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn AutoCompleteTextView::source_layout_res_id(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn AutoCompleteTextView::padding_top(self : AutoCompleteTextView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn AutoCompleteTextView::padding_bottom(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn AutoCompleteTextView::padding_left(self : AutoCompleteTextView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn AutoCompleteTextView::padding_start(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn AutoCompleteTextView::padding_right(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn AutoCompleteTextView::padding_end(self : AutoCompleteTextView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn AutoCompleteTextView::is_padding_relative(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn AutoCompleteTextView::dispatch_set_selected(
  self : AutoCompleteTextView,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn AutoCompleteTextView::is_selected(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn AutoCompleteTextView::set_activated(
  self : AutoCompleteTextView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn AutoCompleteTextView::dispatch_set_activated(
  self : AutoCompleteTextView,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn AutoCompleteTextView::is_activated(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn AutoCompleteTextView::view_tree_observer(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn AutoCompleteTextView::root_view(
  self : AutoCompleteTextView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AutoCompleteTextView::transform_matrix_to_global(
  self : AutoCompleteTextView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] AutoCompleteTextView::transform_matrix_to_local(
  self : AutoCompleteTextView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn AutoCompleteTextView::get_location_on_screen(
  self : AutoCompleteTextView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn AutoCompleteTextView::get_location_in_window(
  self : AutoCompleteTextView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn AutoCompleteTextView::find_view_by_id(
  self : AutoCompleteTextView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn AutoCompleteTextView::require_view_by_id(
  self : AutoCompleteTextView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] AutoCompleteTextView::find_view_with_tag(
  self : AutoCompleteTextView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn AutoCompleteTextView::set_id(
  self : AutoCompleteTextView,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn AutoCompleteTextView::id(self : AutoCompleteTextView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn AutoCompleteTextView::unique_drawing_id(
  self : AutoCompleteTextView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn AutoCompleteTextView::tag(
  self : AutoCompleteTextView,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AutoCompleteTextView::set_tag(
  self : AutoCompleteTextView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn AutoCompleteTextView::get_tag(
  self : AutoCompleteTextView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AutoCompleteTextView::set_tag_int_object(
  self : AutoCompleteTextView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn AutoCompleteTextView::is_in_layout(self : AutoCompleteTextView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn AutoCompleteTextView::request_layout(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn AutoCompleteTextView::force_layout(self : AutoCompleteTextView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn AutoCompleteTextView::measure(
  self : AutoCompleteTextView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn AutoCompleteTextView::set_measured_dimension(
  self : AutoCompleteTextView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn AutoCompleteTextView::suggested_minimum_height(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn AutoCompleteTextView::suggested_minimum_width(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn AutoCompleteTextView::minimum_height(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn AutoCompleteTextView::set_minimum_height(
  self : AutoCompleteTextView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn AutoCompleteTextView::minimum_width(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn AutoCompleteTextView::set_minimum_width(
  self : AutoCompleteTextView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn AutoCompleteTextView::clear_animation(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn AutoCompleteTextView::on_animation_start(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn AutoCompleteTextView::on_animation_end(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn AutoCompleteTextView::on_set_alpha(
  self : AutoCompleteTextView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] AutoCompleteTextView::gather_transparent_region(
  self : AutoCompleteTextView,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().gather_transparent_region(region)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn AutoCompleteTextView::play_sound_effect(
  self : AutoCompleteTextView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn AutoCompleteTextView::perform_haptic_feedback(
  self : AutoCompleteTextView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn AutoCompleteTextView::perform_haptic_feedback_int(
  self : AutoCompleteTextView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn AutoCompleteTextView::set_system_ui_visibility(
  self : AutoCompleteTextView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn AutoCompleteTextView::system_ui_visibility(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn AutoCompleteTextView::window_system_ui_visibility(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn AutoCompleteTextView::on_window_system_ui_visibility_changed(
  self : AutoCompleteTextView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn AutoCompleteTextView::dispatch_window_system_ui_visiblity_changed(
  self : AutoCompleteTextView,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] AutoCompleteTextView::set_on_system_ui_visibility_change_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn AutoCompleteTextView::dispatch_system_ui_visibility_changed(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::start_drag(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::start_drag_and_drop(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::cancel_drag_and_drop(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] AutoCompleteTextView::update_drag_shadow(
  self : AutoCompleteTextView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] AutoCompleteTextView::dispatch_drag_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn AutoCompleteTextView::over_scroll_by(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::on_over_scrolled(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::over_scroll_mode(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn AutoCompleteTextView::set_over_scroll_mode(
  self : AutoCompleteTextView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn AutoCompleteTextView::set_nested_scrolling_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn AutoCompleteTextView::is_nested_scrolling_enabled(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn AutoCompleteTextView::start_nested_scroll(
  self : AutoCompleteTextView,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn AutoCompleteTextView::stop_nested_scroll(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn AutoCompleteTextView::has_nested_scrolling_parent(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn AutoCompleteTextView::dispatch_nested_scroll(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::dispatch_nested_pre_scroll(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::dispatch_nested_fling(
  self : AutoCompleteTextView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn AutoCompleteTextView::dispatch_nested_pre_fling(
  self : AutoCompleteTextView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn AutoCompleteTextView::set_text_direction(
  self : AutoCompleteTextView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn AutoCompleteTextView::text_direction(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn AutoCompleteTextView::can_resolve_text_direction(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn AutoCompleteTextView::is_text_direction_resolved(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn AutoCompleteTextView::set_text_alignment(
  self : AutoCompleteTextView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn AutoCompleteTextView::text_alignment(
  self : AutoCompleteTextView,
) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn AutoCompleteTextView::can_resolve_text_alignment(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn AutoCompleteTextView::is_text_alignment_resolved(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] AutoCompleteTextView::set_pointer_icon(
  self : AutoCompleteTextView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn AutoCompleteTextView::pointer_icon(
  self : AutoCompleteTextView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn AutoCompleteTextView::has_pointer_capture(
  self : AutoCompleteTextView,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn AutoCompleteTextView::request_pointer_capture(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn AutoCompleteTextView::release_pointer_capture(
  self : AutoCompleteTextView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn AutoCompleteTextView::on_pointer_capture_change(
  self : AutoCompleteTextView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn AutoCompleteTextView::dispatch_pointer_capture_changed(
  self : AutoCompleteTextView,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AutoCompleteTextView::on_captured_pointer_event(
  self : AutoCompleteTextView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] AutoCompleteTextView::set_on_captured_pointer_listener(
  self : AutoCompleteTextView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn AutoCompleteTextView::animate(
  self : AutoCompleteTextView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn AutoCompleteTextView::set_transition_name(
  self : AutoCompleteTextView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn AutoCompleteTextView::transition_name(
  self : AutoCompleteTextView,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn AutoCompleteTextView::scroll_capture_hint(
  self : AutoCompleteTextView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn AutoCompleteTextView::set_scroll_capture_hint(
  self : AutoCompleteTextView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] AutoCompleteTextView::set_scroll_capture_callback(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::dispatch_scroll_capture_search(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::on_scroll_capture_search(
  self : AutoCompleteTextView,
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
pub fn[T : @JavaLang.ToCharSequence] AutoCompleteTextView::set_tooltip_text(
  self : AutoCompleteTextView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn AutoCompleteTextView::tooltip_text(
  self : AutoCompleteTextView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] AutoCompleteTextView::add_on_unhandled_key_event_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] AutoCompleteTextView::remove_on_unhandled_key_event_listener(
  self : AutoCompleteTextView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn AutoCompleteTextView::set_is_credential(
  self : AutoCompleteTextView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn AutoCompleteTextView::is_credential(
  self : AutoCompleteTextView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn AutoCompleteTextView::set_auto_handwriting_enabled(
  self : AutoCompleteTextView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] AutoCompleteTextView::on_create_virtual_view_translation_requests(
  self : AutoCompleteTextView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] AutoCompleteTextView::set_view_translation_callback(
  self : AutoCompleteTextView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn AutoCompleteTextView::clear_view_translation_callback(
  self : AutoCompleteTextView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn AutoCompleteTextView::view_translation_response(
  self : AutoCompleteTextView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] AutoCompleteTextView::on_view_translation_response(
  self : AutoCompleteTextView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] AutoCompleteTextView::on_virtual_view_translation_responses(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::dispatch_create_view_translation_request(
  self : AutoCompleteTextView,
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
] AutoCompleteTextView::generate_display_hash(
  self : AutoCompleteTextView,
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
pub fn AutoCompleteTextView::root_surface_control(
  self : AutoCompleteTextView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn AutoCompleteTextView::set_frame_content_velocity(
  self : AutoCompleteTextView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn AutoCompleteTextView::frame_content_velocity(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn AutoCompleteTextView::set_requested_frame_rate(
  self : AutoCompleteTextView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn AutoCompleteTextView::requested_frame_rate(
  self : AutoCompleteTextView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
