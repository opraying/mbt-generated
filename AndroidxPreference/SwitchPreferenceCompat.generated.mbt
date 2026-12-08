///|
/// A `Preference` that provides a two-state toggleable option.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat>
/// java: androidx.preference.SwitchPreferenceCompat
pub struct SwitchPreferenceCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwitchPreferenceCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwitchPreferenceCompat with fn from_jobject(
  obj,
) {
  SwitchPreferenceCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwitchPreferenceCompat with fn static_class_name() {
  Some(b"androidx/preference/SwitchPreferenceCompat")
}

///|
pub impl Eq for SwitchPreferenceCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SwitchPreferenceCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwitchPreferenceCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwitchPreferenceCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwitchPreferenceCompat with Eq::{equal, not_equal}

///|
pub extend SwitchPreferenceCompat with Hash::{hash_combine, hash}

///|
pub extend SwitchPreferenceCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SwitchPreferenceCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SwitchPreferenceCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwitchPreferenceCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwitchPreferenceCompat {
  fn as_switch_preference_compat(Self) -> SwitchPreferenceCompat
}

///|
pub impl IsSwitchPreferenceCompat for SwitchPreferenceCompat with fn as_switch_preference_compat(
  self,
) {
  self
}

///|
pub extend SwitchPreferenceCompat with IsSwitchPreferenceCompat::{
  as_switch_preference_compat,
}

///|
pub impl IsPreference for SwitchPreferenceCompat with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend SwitchPreferenceCompat with IsPreference::{as_preference}

///|
pub impl IsTwoStatePreference for SwitchPreferenceCompat with fn as_two_state_preference(
  self,
) {
  TwoStatePreference::from_jobject(self.0)
}

///|
pub extend SwitchPreferenceCompat with IsTwoStatePreference::{
  as_two_state_preference,
}

///|
pub impl @JavaLang.IsComparable for SwitchPreferenceCompat with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SwitchPreferenceCompat with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for SwitchPreferenceCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwitchPreferenceCompat with @JavaLang.IsObject::{as_object}

///|
let m_switch_preference_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Construct a new SwitchPreference with default style options.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#SwitchPreferenceCompat(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SwitchPreferenceCompat::new(
  context : T,
) -> SwitchPreferenceCompat {
  let made = m_switch_preference_compat__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => SwitchPreferenceCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchPreferenceCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_preference_compat__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Construct a new SwitchPreference with the given style options.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#SwitchPreferenceCompat(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SwitchPreferenceCompat::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> SwitchPreferenceCompat {
  let args = m_switch_preference_compat__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_switch_preference_compat__new_attribute_set.invoke_new(args)
  m_switch_preference_compat__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SwitchPreferenceCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchPreferenceCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_preference_compat__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Construct a new SwitchPreference with the given style options.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#SwitchPreferenceCompat(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SwitchPreferenceCompat::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> SwitchPreferenceCompat {
  let args = m_switch_preference_compat__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_switch_preference_compat__new_attribute_set_int.invoke_new(args)
  m_switch_preference_compat__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SwitchPreferenceCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchPreferenceCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_preference_compat__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Construct a new SwitchPreference with the given style options.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#SwitchPreferenceCompat(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SwitchPreferenceCompat::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> SwitchPreferenceCompat {
  let args = m_switch_preference_compat__new_attribute_set_int_int.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_switch_preference_compat__new_attribute_set_int_int.invoke_new(
    args,
  )
  m_switch_preference_compat__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SwitchPreferenceCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwitchPreferenceCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_switch_preference_compat__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] SwitchPreferenceCompat::on_bind_view_holder(
  self : SwitchPreferenceCompat,
  holder : T,
) -> Unit {
  m_switch_preference_compat__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_switch_preference_compat__perform_click_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"performClick", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] SwitchPreferenceCompat::perform_click_view(
  self : SwitchPreferenceCompat,
  view : T,
) -> Unit {
  m_switch_preference_compat__perform_click_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_switch_preference_compat__set_switch_text_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"setSwitchTextOff", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the text displayed on the switch widget in the off state.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#setSwitchTextOff(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_switch_text_off(
  self : SwitchPreferenceCompat,
  off_text : T,
) -> Unit {
  m_switch_preference_compat__set_switch_text_off.invoke_void_obj(
    self.0,
    off_text.to_char_sequence(),
  )
}

///|
let m_switch_preference_compat__set_switch_text_off_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"setSwitchTextOff", b"(I)V", false,
)

///|
/// Set the text displayed on the switch widget in the off state.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#setSwitchTextOff(int)>
pub fn SwitchPreferenceCompat::set_switch_text_off_int(
  self : SwitchPreferenceCompat,
  res_id : Int32,
) -> Unit {
  m_switch_preference_compat__set_switch_text_off_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_switch_preference_compat__set_switch_text_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"setSwitchTextOn", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Set the text displayed on the switch widget in the on state.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#setSwitchTextOn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_switch_text_on(
  self : SwitchPreferenceCompat,
  on_text : T,
) -> Unit {
  m_switch_preference_compat__set_switch_text_on.invoke_void_obj(
    self.0,
    on_text.to_char_sequence(),
  )
}

///|
let m_switch_preference_compat__set_switch_text_on_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"setSwitchTextOn", b"(I)V", false,
)

///|
/// Set the text displayed on the switch widget in the on state.
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#setSwitchTextOn(int)>
pub fn SwitchPreferenceCompat::set_switch_text_on_int(
  self : SwitchPreferenceCompat,
  res_id : Int32,
) -> Unit {
  m_switch_preference_compat__set_switch_text_on_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_switch_preference_compat__switch_text_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"getSwitchTextOff", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#getSwitchTextOff()>
pub fn SwitchPreferenceCompat::switch_text_off(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  let value = m_switch_preference_compat__switch_text_off.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_switch_preference_compat__switch_text_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SwitchPreferenceCompat", b"getSwitchTextOn", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SwitchPreferenceCompat#getSwitchTextOn()>
pub fn SwitchPreferenceCompat::switch_text_on(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  let value = m_switch_preference_compat__switch_text_on.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SwitchPreferenceCompat::cast(
  obj : T,
) -> SwitchPreferenceCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onClick()>
pub fn SwitchPreferenceCompat::on_click(self : SwitchPreferenceCompat) -> Unit {
  self.as_two_state_preference().on_click()
}

///|
/// Returns the checked state.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#isChecked()>
pub fn SwitchPreferenceCompat::is_checked(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_two_state_preference().is_checked()
}

///|
/// Sets the checked state and saves it.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setChecked(boolean)>
pub fn SwitchPreferenceCompat::set_checked(
  self : SwitchPreferenceCompat,
  checked : Bool,
) -> Unit {
  self.as_two_state_preference().set_checked(checked)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#shouldDisableDependents()>
pub fn SwitchPreferenceCompat::should_disable_dependents(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_two_state_preference().should_disable_dependents()
}

///|
/// Sets the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_summary_on(
  self : SwitchPreferenceCompat,
  summary : T,
) -> Unit {
  self.as_two_state_preference().set_summary_on(summary)
}

///|
/// Returns the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOn()>
pub fn SwitchPreferenceCompat::summary_on(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  self.as_two_state_preference().summary_on()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(int)>
pub fn SwitchPreferenceCompat::set_summary_on_int(
  self : SwitchPreferenceCompat,
  summary_res_id : Int32,
) -> Unit {
  self.as_two_state_preference().set_summary_on_int(summary_res_id)
}

///|
/// Sets the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_summary_off(
  self : SwitchPreferenceCompat,
  summary : T,
) -> Unit {
  self.as_two_state_preference().set_summary_off(summary)
}

///|
/// Returns the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOff()>
pub fn SwitchPreferenceCompat::summary_off(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  self.as_two_state_preference().summary_off()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(int)>
pub fn SwitchPreferenceCompat::set_summary_off_int(
  self : SwitchPreferenceCompat,
  summary_res_id : Int32,
) -> Unit {
  self.as_two_state_preference().set_summary_off_int(summary_res_id)
}

///|
/// Returns whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getDisableDependentsState()>
pub fn SwitchPreferenceCompat::disable_dependents_state(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_two_state_preference().disable_dependents_state()
}

///|
/// Sets whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setDisableDependentsState(boolean)>
pub fn SwitchPreferenceCompat::set_disable_dependents_state(
  self : SwitchPreferenceCompat,
  disable_dependents_state : Bool,
) -> Unit {
  self
  .as_two_state_preference()
  .set_disable_dependents_state(disable_dependents_state)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] SwitchPreferenceCompat::on_get_default_value(
  self : SwitchPreferenceCompat,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_two_state_preference().on_get_default_value(a, index)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchPreferenceCompat::on_set_initial_value(
  self : SwitchPreferenceCompat,
  default_value : T,
) -> Unit {
  self.as_two_state_preference().on_set_initial_value(default_value)
}

///|
/// Sync a summary holder contained within holder's sub-hierarchy with the correct summary text.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] SwitchPreferenceCompat::sync_summary_view_preference_view_holder(
  self : SwitchPreferenceCompat,
  holder : T,
) -> Unit {
  self
  .as_two_state_preference()
  .sync_summary_view_preference_view_holder(holder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(android.view.View)>
pub fn[T : @AndroidView.IsView] SwitchPreferenceCompat::sync_summary_view(
  self : SwitchPreferenceCompat,
  view : T,
) -> Unit {
  self.as_two_state_preference().sync_summary_view(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSaveInstanceState()>
pub fn SwitchPreferenceCompat::on_save_instance_state(
  self : SwitchPreferenceCompat,
) -> @AndroidOs.Parcelable? {
  self.as_two_state_preference().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] SwitchPreferenceCompat::on_restore_instance_state(
  self : SwitchPreferenceCompat,
  state : T?,
) -> Unit {
  self.as_two_state_preference().on_restore_instance_state(state)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] SwitchPreferenceCompat::set_intent(
  self : SwitchPreferenceCompat,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn SwitchPreferenceCompat::intent(
  self : SwitchPreferenceCompat,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn SwitchPreferenceCompat::set_fragment(
  self : SwitchPreferenceCompat,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn SwitchPreferenceCompat::fragment(
  self : SwitchPreferenceCompat,
) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] SwitchPreferenceCompat::set_preference_data_store(
  self : SwitchPreferenceCompat,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn SwitchPreferenceCompat::preference_data_store(
  self : SwitchPreferenceCompat,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn SwitchPreferenceCompat::extras(
  self : SwitchPreferenceCompat,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn SwitchPreferenceCompat::peek_extras(
  self : SwitchPreferenceCompat,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn SwitchPreferenceCompat::set_layout_resource(
  self : SwitchPreferenceCompat,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn SwitchPreferenceCompat::layout_resource(
  self : SwitchPreferenceCompat,
) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn SwitchPreferenceCompat::set_widget_layout_resource(
  self : SwitchPreferenceCompat,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn SwitchPreferenceCompat::widget_layout_resource(
  self : SwitchPreferenceCompat,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn SwitchPreferenceCompat::set_order(
  self : SwitchPreferenceCompat,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn SwitchPreferenceCompat::order(self : SwitchPreferenceCompat) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn SwitchPreferenceCompat::set_view_id(
  self : SwitchPreferenceCompat,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_title(
  self : SwitchPreferenceCompat,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn SwitchPreferenceCompat::set_title_int(
  self : SwitchPreferenceCompat,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn SwitchPreferenceCompat::title(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SwitchPreferenceCompat::set_icon(
  self : SwitchPreferenceCompat,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn SwitchPreferenceCompat::set_icon_int(
  self : SwitchPreferenceCompat,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn SwitchPreferenceCompat::icon(
  self : SwitchPreferenceCompat,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn SwitchPreferenceCompat::summary(
  self : SwitchPreferenceCompat,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SwitchPreferenceCompat::set_summary(
  self : SwitchPreferenceCompat,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn SwitchPreferenceCompat::set_summary_int(
  self : SwitchPreferenceCompat,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn SwitchPreferenceCompat::set_enabled(
  self : SwitchPreferenceCompat,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn SwitchPreferenceCompat::is_enabled(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn SwitchPreferenceCompat::set_selectable(
  self : SwitchPreferenceCompat,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn SwitchPreferenceCompat::is_selectable(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn SwitchPreferenceCompat::set_should_disable_view(
  self : SwitchPreferenceCompat,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn SwitchPreferenceCompat::should_disable_view(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn SwitchPreferenceCompat::set_visible(
  self : SwitchPreferenceCompat,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn SwitchPreferenceCompat::is_visible(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn SwitchPreferenceCompat::is_shown(self : SwitchPreferenceCompat) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn SwitchPreferenceCompat::set_key(
  self : SwitchPreferenceCompat,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn SwitchPreferenceCompat::key(self : SwitchPreferenceCompat) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn SwitchPreferenceCompat::has_key(self : SwitchPreferenceCompat) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn SwitchPreferenceCompat::is_persistent(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn SwitchPreferenceCompat::should_persist(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn SwitchPreferenceCompat::set_persistent(
  self : SwitchPreferenceCompat,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn SwitchPreferenceCompat::set_single_line_title(
  self : SwitchPreferenceCompat,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn SwitchPreferenceCompat::is_single_line_title(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn SwitchPreferenceCompat::set_icon_space_reserved(
  self : SwitchPreferenceCompat,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn SwitchPreferenceCompat::is_icon_space_reserved(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn SwitchPreferenceCompat::set_copying_enabled(
  self : SwitchPreferenceCompat,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn SwitchPreferenceCompat::is_copying_enabled(
  self : SwitchPreferenceCompat,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] SwitchPreferenceCompat::set_summary_provider(
  self : SwitchPreferenceCompat,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn SwitchPreferenceCompat::summary_provider(
  self : SwitchPreferenceCompat,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchPreferenceCompat::call_change_listener(
  self : SwitchPreferenceCompat,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] SwitchPreferenceCompat::set_on_preference_change_listener(
  self : SwitchPreferenceCompat,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn SwitchPreferenceCompat::on_preference_change_listener(
  self : SwitchPreferenceCompat,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] SwitchPreferenceCompat::set_on_preference_click_listener(
  self : SwitchPreferenceCompat,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn SwitchPreferenceCompat::on_preference_click_listener(
  self : SwitchPreferenceCompat,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn SwitchPreferenceCompat::perform_click(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn SwitchPreferenceCompat::context(
  self : SwitchPreferenceCompat,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn SwitchPreferenceCompat::shared_preferences(
  self : SwitchPreferenceCompat,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] SwitchPreferenceCompat::compare_to(
  self : SwitchPreferenceCompat,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn SwitchPreferenceCompat::notify_changed(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn SwitchPreferenceCompat::notify_hierarchy_changed(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn SwitchPreferenceCompat::preference_manager(
  self : SwitchPreferenceCompat,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] SwitchPreferenceCompat::on_attached_to_hierarchy(
  self : SwitchPreferenceCompat,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] SwitchPreferenceCompat::on_attached_to_hierarchy_long(
  self : SwitchPreferenceCompat,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn SwitchPreferenceCompat::on_attached(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn SwitchPreferenceCompat::on_detached(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn SwitchPreferenceCompat::find_preference_in_hierarchy(
  self : SwitchPreferenceCompat,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn SwitchPreferenceCompat::notify_dependency_change(
  self : SwitchPreferenceCompat,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] SwitchPreferenceCompat::on_dependency_changed(
  self : SwitchPreferenceCompat,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] SwitchPreferenceCompat::on_parent_changed(
  self : SwitchPreferenceCompat,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn SwitchPreferenceCompat::set_dependency(
  self : SwitchPreferenceCompat,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn SwitchPreferenceCompat::dependency(
  self : SwitchPreferenceCompat,
) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn SwitchPreferenceCompat::parent(
  self : SwitchPreferenceCompat,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn SwitchPreferenceCompat::on_prepare_for_removal(
  self : SwitchPreferenceCompat,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchPreferenceCompat::set_default_value(
  self : SwitchPreferenceCompat,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SwitchPreferenceCompat::on_set_initial_value_bool_object(
  self : SwitchPreferenceCompat,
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
pub fn SwitchPreferenceCompat::persist_string(
  self : SwitchPreferenceCompat,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn SwitchPreferenceCompat::get_persisted_string(
  self : SwitchPreferenceCompat,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SwitchPreferenceCompat::persist_string_set(
  self : SwitchPreferenceCompat,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SwitchPreferenceCompat::get_persisted_string_set(
  self : SwitchPreferenceCompat,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn SwitchPreferenceCompat::persist_int(
  self : SwitchPreferenceCompat,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn SwitchPreferenceCompat::get_persisted_int(
  self : SwitchPreferenceCompat,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn SwitchPreferenceCompat::persist_float(
  self : SwitchPreferenceCompat,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn SwitchPreferenceCompat::get_persisted_float(
  self : SwitchPreferenceCompat,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn SwitchPreferenceCompat::persist_long(
  self : SwitchPreferenceCompat,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn SwitchPreferenceCompat::get_persisted_long(
  self : SwitchPreferenceCompat,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn SwitchPreferenceCompat::persist_boolean(
  self : SwitchPreferenceCompat,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn SwitchPreferenceCompat::get_persisted_boolean(
  self : SwitchPreferenceCompat,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn SwitchPreferenceCompat::to_string_(
  self : SwitchPreferenceCompat,
) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SwitchPreferenceCompat::save_hierarchy_state(
  self : SwitchPreferenceCompat,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SwitchPreferenceCompat::restore_hierarchy_state(
  self : SwitchPreferenceCompat,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] SwitchPreferenceCompat::on_initialize_accessibility_node_info(
  self : SwitchPreferenceCompat,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
