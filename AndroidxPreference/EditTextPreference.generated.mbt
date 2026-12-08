///|
/// A `DialogPreference` that shows a `EditText` in the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference>
/// java: androidx.preference.EditTextPreference
pub struct EditTextPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditTextPreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference with fn from_jobject(obj) {
  EditTextPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference with fn static_class_name() {
  Some(b"androidx/preference/EditTextPreference")
}

///|
pub impl Eq for EditTextPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EditTextPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditTextPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditTextPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditTextPreference with Eq::{equal, not_equal}

///|
pub extend EditTextPreference with Hash::{hash_combine, hash}

///|
pub extend EditTextPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for EditTextPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EditTextPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditTextPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditTextPreference {
  fn as_edit_text_preference(Self) -> EditTextPreference
}

///|
pub impl IsEditTextPreference for EditTextPreference with fn as_edit_text_preference(
  self,
) {
  self
}

///|
pub extend EditTextPreference with IsEditTextPreference::{
  as_edit_text_preference,
}

///|
pub impl IsDialogPreference for EditTextPreference with fn as_dialog_preference(
  self,
) {
  DialogPreference::from_jobject(self.0)
}

///|
pub extend EditTextPreference with IsDialogPreference::{as_dialog_preference}

///|
pub impl IsPreference for EditTextPreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend EditTextPreference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for EditTextPreference with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend EditTextPreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for EditTextPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditTextPreference with @JavaLang.IsObject::{as_object}

///|
let m_edit_text_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#EditTextPreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] EditTextPreference::new(
  context : T,
) -> EditTextPreference {
  let made = m_edit_text_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => EditTextPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditTextPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edit_text_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#EditTextPreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] EditTextPreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> EditTextPreference {
  let args = m_edit_text_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_edit_text_preference__new_attribute_set.invoke_new(args)
  m_edit_text_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EditTextPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditTextPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edit_text_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#EditTextPreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] EditTextPreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> EditTextPreference {
  let args = m_edit_text_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_edit_text_preference__new_attribute_set_int.invoke_new(args)
  m_edit_text_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EditTextPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditTextPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edit_text_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#EditTextPreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] EditTextPreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> EditTextPreference {
  let args = m_edit_text_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_edit_text_preference__new_attribute_set_int_int.invoke_new(args)
  m_edit_text_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => EditTextPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditTextPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_edit_text_preference__on_get_default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"onGetDefaultValue", b"(Landroid/content/res/TypedArray;I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] EditTextPreference::on_get_default_value(
  self : EditTextPreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  let args = m_edit_text_preference__on_get_default_value.borrow_args(2)
  let held0 = a.as_typed_array().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_edit_text_preference__on_get_default_value.invoke_obj(
    self.0,
    args,
  )
  m_edit_text_preference__on_get_default_value.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_edit_text_preference__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] EditTextPreference::on_restore_instance_state(
  self : EditTextPreference,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_edit_text_preference__on_restore_instance_state.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_edit_text_preference__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#onSaveInstanceState()>
pub fn EditTextPreference::on_save_instance_state(
  self : EditTextPreference,
) -> @AndroidOs.Parcelable? {
  let value = m_edit_text_preference__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_edit_text_preference__on_set_initial_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"onSetInitialValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditTextPreference::on_set_initial_value(
  self : EditTextPreference,
  default_value : T,
) -> Unit {
  m_edit_text_preference__on_set_initial_value.invoke_void_obj(
    self.0,
    default_value.as_object().as_jobject(),
  )
}

///|
let m_edit_text_preference__set_on_bind_edit_text_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"setOnBindEditTextListener", b"(Landroidx/preference/EditTextPreference$OnBindEditTextListener;)V",
  false,
)

///|
/// Set an `OnBindEditTextListener` that will be invoked when the corresponding dialog view for this preference is bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#setOnBindEditTextListener(androidx.preference.EditTextPreference.OnBindEditTextListener)>
pub fn[T : IsEditTextPreference_OnBindEditTextListener] EditTextPreference::set_on_bind_edit_text_listener(
  self : EditTextPreference,
  on_bind_edit_text_listener : T?,
) -> Unit {
  let held0 = match on_bind_edit_text_listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_edit_text_preference_on_bind_edit_text_listener().as_jobject()
  }
  m_edit_text_preference__set_on_bind_edit_text_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_edit_text_preference__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"setText", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Saves the text to the current data storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#setText(java.lang.String)>
pub fn EditTextPreference::set_text(
  self : EditTextPreference,
  text : String?,
) -> Unit {
  let args = m_edit_text_preference__set_text.borrow_args(1)
  args.set_string_opt(0, text)
  m_edit_text_preference__set_text.invoke_void(self.0, args)
  args.drop_locals()
  m_edit_text_preference__set_text.release_args()
}

///|
let m_edit_text_preference__should_disable_dependents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"shouldDisableDependents", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#shouldDisableDependents()>
pub fn EditTextPreference::should_disable_dependents(
  self : EditTextPreference,
) -> Bool {
  let value = m_edit_text_preference__should_disable_dependents.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_edit_text_preference__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference", b"getText", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the text from the current data storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference#getText()>
pub fn EditTextPreference::text(self : EditTextPreference) -> String? {
  let value = m_edit_text_preference__text.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] EditTextPreference::cast(
  obj : T,
) -> EditTextPreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the title of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_dialog_title(
  self : EditTextPreference,
  dialog_title : T,
) -> Unit {
  self.as_dialog_preference().set_dialog_title(dialog_title)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(int)>
pub fn EditTextPreference::set_dialog_title_int(
  self : EditTextPreference,
  dialog_title_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_title_int(dialog_title_res_id)
}

///|
/// Returns the title to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogTitle()>
pub fn EditTextPreference::dialog_title(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().dialog_title()
}

///|
/// Sets the message of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_dialog_message(
  self : EditTextPreference,
  dialog_message : T,
) -> Unit {
  self.as_dialog_preference().set_dialog_message(dialog_message)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(int)>
pub fn EditTextPreference::set_dialog_message_int(
  self : EditTextPreference,
  dialog_message_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_message_int(dialog_message_res_id)
}

///|
/// Returns the message to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogMessage()>
pub fn EditTextPreference::dialog_message(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().dialog_message()
}

///|
/// Sets the icon of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] EditTextPreference::set_dialog_icon(
  self : EditTextPreference,
  dialog_icon : T?,
) -> Unit {
  self.as_dialog_preference().set_dialog_icon(dialog_icon)
}

///|
/// Sets the icon (resource ID) of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(int)>
pub fn EditTextPreference::set_dialog_icon_int(
  self : EditTextPreference,
  dialog_icon_res : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_icon_int(dialog_icon_res)
}

///|
/// Returns the icon to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogIcon()>
pub fn EditTextPreference::dialog_icon(
  self : EditTextPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_dialog_preference().dialog_icon()
}

///|
/// Sets the text of the positive button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_positive_button_text(
  self : EditTextPreference,
  positive_button_text : T,
) -> Unit {
  self.as_dialog_preference().set_positive_button_text(positive_button_text)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(int)>
pub fn EditTextPreference::set_positive_button_text_int(
  self : EditTextPreference,
  positive_button_text_res_id : Int32,
) -> Unit {
  self
  .as_dialog_preference()
  .set_positive_button_text_int(positive_button_text_res_id)
}

///|
/// Returns the text of the positive button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getPositiveButtonText()>
pub fn EditTextPreference::positive_button_text(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().positive_button_text()
}

///|
/// Sets the text of the negative button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_negative_button_text(
  self : EditTextPreference,
  negative_button_text : T,
) -> Unit {
  self.as_dialog_preference().set_negative_button_text(negative_button_text)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(int)>
pub fn EditTextPreference::set_negative_button_text_int(
  self : EditTextPreference,
  negative_button_text_res_id : Int32,
) -> Unit {
  self
  .as_dialog_preference()
  .set_negative_button_text_int(negative_button_text_res_id)
}

///|
/// Returns the text of the negative button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getNegativeButtonText()>
pub fn EditTextPreference::negative_button_text(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_dialog_preference().negative_button_text()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown as the content view of subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogLayoutResource(int)>
pub fn EditTextPreference::set_dialog_layout_resource(
  self : EditTextPreference,
  dialog_layout_res_id : Int32,
) -> Unit {
  self.as_dialog_preference().set_dialog_layout_resource(dialog_layout_res_id)
}

///|
/// Returns the layout resource that is used as the content view for subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogLayoutResource()>
pub fn EditTextPreference::dialog_layout_resource(
  self : EditTextPreference,
) -> Int32 {
  self.as_dialog_preference().dialog_layout_resource()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#onClick()>
pub fn EditTextPreference::on_click(self : EditTextPreference) -> Unit {
  self.as_dialog_preference().on_click()
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] EditTextPreference::set_intent(
  self : EditTextPreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn EditTextPreference::intent(
  self : EditTextPreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn EditTextPreference::set_fragment(
  self : EditTextPreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn EditTextPreference::fragment(self : EditTextPreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] EditTextPreference::set_preference_data_store(
  self : EditTextPreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn EditTextPreference::preference_data_store(
  self : EditTextPreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn EditTextPreference::extras(
  self : EditTextPreference,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn EditTextPreference::peek_extras(
  self : EditTextPreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn EditTextPreference::set_layout_resource(
  self : EditTextPreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn EditTextPreference::layout_resource(self : EditTextPreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn EditTextPreference::set_widget_layout_resource(
  self : EditTextPreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn EditTextPreference::widget_layout_resource(
  self : EditTextPreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] EditTextPreference::on_bind_view_holder(
  self : EditTextPreference,
  holder : T,
) -> Unit {
  self.as_preference().on_bind_view_holder(holder)
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn EditTextPreference::set_order(
  self : EditTextPreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn EditTextPreference::order(self : EditTextPreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn EditTextPreference::set_view_id(
  self : EditTextPreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_title(
  self : EditTextPreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn EditTextPreference::set_title_int(
  self : EditTextPreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn EditTextPreference::title(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] EditTextPreference::set_icon(
  self : EditTextPreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn EditTextPreference::set_icon_int(
  self : EditTextPreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn EditTextPreference::icon(
  self : EditTextPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn EditTextPreference::summary(
  self : EditTextPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] EditTextPreference::set_summary(
  self : EditTextPreference,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn EditTextPreference::set_summary_int(
  self : EditTextPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn EditTextPreference::set_enabled(
  self : EditTextPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn EditTextPreference::is_enabled(self : EditTextPreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn EditTextPreference::set_selectable(
  self : EditTextPreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn EditTextPreference::is_selectable(self : EditTextPreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn EditTextPreference::set_should_disable_view(
  self : EditTextPreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn EditTextPreference::should_disable_view(
  self : EditTextPreference,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn EditTextPreference::set_visible(
  self : EditTextPreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn EditTextPreference::is_visible(self : EditTextPreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn EditTextPreference::is_shown(self : EditTextPreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn EditTextPreference::set_key(
  self : EditTextPreference,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn EditTextPreference::key(self : EditTextPreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn EditTextPreference::has_key(self : EditTextPreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn EditTextPreference::is_persistent(self : EditTextPreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn EditTextPreference::should_persist(self : EditTextPreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn EditTextPreference::set_persistent(
  self : EditTextPreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn EditTextPreference::set_single_line_title(
  self : EditTextPreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn EditTextPreference::is_single_line_title(
  self : EditTextPreference,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn EditTextPreference::set_icon_space_reserved(
  self : EditTextPreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn EditTextPreference::is_icon_space_reserved(
  self : EditTextPreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn EditTextPreference::set_copying_enabled(
  self : EditTextPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn EditTextPreference::is_copying_enabled(
  self : EditTextPreference,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] EditTextPreference::set_summary_provider(
  self : EditTextPreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn EditTextPreference::summary_provider(
  self : EditTextPreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditTextPreference::call_change_listener(
  self : EditTextPreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] EditTextPreference::set_on_preference_change_listener(
  self : EditTextPreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn EditTextPreference::on_preference_change_listener(
  self : EditTextPreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] EditTextPreference::set_on_preference_click_listener(
  self : EditTextPreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn EditTextPreference::on_preference_click_listener(
  self : EditTextPreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] EditTextPreference::perform_click_view(
  self : EditTextPreference,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn EditTextPreference::perform_click(self : EditTextPreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn EditTextPreference::context(
  self : EditTextPreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn EditTextPreference::shared_preferences(
  self : EditTextPreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] EditTextPreference::compare_to(
  self : EditTextPreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn EditTextPreference::notify_changed(self : EditTextPreference) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn EditTextPreference::notify_hierarchy_changed(
  self : EditTextPreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn EditTextPreference::preference_manager(
  self : EditTextPreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] EditTextPreference::on_attached_to_hierarchy(
  self : EditTextPreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] EditTextPreference::on_attached_to_hierarchy_long(
  self : EditTextPreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn EditTextPreference::on_attached(self : EditTextPreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn EditTextPreference::on_detached(self : EditTextPreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn EditTextPreference::find_preference_in_hierarchy(
  self : EditTextPreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn EditTextPreference::notify_dependency_change(
  self : EditTextPreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] EditTextPreference::on_dependency_changed(
  self : EditTextPreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] EditTextPreference::on_parent_changed(
  self : EditTextPreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn EditTextPreference::set_dependency(
  self : EditTextPreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn EditTextPreference::dependency(self : EditTextPreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn EditTextPreference::parent(
  self : EditTextPreference,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn EditTextPreference::on_prepare_for_removal(
  self : EditTextPreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditTextPreference::set_default_value(
  self : EditTextPreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditTextPreference::on_set_initial_value_bool_object(
  self : EditTextPreference,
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
pub fn EditTextPreference::persist_string(
  self : EditTextPreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn EditTextPreference::get_persisted_string(
  self : EditTextPreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] EditTextPreference::persist_string_set(
  self : EditTextPreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] EditTextPreference::get_persisted_string_set(
  self : EditTextPreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn EditTextPreference::persist_int(
  self : EditTextPreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn EditTextPreference::get_persisted_int(
  self : EditTextPreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn EditTextPreference::persist_float(
  self : EditTextPreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn EditTextPreference::get_persisted_float(
  self : EditTextPreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn EditTextPreference::persist_long(
  self : EditTextPreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn EditTextPreference::get_persisted_long(
  self : EditTextPreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn EditTextPreference::persist_boolean(
  self : EditTextPreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn EditTextPreference::get_persisted_boolean(
  self : EditTextPreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn EditTextPreference::to_string_(self : EditTextPreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreference::save_hierarchy_state(
  self : EditTextPreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] EditTextPreference::restore_hierarchy_state(
  self : EditTextPreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] EditTextPreference::on_initialize_accessibility_node_info(
  self : EditTextPreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
