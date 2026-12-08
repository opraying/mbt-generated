///|
/// A `ListPreference` that presents the options in a drop down menu rather than a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference>
/// java: androidx.preference.DropDownPreference
pub struct DropDownPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DropDownPreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DropDownPreference with fn from_jobject(obj) {
  DropDownPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for DropDownPreference with fn static_class_name() {
  Some(b"androidx/preference/DropDownPreference")
}

///|
pub impl Eq for DropDownPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DropDownPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DropDownPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DropDownPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DropDownPreference with Eq::{equal, not_equal}

///|
pub extend DropDownPreference with Hash::{hash_combine, hash}

///|
pub extend DropDownPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for DropDownPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DropDownPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DropDownPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsDropDownPreference {
  fn as_drop_down_preference(Self) -> DropDownPreference
}

///|
pub impl IsDropDownPreference for DropDownPreference with fn as_drop_down_preference(
  self,
) {
  self
}

///|
pub extend DropDownPreference with IsDropDownPreference::{
  as_drop_down_preference,
}

///|
pub impl IsDialogPreference for DropDownPreference with fn as_dialog_preference(
  self,
) {
  DialogPreference::from_jobject(self.0)
}

///|
pub extend DropDownPreference with IsDialogPreference::{as_dialog_preference}

///|
pub impl IsListPreference for DropDownPreference with fn as_list_preference(
  self,
) {
  ListPreference::from_jobject(self.0)
}

///|
pub extend DropDownPreference with IsListPreference::{as_list_preference}

///|
pub impl IsPreference for DropDownPreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend DropDownPreference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for DropDownPreference with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DropDownPreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for DropDownPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DropDownPreference with @JavaLang.IsObject::{as_object}

///|
let m_drop_down_preference__create_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"createAdapter", b"()Landroid/widget/ArrayAdapter;",
  false,
)

///|
/// By default, this class uses a simple `ArrayAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#createAdapter()>
pub fn DropDownPreference::create_adapter(
  self : DropDownPreference,
) -> @AndroidWidget.ArrayAdapter[@JniRuntime.JObject] {
  let value = m_drop_down_preference__create_adapter.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.ArrayAdapter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.ArrayAdapter::from_jobject(obj)
  }
}

///|
let m_drop_down_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#DropDownPreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DropDownPreference::new(
  context : T,
) -> DropDownPreference {
  let made = m_drop_down_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => DropDownPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropDownPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_down_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#DropDownPreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DropDownPreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> DropDownPreference {
  let args = m_drop_down_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_drop_down_preference__new_attribute_set.invoke_new(args)
  m_drop_down_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DropDownPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropDownPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_down_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#DropDownPreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DropDownPreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style : Int32,
) -> DropDownPreference {
  let args = m_drop_down_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style)
  let made = m_drop_down_preference__new_attribute_set_int.invoke_new(args)
  m_drop_down_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DropDownPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropDownPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_down_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#DropDownPreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DropDownPreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> DropDownPreference {
  let args = m_drop_down_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_drop_down_preference__new_attribute_set_int_int.invoke_new(args)
  m_drop_down_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DropDownPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropDownPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_down_preference__notify_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"notifyChanged", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#notifyChanged()>
pub fn DropDownPreference::notify_changed(self : DropDownPreference) -> Unit {
  m_drop_down_preference__notify_changed.invoke_void_0(self.0)
}

///|
let m_drop_down_preference__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] DropDownPreference::on_bind_view_holder(
  self : DropDownPreference,
  holder : T,
) -> Unit {
  m_drop_down_preference__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_drop_down_preference__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"onClick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#onClick()>
pub fn DropDownPreference::on_click(self : DropDownPreference) -> Unit {
  m_drop_down_preference__on_click.invoke_void_0(self.0)
}

///|
let m_drop_down_preference__set_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"setEntries", b"([Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#setEntries(java.lang.CharSequence[])>
pub fn DropDownPreference::set_entries(
  self : DropDownPreference,
  entries : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> Unit {
  m_drop_down_preference__set_entries.invoke_void_obj(
    self.0,
    entries.as_jobject(),
  )
}

///|
let m_drop_down_preference__set_value_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DropDownPreference", b"setValueIndex", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DropDownPreference#setValueIndex(int)>
pub fn DropDownPreference::set_value_index(
  self : DropDownPreference,
  index : Int32,
) -> Unit {
  m_drop_down_preference__set_value_index.invoke_void_i32(self.0, index)
}

///|
pub fn[T : @JniRuntime.JavaObject] DropDownPreference::cast(
  obj : T,
) -> DropDownPreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#setEntries(int)>
pub fn DropDownPreference::set_entries_int(
  self : DropDownPreference,
  entries_res_id : Int32,
) -> Unit {
  self.as_list_preference().set_entries_int(entries_res_id)
}

///|
/// The list of entries to be shown in the list in subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#getEntries()>
pub fn DropDownPreference::entries(
  self : DropDownPreference,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_list_preference().entries()
}

///|
/// The array to find the value to save for a preference when an entry from entries is selected.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#setEntryValues(java.lang.CharSequence[])>
pub fn DropDownPreference::set_entry_values(
  self : DropDownPreference,
  entry_values : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> Unit {
  self.as_list_preference().set_entry_values(entry_values)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#setEntryValues(int)>
pub fn DropDownPreference::set_entry_values_int(
  self : DropDownPreference,
  entry_values_res_id : Int32,
) -> Unit {
  self.as_list_preference().set_entry_values_int(entry_values_res_id)
}

///|
/// Returns the array of values to be saved for the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#getEntryValues()>
pub fn DropDownPreference::entry_values(
  self : DropDownPreference,
) -> @JniRuntime.JObjectArray[@JavaLang.CharSequence]? {
  self.as_list_preference().entry_values()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_summary(
  self : DropDownPreference,
  summary : T,
) -> Unit {
  self.as_list_preference().set_summary(summary)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#getSummary()>
pub fn DropDownPreference::summary(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_list_preference().summary()
}

///|
/// Sets the value of the key.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#setValue(java.lang.String)>
pub fn DropDownPreference::set_value(
  self : DropDownPreference,
  value : String,
) -> Unit {
  self.as_list_preference().set_value(value)
}

///|
/// Returns the value of the key.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#getValue()>
pub fn DropDownPreference::value(self : DropDownPreference) -> String? {
  self.as_list_preference().value()
}

///|
/// Returns the entry corresponding to the current value.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#getEntry()>
pub fn DropDownPreference::entry(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_list_preference().entry()
}

///|
/// Returns the index of the given value (in the entry values array).
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#findIndexOfValue(java.lang.String)>
pub fn DropDownPreference::find_index_of_value(
  self : DropDownPreference,
  value : String,
) -> Int32 {
  self.as_list_preference().find_index_of_value(value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] DropDownPreference::on_get_default_value(
  self : DropDownPreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_list_preference().on_get_default_value(a, index)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DropDownPreference::on_set_initial_value(
  self : DropDownPreference,
  default_value : T,
) -> Unit {
  self.as_list_preference().on_set_initial_value(default_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#onSaveInstanceState()>
pub fn DropDownPreference::on_save_instance_state(
  self : DropDownPreference,
) -> @AndroidOs.Parcelable? {
  self.as_list_preference().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] DropDownPreference::on_restore_instance_state(
  self : DropDownPreference,
  state : T?,
) -> Unit {
  self.as_list_preference().on_restore_instance_state(state)
}

///|
/// Sets the title of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_dialog_title(
  self : DropDownPreference,
  dialog_title : T,
) -> Unit {
  self.as_dialog_preference().set_dialog_title(dialog_title)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(int)>
pub fn DropDownPreference::set_dialog_title_int(
  self : DropDownPreference,
  dialog_title_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_title_int(dialog_title_res_id)
}

///|
/// Returns the title to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogTitle()>
pub fn DropDownPreference::dialog_title(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().dialog_title()
}

///|
/// Sets the message of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_dialog_message(
  self : DropDownPreference,
  dialog_message : T,
) -> Unit {
  self.as_dialog_preference().set_dialog_message(dialog_message)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(int)>
pub fn DropDownPreference::set_dialog_message_int(
  self : DropDownPreference,
  dialog_message_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_message_int(dialog_message_res_id)
}

///|
/// Returns the message to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogMessage()>
pub fn DropDownPreference::dialog_message(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().dialog_message()
}

///|
/// Sets the icon of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DropDownPreference::set_dialog_icon(
  self : DropDownPreference,
  dialog_icon : T?,
) -> Unit {
  self.as_dialog_preference().set_dialog_icon(dialog_icon)
}

///|
/// Sets the icon (resource ID) of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(int)>
pub fn DropDownPreference::set_dialog_icon_int(
  self : DropDownPreference,
  dialog_icon_res : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_icon_int(dialog_icon_res)
}

///|
/// Returns the icon to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogIcon()>
pub fn DropDownPreference::dialog_icon(
  self : DropDownPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_dialog_preference().dialog_icon()
}

///|
/// Sets the text of the positive button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_positive_button_text(
  self : DropDownPreference,
  positive_button_text : T,
) -> Unit {
  self.as_dialog_preference().set_positive_button_text(positive_button_text)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(int)>
pub fn DropDownPreference::set_positive_button_text_int(
  self : DropDownPreference,
  positive_button_text_res_id : Int32,
) -> Unit {
  self
  .as_dialog_preference()
  .set_positive_button_text_int(positive_button_text_res_id)
}

///|
/// Returns the text of the positive button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getPositiveButtonText()>
pub fn DropDownPreference::positive_button_text(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().positive_button_text()
}

///|
/// Sets the text of the negative button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_negative_button_text(
  self : DropDownPreference,
  negative_button_text : T,
) -> Unit {
  self.as_dialog_preference().set_negative_button_text(negative_button_text)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(int)>
pub fn DropDownPreference::set_negative_button_text_int(
  self : DropDownPreference,
  negative_button_text_res_id : Int32,
) -> Unit {
  self
  .as_dialog_preference()
  .set_negative_button_text_int(negative_button_text_res_id)
}

///|
/// Returns the text of the negative button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getNegativeButtonText()>
pub fn DropDownPreference::negative_button_text(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().negative_button_text()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown as the content view of subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogLayoutResource(int)>
pub fn DropDownPreference::set_dialog_layout_resource(
  self : DropDownPreference,
  dialog_layout_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_layout_resource(dialog_layout_res_id)
}

///|
/// Returns the layout resource that is used as the content view for subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogLayoutResource()>
pub fn DropDownPreference::dialog_layout_resource(
  self : DropDownPreference,
) -> Int32 {
  self.as_dialog_preference().dialog_layout_resource()
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] DropDownPreference::set_intent(
  self : DropDownPreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn DropDownPreference::intent(
  self : DropDownPreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn DropDownPreference::set_fragment(
  self : DropDownPreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn DropDownPreference::fragment(self : DropDownPreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] DropDownPreference::set_preference_data_store(
  self : DropDownPreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn DropDownPreference::preference_data_store(
  self : DropDownPreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn DropDownPreference::extras(
  self : DropDownPreference,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn DropDownPreference::peek_extras(
  self : DropDownPreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn DropDownPreference::set_layout_resource(
  self : DropDownPreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn DropDownPreference::layout_resource(self : DropDownPreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn DropDownPreference::set_widget_layout_resource(
  self : DropDownPreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn DropDownPreference::widget_layout_resource(
  self : DropDownPreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn DropDownPreference::set_order(
  self : DropDownPreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn DropDownPreference::order(self : DropDownPreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn DropDownPreference::set_view_id(
  self : DropDownPreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DropDownPreference::set_title(
  self : DropDownPreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn DropDownPreference::set_title_int(
  self : DropDownPreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn DropDownPreference::title(
  self : DropDownPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DropDownPreference::set_icon(
  self : DropDownPreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn DropDownPreference::set_icon_int(
  self : DropDownPreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn DropDownPreference::icon(
  self : DropDownPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn DropDownPreference::set_summary_int(
  self : DropDownPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn DropDownPreference::set_enabled(
  self : DropDownPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn DropDownPreference::is_enabled(self : DropDownPreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn DropDownPreference::set_selectable(
  self : DropDownPreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn DropDownPreference::is_selectable(self : DropDownPreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn DropDownPreference::set_should_disable_view(
  self : DropDownPreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn DropDownPreference::should_disable_view(
  self : DropDownPreference,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn DropDownPreference::set_visible(
  self : DropDownPreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn DropDownPreference::is_visible(self : DropDownPreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn DropDownPreference::is_shown(self : DropDownPreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn DropDownPreference::set_key(
  self : DropDownPreference,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn DropDownPreference::key(self : DropDownPreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn DropDownPreference::has_key(self : DropDownPreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn DropDownPreference::is_persistent(self : DropDownPreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn DropDownPreference::should_persist(self : DropDownPreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn DropDownPreference::set_persistent(
  self : DropDownPreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn DropDownPreference::set_single_line_title(
  self : DropDownPreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn DropDownPreference::is_single_line_title(
  self : DropDownPreference,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn DropDownPreference::set_icon_space_reserved(
  self : DropDownPreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn DropDownPreference::is_icon_space_reserved(
  self : DropDownPreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn DropDownPreference::set_copying_enabled(
  self : DropDownPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn DropDownPreference::is_copying_enabled(
  self : DropDownPreference,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] DropDownPreference::set_summary_provider(
  self : DropDownPreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn DropDownPreference::summary_provider(
  self : DropDownPreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DropDownPreference::call_change_listener(
  self : DropDownPreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] DropDownPreference::set_on_preference_change_listener(
  self : DropDownPreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn DropDownPreference::on_preference_change_listener(
  self : DropDownPreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] DropDownPreference::set_on_preference_click_listener(
  self : DropDownPreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn DropDownPreference::on_preference_click_listener(
  self : DropDownPreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] DropDownPreference::perform_click_view(
  self : DropDownPreference,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn DropDownPreference::perform_click(self : DropDownPreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn DropDownPreference::context(
  self : DropDownPreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn DropDownPreference::shared_preferences(
  self : DropDownPreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] DropDownPreference::compare_to(
  self : DropDownPreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn DropDownPreference::notify_hierarchy_changed(
  self : DropDownPreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn DropDownPreference::preference_manager(
  self : DropDownPreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] DropDownPreference::on_attached_to_hierarchy(
  self : DropDownPreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] DropDownPreference::on_attached_to_hierarchy_long(
  self : DropDownPreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn DropDownPreference::on_attached(self : DropDownPreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn DropDownPreference::on_detached(self : DropDownPreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn DropDownPreference::find_preference_in_hierarchy(
  self : DropDownPreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn DropDownPreference::notify_dependency_change(
  self : DropDownPreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] DropDownPreference::on_dependency_changed(
  self : DropDownPreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] DropDownPreference::on_parent_changed(
  self : DropDownPreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn DropDownPreference::should_disable_dependents(
  self : DropDownPreference,
) -> Bool {
  self.as_preference().should_disable_dependents()
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn DropDownPreference::set_dependency(
  self : DropDownPreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn DropDownPreference::dependency(self : DropDownPreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn DropDownPreference::parent(
  self : DropDownPreference,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn DropDownPreference::on_prepare_for_removal(
  self : DropDownPreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DropDownPreference::set_default_value(
  self : DropDownPreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DropDownPreference::on_set_initial_value_bool_object(
  self : DropDownPreference,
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
pub fn DropDownPreference::persist_string(
  self : DropDownPreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn DropDownPreference::get_persisted_string(
  self : DropDownPreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] DropDownPreference::persist_string_set(
  self : DropDownPreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] DropDownPreference::get_persisted_string_set(
  self : DropDownPreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn DropDownPreference::persist_int(
  self : DropDownPreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn DropDownPreference::get_persisted_int(
  self : DropDownPreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn DropDownPreference::persist_float(
  self : DropDownPreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn DropDownPreference::get_persisted_float(
  self : DropDownPreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn DropDownPreference::persist_long(
  self : DropDownPreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn DropDownPreference::get_persisted_long(
  self : DropDownPreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn DropDownPreference::persist_boolean(
  self : DropDownPreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn DropDownPreference::get_persisted_boolean(
  self : DropDownPreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn DropDownPreference::to_string_(self : DropDownPreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DropDownPreference::save_hierarchy_state(
  self : DropDownPreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DropDownPreference::restore_hierarchy_state(
  self : DropDownPreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] DropDownPreference::on_initialize_accessibility_node_info(
  self : DropDownPreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
