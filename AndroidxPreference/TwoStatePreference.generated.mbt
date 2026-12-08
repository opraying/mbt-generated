///|
/// Common base class for preferences that have two selectable states, save a boolean value, and may have dependent preferences that are enabled/disabled based on the current state.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference>
/// java: androidx.preference.TwoStatePreference
pub struct TwoStatePreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TwoStatePreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TwoStatePreference with fn from_jobject(obj) {
  TwoStatePreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for TwoStatePreference with fn static_class_name() {
  Some(b"androidx/preference/TwoStatePreference")
}

///|
pub impl Eq for TwoStatePreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TwoStatePreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TwoStatePreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TwoStatePreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TwoStatePreference with Eq::{equal, not_equal}

///|
pub extend TwoStatePreference with Hash::{hash_combine, hash}

///|
pub extend TwoStatePreference with Show::{output, to_string}

///|
pub impl @debug.Debug for TwoStatePreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TwoStatePreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TwoStatePreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsTwoStatePreference {
  fn as_two_state_preference(Self) -> TwoStatePreference
}

///|
pub impl IsTwoStatePreference for TwoStatePreference with fn as_two_state_preference(
  self,
) {
  self
}

///|
pub extend TwoStatePreference with IsTwoStatePreference::{
  as_two_state_preference,
}

///|
pub impl IsPreference for TwoStatePreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend TwoStatePreference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for TwoStatePreference with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TwoStatePreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for TwoStatePreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TwoStatePreference with @JavaLang.IsObject::{as_object}

///|
let f_two_state_preference__m_checked : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/preference/TwoStatePreference", b"mChecked", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#mChecked>
pub fn TwoStatePreference::get_m_checked(self : TwoStatePreference) -> Bool {
  f_two_state_preference__m_checked.get_bool(self.0)
}

///|
pub fn TwoStatePreference::set_m_checked(
  self : TwoStatePreference,
  value : Bool,
) -> Unit {
  f_two_state_preference__m_checked.set_bool(self.0, value)
}

///|
let m_two_state_preference__disable_dependents_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"getDisableDependentsState", b"()Z",
  false,
)

///|
/// Returns whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getDisableDependentsState()>
pub fn TwoStatePreference::disable_dependents_state(
  self : TwoStatePreference,
) -> Bool {
  let value = m_two_state_preference__disable_dependents_state.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_two_state_preference__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"isChecked", b"()Z", false,
)

///|
/// Returns the checked state.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#isChecked()>
pub fn TwoStatePreference::is_checked(self : TwoStatePreference) -> Bool {
  let value = m_two_state_preference__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_two_state_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#TwoStatePreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] TwoStatePreference::new(
  context : T,
) -> TwoStatePreference {
  let made = m_two_state_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => TwoStatePreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TwoStatePreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_two_state_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#TwoStatePreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TwoStatePreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> TwoStatePreference {
  let args = m_two_state_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_two_state_preference__new_attribute_set.invoke_new(args)
  m_two_state_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TwoStatePreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TwoStatePreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_two_state_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#TwoStatePreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TwoStatePreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> TwoStatePreference {
  let args = m_two_state_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_two_state_preference__new_attribute_set_int.invoke_new(args)
  m_two_state_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TwoStatePreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TwoStatePreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_two_state_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#TwoStatePreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TwoStatePreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> TwoStatePreference {
  let args = m_two_state_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_two_state_preference__new_attribute_set_int_int.invoke_new(args)
  m_two_state_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TwoStatePreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TwoStatePreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_two_state_preference__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"onClick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onClick()>
pub fn TwoStatePreference::on_click(self : TwoStatePreference) -> Unit {
  m_two_state_preference__on_click.invoke_void_0(self.0)
}

///|
let m_two_state_preference__on_get_default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"onGetDefaultValue", b"(Landroid/content/res/TypedArray;I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] TwoStatePreference::on_get_default_value(
  self : TwoStatePreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  let args = m_two_state_preference__on_get_default_value.borrow_args(2)
  let held0 = a.as_typed_array().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_two_state_preference__on_get_default_value.invoke_obj(
    self.0,
    args,
  )
  m_two_state_preference__on_get_default_value.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_two_state_preference__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] TwoStatePreference::on_restore_instance_state(
  self : TwoStatePreference,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_two_state_preference__on_restore_instance_state.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_two_state_preference__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSaveInstanceState()>
pub fn TwoStatePreference::on_save_instance_state(
  self : TwoStatePreference,
) -> @AndroidOs.Parcelable? {
  let value = m_two_state_preference__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_two_state_preference__on_set_initial_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"onSetInitialValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TwoStatePreference::on_set_initial_value(
  self : TwoStatePreference,
  default_value : T,
) -> Unit {
  m_two_state_preference__on_set_initial_value.invoke_void_obj(
    self.0,
    default_value.as_object().as_jobject(),
  )
}

///|
let m_two_state_preference__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setChecked", b"(Z)V", false,
)

///|
/// Sets the checked state and saves it.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setChecked(boolean)>
pub fn TwoStatePreference::set_checked(
  self : TwoStatePreference,
  checked : Bool,
) -> Unit {
  m_two_state_preference__set_checked.invoke_void_bool(self.0, checked)
}

///|
let m_two_state_preference__set_disable_dependents_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setDisableDependentsState", b"(Z)V",
  false,
)

///|
/// Sets whether dependents are disabled when this preference is on (`true`) or when this preference is off (`false`).
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setDisableDependentsState(boolean)>
pub fn TwoStatePreference::set_disable_dependents_state(
  self : TwoStatePreference,
  disable_dependents_state : Bool,
) -> Unit {
  m_two_state_preference__set_disable_dependents_state.invoke_void_bool(
    self.0,
    disable_dependents_state,
  )
}

///|
let m_two_state_preference__set_summary_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setSummaryOff", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TwoStatePreference::set_summary_off(
  self : TwoStatePreference,
  summary : T,
) -> Unit {
  m_two_state_preference__set_summary_off.invoke_void_obj(
    self.0,
    summary.to_char_sequence(),
  )
}

///|
let m_two_state_preference__set_summary_off_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setSummaryOff", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOff(int)>
pub fn TwoStatePreference::set_summary_off_int(
  self : TwoStatePreference,
  summary_res_id : Int32,
) -> Unit {
  m_two_state_preference__set_summary_off_int.invoke_void_i32(
    self.0,
    summary_res_id,
  )
}

///|
let m_two_state_preference__set_summary_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setSummaryOn", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TwoStatePreference::set_summary_on(
  self : TwoStatePreference,
  summary : T,
) -> Unit {
  m_two_state_preference__set_summary_on.invoke_void_obj(
    self.0,
    summary.to_char_sequence(),
  )
}

///|
let m_two_state_preference__set_summary_on_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"setSummaryOn", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#setSummaryOn(int)>
pub fn TwoStatePreference::set_summary_on_int(
  self : TwoStatePreference,
  summary_res_id : Int32,
) -> Unit {
  m_two_state_preference__set_summary_on_int.invoke_void_i32(
    self.0,
    summary_res_id,
  )
}

///|
let m_two_state_preference__should_disable_dependents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"shouldDisableDependents", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#shouldDisableDependents()>
pub fn TwoStatePreference::should_disable_dependents(
  self : TwoStatePreference,
) -> Bool {
  let value = m_two_state_preference__should_disable_dependents.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_two_state_preference__summary_off : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"getSummaryOff", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the summary to be shown when unchecked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOff()>
pub fn TwoStatePreference::summary_off(
  self : TwoStatePreference,
) -> @JavaLang.CharSequence? {
  let value = m_two_state_preference__summary_off.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_two_state_preference__summary_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"getSummaryOn", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the summary to be shown when checked.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#getSummaryOn()>
pub fn TwoStatePreference::summary_on(
  self : TwoStatePreference,
) -> @JavaLang.CharSequence? {
  let value = m_two_state_preference__summary_on.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_two_state_preference__sync_summary_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"syncSummaryView", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(android.view.View)>
pub fn[T : @AndroidView.IsView] TwoStatePreference::sync_summary_view(
  self : TwoStatePreference,
  view : T,
) -> Unit {
  m_two_state_preference__sync_summary_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_two_state_preference__sync_summary_view_preference_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/TwoStatePreference", b"syncSummaryView", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Sync a summary holder contained within holder's sub-hierarchy with the correct summary text.
/// Docs: <https://developer.android.com/reference/androidx/preference/TwoStatePreference#syncSummaryView(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] TwoStatePreference::sync_summary_view_preference_view_holder(
  self : TwoStatePreference,
  holder : T,
) -> Unit {
  m_two_state_preference__sync_summary_view_preference_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TwoStatePreference::cast(
  obj : T,
) -> TwoStatePreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] TwoStatePreference::set_intent(
  self : TwoStatePreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn TwoStatePreference::intent(
  self : TwoStatePreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn TwoStatePreference::set_fragment(
  self : TwoStatePreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn TwoStatePreference::fragment(self : TwoStatePreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] TwoStatePreference::set_preference_data_store(
  self : TwoStatePreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn TwoStatePreference::preference_data_store(
  self : TwoStatePreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn TwoStatePreference::extras(
  self : TwoStatePreference,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn TwoStatePreference::peek_extras(
  self : TwoStatePreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn TwoStatePreference::set_layout_resource(
  self : TwoStatePreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn TwoStatePreference::layout_resource(self : TwoStatePreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn TwoStatePreference::set_widget_layout_resource(
  self : TwoStatePreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn TwoStatePreference::widget_layout_resource(
  self : TwoStatePreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] TwoStatePreference::on_bind_view_holder(
  self : TwoStatePreference,
  holder : T,
) -> Unit {
  self.as_preference().on_bind_view_holder(holder)
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn TwoStatePreference::set_order(
  self : TwoStatePreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn TwoStatePreference::order(self : TwoStatePreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn TwoStatePreference::set_view_id(
  self : TwoStatePreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TwoStatePreference::set_title(
  self : TwoStatePreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn TwoStatePreference::set_title_int(
  self : TwoStatePreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn TwoStatePreference::title(
  self : TwoStatePreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TwoStatePreference::set_icon(
  self : TwoStatePreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn TwoStatePreference::set_icon_int(
  self : TwoStatePreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn TwoStatePreference::icon(
  self : TwoStatePreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn TwoStatePreference::summary(
  self : TwoStatePreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TwoStatePreference::set_summary(
  self : TwoStatePreference,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn TwoStatePreference::set_summary_int(
  self : TwoStatePreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn TwoStatePreference::set_enabled(
  self : TwoStatePreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn TwoStatePreference::is_enabled(self : TwoStatePreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn TwoStatePreference::set_selectable(
  self : TwoStatePreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn TwoStatePreference::is_selectable(self : TwoStatePreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn TwoStatePreference::set_should_disable_view(
  self : TwoStatePreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn TwoStatePreference::should_disable_view(
  self : TwoStatePreference,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn TwoStatePreference::set_visible(
  self : TwoStatePreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn TwoStatePreference::is_visible(self : TwoStatePreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn TwoStatePreference::is_shown(self : TwoStatePreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn TwoStatePreference::set_key(
  self : TwoStatePreference,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn TwoStatePreference::key(self : TwoStatePreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn TwoStatePreference::has_key(self : TwoStatePreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn TwoStatePreference::is_persistent(self : TwoStatePreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn TwoStatePreference::should_persist(self : TwoStatePreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn TwoStatePreference::set_persistent(
  self : TwoStatePreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn TwoStatePreference::set_single_line_title(
  self : TwoStatePreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn TwoStatePreference::is_single_line_title(
  self : TwoStatePreference,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn TwoStatePreference::set_icon_space_reserved(
  self : TwoStatePreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn TwoStatePreference::is_icon_space_reserved(
  self : TwoStatePreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn TwoStatePreference::set_copying_enabled(
  self : TwoStatePreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn TwoStatePreference::is_copying_enabled(
  self : TwoStatePreference,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] TwoStatePreference::set_summary_provider(
  self : TwoStatePreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn TwoStatePreference::summary_provider(
  self : TwoStatePreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TwoStatePreference::call_change_listener(
  self : TwoStatePreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] TwoStatePreference::set_on_preference_change_listener(
  self : TwoStatePreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn TwoStatePreference::on_preference_change_listener(
  self : TwoStatePreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] TwoStatePreference::set_on_preference_click_listener(
  self : TwoStatePreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn TwoStatePreference::on_preference_click_listener(
  self : TwoStatePreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] TwoStatePreference::perform_click_view(
  self : TwoStatePreference,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn TwoStatePreference::perform_click(self : TwoStatePreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn TwoStatePreference::context(
  self : TwoStatePreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn TwoStatePreference::shared_preferences(
  self : TwoStatePreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] TwoStatePreference::compare_to(
  self : TwoStatePreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn TwoStatePreference::notify_changed(self : TwoStatePreference) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn TwoStatePreference::notify_hierarchy_changed(
  self : TwoStatePreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn TwoStatePreference::preference_manager(
  self : TwoStatePreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] TwoStatePreference::on_attached_to_hierarchy(
  self : TwoStatePreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] TwoStatePreference::on_attached_to_hierarchy_long(
  self : TwoStatePreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn TwoStatePreference::on_attached(self : TwoStatePreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn TwoStatePreference::on_detached(self : TwoStatePreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn TwoStatePreference::find_preference_in_hierarchy(
  self : TwoStatePreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn TwoStatePreference::notify_dependency_change(
  self : TwoStatePreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] TwoStatePreference::on_dependency_changed(
  self : TwoStatePreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] TwoStatePreference::on_parent_changed(
  self : TwoStatePreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn TwoStatePreference::set_dependency(
  self : TwoStatePreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn TwoStatePreference::dependency(self : TwoStatePreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn TwoStatePreference::parent(
  self : TwoStatePreference,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn TwoStatePreference::on_prepare_for_removal(
  self : TwoStatePreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TwoStatePreference::set_default_value(
  self : TwoStatePreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TwoStatePreference::on_set_initial_value_bool_object(
  self : TwoStatePreference,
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
pub fn TwoStatePreference::persist_string(
  self : TwoStatePreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn TwoStatePreference::get_persisted_string(
  self : TwoStatePreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] TwoStatePreference::persist_string_set(
  self : TwoStatePreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] TwoStatePreference::get_persisted_string_set(
  self : TwoStatePreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn TwoStatePreference::persist_int(
  self : TwoStatePreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn TwoStatePreference::get_persisted_int(
  self : TwoStatePreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn TwoStatePreference::persist_float(
  self : TwoStatePreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn TwoStatePreference::get_persisted_float(
  self : TwoStatePreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn TwoStatePreference::persist_long(
  self : TwoStatePreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn TwoStatePreference::get_persisted_long(
  self : TwoStatePreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn TwoStatePreference::persist_boolean(
  self : TwoStatePreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn TwoStatePreference::get_persisted_boolean(
  self : TwoStatePreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn TwoStatePreference::to_string_(self : TwoStatePreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TwoStatePreference::save_hierarchy_state(
  self : TwoStatePreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TwoStatePreference::restore_hierarchy_state(
  self : TwoStatePreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] TwoStatePreference::on_initialize_accessibility_node_info(
  self : TwoStatePreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
