///|
/// A `Preference` that provides checkbox widget functionality.
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference>
/// java: androidx.preference.CheckBoxPreference
pub struct CheckBoxPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CheckBoxPreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CheckBoxPreference with fn from_jobject(obj) {
  CheckBoxPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for CheckBoxPreference with fn static_class_name() {
  Some(b"androidx/preference/CheckBoxPreference")
}

///|
pub impl Eq for CheckBoxPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CheckBoxPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CheckBoxPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CheckBoxPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CheckBoxPreference with Eq::{equal, not_equal}

///|
pub extend CheckBoxPreference with Hash::{hash_combine, hash}

///|
pub extend CheckBoxPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for CheckBoxPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CheckBoxPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CheckBoxPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsCheckBoxPreference {
  fn as_check_box_preference(Self) -> CheckBoxPreference
}

///|
pub impl IsCheckBoxPreference for CheckBoxPreference with fn as_check_box_preference(
  self,
) {
  self
}

///|
pub extend CheckBoxPreference with IsCheckBoxPreference::{
  as_check_box_preference,
}

///|
pub impl IsPreference for CheckBoxPreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend CheckBoxPreference with IsPreference::{as_preference}

///|
pub impl IsTwoStatePreference for CheckBoxPreference with fn as_two_state_preference(
  self,
) {
  TwoStatePreference::from_jobject(self.0)
}

///|
pub extend CheckBoxPreference with IsTwoStatePreference::{
  as_two_state_preference,
}

///|
pub impl @JavaLang.IsComparable for CheckBoxPreference with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend CheckBoxPreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for CheckBoxPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CheckBoxPreference with @JavaLang.IsObject::{as_object}

///|
let m_check_box_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#CheckBoxPreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CheckBoxPreference::new(
  context : T,
) -> CheckBoxPreference {
  let made = m_check_box_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => CheckBoxPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CheckBoxPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_check_box_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#CheckBoxPreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CheckBoxPreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> CheckBoxPreference {
  let args = m_check_box_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_check_box_preference__new_attribute_set.invoke_new(args)
  m_check_box_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CheckBoxPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CheckBoxPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_check_box_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#CheckBoxPreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CheckBoxPreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> CheckBoxPreference {
  let args = m_check_box_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_check_box_preference__new_attribute_set_int.invoke_new(args)
  m_check_box_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CheckBoxPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CheckBoxPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_check_box_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#CheckBoxPreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CheckBoxPreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> CheckBoxPreference {
  let args = m_check_box_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_check_box_preference__new_attribute_set_int_int.invoke_new(args)
  m_check_box_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CheckBoxPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CheckBoxPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_check_box_preference__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] CheckBoxPreference::on_bind_view_holder(
  self : CheckBoxPreference,
  holder : T,
) -> Unit {
  m_check_box_preference__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_check_box_preference__perform_click_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/CheckBoxPreference", b"performClick", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/CheckBoxPreference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] CheckBoxPreference::perform_click_view(
  self : CheckBoxPreference,
  view : T,
) -> Unit {
  m_check_box_preference__perform_click_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CheckBoxPreference::cast(
  obj : T,
) -> CheckBoxPreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onClick()>
pub fn CheckBoxPreference::on_click(self : CheckBoxPreference) -> Unit {
  self.as_two_state_preference().on_click()
}

///|
/// Returns the checked state.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#isChecked()>
pub fn CheckBoxPreference::is_checked(self : CheckBoxPreference) -> Bool {
  self.as_two_state_preference().is_checked()
}

///|
/// Sets the checked state and saves it.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setChecked(boolean)>
pub fn CheckBoxPreference::set_checked(
  self : CheckBoxPreference,
  checked : Bool,
) -> Unit {
  self.as_two_state_preference().set_checked(checked)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#shouldDisableDependents()>
pub fn CheckBoxPreference::should_disable_dependents(
  self : CheckBoxPreference,
) -> Bool {
  self.as_two_state_preference().should_disable_dependents()
}

///|
/// Sets the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CheckBoxPreference::set_summary_on(
  self : CheckBoxPreference,
  summary : T,
) -> Unit {
  self.as_two_state_preference().set_summary_on(summary)
}

///|
/// Returns the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOn()>
pub fn CheckBoxPreference::summary_on(
  self : CheckBoxPreference,
) -> @JavaLang.CharSequence? {
  self.as_two_state_preference().summary_on()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(int)>
pub fn CheckBoxPreference::set_summary_on_int(
  self : CheckBoxPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_two_state_preference().set_summary_on_int(summary_res_id)
}

///|
/// Sets the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CheckBoxPreference::set_summary_off(
  self : CheckBoxPreference,
  summary : T,
) -> Unit {
  self.as_two_state_preference().set_summary_off(summary)
}

///|
/// Returns the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOff()>
pub fn CheckBoxPreference::summary_off(
  self : CheckBoxPreference,
) -> @JavaLang.CharSequence? {
  self.as_two_state_preference().summary_off()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(int)>
pub fn CheckBoxPreference::set_summary_off_int(
  self : CheckBoxPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_two_state_preference().set_summary_off_int(summary_res_id)
}

///|
/// Returns whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getDisableDependentsState()>
pub fn CheckBoxPreference::disable_dependents_state(
  self : CheckBoxPreference,
) -> Bool {
  self.as_two_state_preference().disable_dependents_state()
}

///|
/// Sets whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setDisableDependentsState(boolean)>
pub fn CheckBoxPreference::set_disable_dependents_state(
  self : CheckBoxPreference,
  disable_dependents_state : Bool,
) -> Unit {
  self
  .as_two_state_preference()
  .set_disable_dependents_state(disable_dependents_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] CheckBoxPreference::on_get_default_value(
  self : CheckBoxPreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_two_state_preference().on_get_default_value(a, index)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CheckBoxPreference::on_set_initial_value(
  self : CheckBoxPreference,
  default_value : T,
) -> Unit {
  self.as_two_state_preference().on_set_initial_value(default_value)
}

///|
/// Sync a summary holder contained within holder's sub-hierarchy with the correct summary text.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] CheckBoxPreference::sync_summary_view_preference_view_holder(
  self : CheckBoxPreference,
  holder : T,
) -> Unit {
  self
  .as_two_state_preference()
  .sync_summary_view_preference_view_holder(holder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(android.view.View)>
pub fn[T : @AndroidView.IsView] CheckBoxPreference::sync_summary_view(
  self : CheckBoxPreference,
  view : T,
) -> Unit {
  self.as_two_state_preference().sync_summary_view(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSaveInstanceState()>
pub fn CheckBoxPreference::on_save_instance_state(
  self : CheckBoxPreference,
) -> @AndroidOs.Parcelable? {
  self.as_two_state_preference().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] CheckBoxPreference::on_restore_instance_state(
  self : CheckBoxPreference,
  state : T?,
) -> Unit {
  self.as_two_state_preference().on_restore_instance_state(state)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CheckBoxPreference::set_intent(
  self : CheckBoxPreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn CheckBoxPreference::intent(
  self : CheckBoxPreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn CheckBoxPreference::set_fragment(
  self : CheckBoxPreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn CheckBoxPreference::fragment(self : CheckBoxPreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] CheckBoxPreference::set_preference_data_store(
  self : CheckBoxPreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn CheckBoxPreference::preference_data_store(
  self : CheckBoxPreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn CheckBoxPreference::extras(
  self : CheckBoxPreference,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn CheckBoxPreference::peek_extras(
  self : CheckBoxPreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn CheckBoxPreference::set_layout_resource(
  self : CheckBoxPreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn CheckBoxPreference::layout_resource(self : CheckBoxPreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn CheckBoxPreference::set_widget_layout_resource(
  self : CheckBoxPreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn CheckBoxPreference::widget_layout_resource(
  self : CheckBoxPreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn CheckBoxPreference::set_order(
  self : CheckBoxPreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn CheckBoxPreference::order(self : CheckBoxPreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn CheckBoxPreference::set_view_id(
  self : CheckBoxPreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CheckBoxPreference::set_title(
  self : CheckBoxPreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn CheckBoxPreference::set_title_int(
  self : CheckBoxPreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn CheckBoxPreference::title(
  self : CheckBoxPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] CheckBoxPreference::set_icon(
  self : CheckBoxPreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn CheckBoxPreference::set_icon_int(
  self : CheckBoxPreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn CheckBoxPreference::icon(
  self : CheckBoxPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn CheckBoxPreference::summary(
  self : CheckBoxPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CheckBoxPreference::set_summary(
  self : CheckBoxPreference,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn CheckBoxPreference::set_summary_int(
  self : CheckBoxPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn CheckBoxPreference::set_enabled(
  self : CheckBoxPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn CheckBoxPreference::is_enabled(self : CheckBoxPreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn CheckBoxPreference::set_selectable(
  self : CheckBoxPreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn CheckBoxPreference::is_selectable(self : CheckBoxPreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn CheckBoxPreference::set_should_disable_view(
  self : CheckBoxPreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn CheckBoxPreference::should_disable_view(
  self : CheckBoxPreference,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn CheckBoxPreference::set_visible(
  self : CheckBoxPreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn CheckBoxPreference::is_visible(self : CheckBoxPreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn CheckBoxPreference::is_shown(self : CheckBoxPreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn CheckBoxPreference::set_key(
  self : CheckBoxPreference,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn CheckBoxPreference::key(self : CheckBoxPreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn CheckBoxPreference::has_key(self : CheckBoxPreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn CheckBoxPreference::is_persistent(self : CheckBoxPreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn CheckBoxPreference::should_persist(self : CheckBoxPreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn CheckBoxPreference::set_persistent(
  self : CheckBoxPreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn CheckBoxPreference::set_single_line_title(
  self : CheckBoxPreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn CheckBoxPreference::is_single_line_title(
  self : CheckBoxPreference,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn CheckBoxPreference::set_icon_space_reserved(
  self : CheckBoxPreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn CheckBoxPreference::is_icon_space_reserved(
  self : CheckBoxPreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn CheckBoxPreference::set_copying_enabled(
  self : CheckBoxPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn CheckBoxPreference::is_copying_enabled(
  self : CheckBoxPreference,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] CheckBoxPreference::set_summary_provider(
  self : CheckBoxPreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn CheckBoxPreference::summary_provider(
  self : CheckBoxPreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CheckBoxPreference::call_change_listener(
  self : CheckBoxPreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] CheckBoxPreference::set_on_preference_change_listener(
  self : CheckBoxPreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn CheckBoxPreference::on_preference_change_listener(
  self : CheckBoxPreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] CheckBoxPreference::set_on_preference_click_listener(
  self : CheckBoxPreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn CheckBoxPreference::on_preference_click_listener(
  self : CheckBoxPreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn CheckBoxPreference::perform_click(self : CheckBoxPreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn CheckBoxPreference::context(
  self : CheckBoxPreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn CheckBoxPreference::shared_preferences(
  self : CheckBoxPreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] CheckBoxPreference::compare_to(
  self : CheckBoxPreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn CheckBoxPreference::notify_changed(self : CheckBoxPreference) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn CheckBoxPreference::notify_hierarchy_changed(
  self : CheckBoxPreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn CheckBoxPreference::preference_manager(
  self : CheckBoxPreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] CheckBoxPreference::on_attached_to_hierarchy(
  self : CheckBoxPreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] CheckBoxPreference::on_attached_to_hierarchy_long(
  self : CheckBoxPreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn CheckBoxPreference::on_attached(self : CheckBoxPreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn CheckBoxPreference::on_detached(self : CheckBoxPreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn CheckBoxPreference::find_preference_in_hierarchy(
  self : CheckBoxPreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn CheckBoxPreference::notify_dependency_change(
  self : CheckBoxPreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] CheckBoxPreference::on_dependency_changed(
  self : CheckBoxPreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] CheckBoxPreference::on_parent_changed(
  self : CheckBoxPreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn CheckBoxPreference::set_dependency(
  self : CheckBoxPreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn CheckBoxPreference::dependency(self : CheckBoxPreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn CheckBoxPreference::parent(
  self : CheckBoxPreference,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn CheckBoxPreference::on_prepare_for_removal(
  self : CheckBoxPreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CheckBoxPreference::set_default_value(
  self : CheckBoxPreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CheckBoxPreference::on_set_initial_value_bool_object(
  self : CheckBoxPreference,
  restore_persisted_value : Bool,
  default_value : T,
) -> Unit {
  self
  .as_preference()
  .on_set_initial_value_bool_object(restore_persisted_value, default_value)
}

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn CheckBoxPreference::persist_string(
  self : CheckBoxPreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn CheckBoxPreference::get_persisted_string(
  self : CheckBoxPreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] CheckBoxPreference::persist_string_set(
  self : CheckBoxPreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] CheckBoxPreference::get_persisted_string_set(
  self : CheckBoxPreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn CheckBoxPreference::persist_int(
  self : CheckBoxPreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn CheckBoxPreference::get_persisted_int(
  self : CheckBoxPreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn CheckBoxPreference::persist_float(
  self : CheckBoxPreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn CheckBoxPreference::get_persisted_float(
  self : CheckBoxPreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn CheckBoxPreference::persist_long(
  self : CheckBoxPreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn CheckBoxPreference::get_persisted_long(
  self : CheckBoxPreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn CheckBoxPreference::persist_boolean(
  self : CheckBoxPreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn CheckBoxPreference::get_persisted_boolean(
  self : CheckBoxPreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn CheckBoxPreference::to_string_(self : CheckBoxPreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CheckBoxPreference::save_hierarchy_state(
  self : CheckBoxPreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CheckBoxPreference::restore_hierarchy_state(
  self : CheckBoxPreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] CheckBoxPreference::on_initialize_accessibility_node_info(
  self : CheckBoxPreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
