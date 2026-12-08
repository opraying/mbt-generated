///|
/// A base class for `Preference`s that are dialog-based.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference>
/// java: androidx.preference.DialogPreference
pub struct DialogPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogPreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogPreference with fn from_jobject(obj) {
  DialogPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogPreference with fn static_class_name() {
  Some(b"androidx/preference/DialogPreference")
}

///|
pub impl Eq for DialogPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogPreference with Eq::{equal, not_equal}

///|
pub extend DialogPreference with Hash::{hash_combine, hash}

///|
pub extend DialogPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogPreference {
  fn as_dialog_preference(Self) -> DialogPreference
}

///|
pub impl IsDialogPreference for DialogPreference with fn as_dialog_preference(
  self,
) {
  self
}

///|
pub extend DialogPreference with IsDialogPreference::{as_dialog_preference}

///|
pub impl IsPreference for DialogPreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend DialogPreference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for DialogPreference with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DialogPreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for DialogPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogPreference with @JavaLang.IsObject::{as_object}

///|
let m_dialog_preference__dialog_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getDialogIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the icon to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogIcon()>
pub fn DialogPreference::dialog_icon(
  self : DialogPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_dialog_preference__dialog_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_dialog_preference__dialog_layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getDialogLayoutResource", b"()I", false,
)

///|
/// Returns the layout resource that is used as the content view for subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogLayoutResource()>
pub fn DialogPreference::dialog_layout_resource(
  self : DialogPreference,
) -> Int32 {
  let value = m_dialog_preference__dialog_layout_resource.invoke_i32_0(self.0)
  value
}

///|
let m_dialog_preference__dialog_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getDialogMessage", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the message to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogMessage()>
pub fn DialogPreference::dialog_message(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  let value = m_dialog_preference__dialog_message.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_dialog_preference__dialog_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getDialogTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the title to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getDialogTitle()>
pub fn DialogPreference::dialog_title(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  let value = m_dialog_preference__dialog_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_dialog_preference__negative_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getNegativeButtonText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the text of the negative button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getNegativeButtonText()>
pub fn DialogPreference::negative_button_text(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  let value = m_dialog_preference__negative_button_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_dialog_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#DialogPreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DialogPreference::new(
  context : T,
) -> DialogPreference {
  let made = m_dialog_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => DialogPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#DialogPreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DialogPreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> DialogPreference {
  let args = m_dialog_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_dialog_preference__new_attribute_set.invoke_new(args)
  m_dialog_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DialogPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#DialogPreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DialogPreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> DialogPreference {
  let args = m_dialog_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_dialog_preference__new_attribute_set_int.invoke_new(args)
  m_dialog_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DialogPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#DialogPreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] DialogPreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> DialogPreference {
  let args = m_dialog_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_dialog_preference__new_attribute_set_int_int.invoke_new(args)
  m_dialog_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DialogPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialogPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dialog_preference__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"onClick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#onClick()>
pub fn DialogPreference::on_click(self : DialogPreference) -> Unit {
  m_dialog_preference__on_click.invoke_void_0(self.0)
}

///|
let m_dialog_preference__positive_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"getPositiveButtonText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the text of the positive button to be shown on subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#getPositiveButtonText()>
pub fn DialogPreference::positive_button_text(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  let value = m_dialog_preference__positive_button_text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_dialog_preference__set_dialog_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the icon of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DialogPreference::set_dialog_icon(
  self : DialogPreference,
  dialog_icon : T?,
) -> Unit {
  let held0 = match dialog_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_dialog_preference__set_dialog_icon.invoke_void_obj(self.0, held0)
}

///|
let m_dialog_preference__set_dialog_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogIcon", b"(I)V", false,
)

///|
/// Sets the icon (resource ID) of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogIcon(int)>
pub fn DialogPreference::set_dialog_icon_int(
  self : DialogPreference,
  dialog_icon_res : Int32,
) -> Unit {
  m_dialog_preference__set_dialog_icon_int.invoke_void_i32(
    self.0,
    dialog_icon_res,
  )
}

///|
let m_dialog_preference__set_dialog_layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogLayoutResource", b"(I)V", false,
)

///|
/// Sets the layout resource that is inflated as the `View` to be shown as the content view of subsequent dialogs.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogLayoutResource(int)>
pub fn DialogPreference::set_dialog_layout_resource(
  self : DialogPreference,
  dialog_layout_res_id : Int32,
) -> Unit {
  m_dialog_preference__set_dialog_layout_resource.invoke_void_i32(
    self.0,
    dialog_layout_res_id,
  )
}

///|
let m_dialog_preference__set_dialog_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogMessage", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the message of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_dialog_message(
  self : DialogPreference,
  dialog_message : T,
) -> Unit {
  m_dialog_preference__set_dialog_message.invoke_void_obj(
    self.0,
    dialog_message.to_char_sequence(),
  )
}

///|
let m_dialog_preference__set_dialog_message_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogMessage", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogMessage(int)>
pub fn DialogPreference::set_dialog_message_int(
  self : DialogPreference,
  dialog_message_res_id : Int32,
) -> Unit {
  m_dialog_preference__set_dialog_message_int.invoke_void_i32(
    self.0,
    dialog_message_res_id,
  )
}

///|
let m_dialog_preference__set_dialog_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the title of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_dialog_title(
  self : DialogPreference,
  dialog_title : T,
) -> Unit {
  m_dialog_preference__set_dialog_title.invoke_void_obj(
    self.0,
    dialog_title.to_char_sequence(),
  )
}

///|
let m_dialog_preference__set_dialog_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setDialogTitle", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setDialogTitle(int)>
pub fn DialogPreference::set_dialog_title_int(
  self : DialogPreference,
  dialog_title_res_id : Int32,
) -> Unit {
  m_dialog_preference__set_dialog_title_int.invoke_void_i32(
    self.0,
    dialog_title_res_id,
  )
}

///|
let m_dialog_preference__set_negative_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setNegativeButtonText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the text of the negative button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_negative_button_text(
  self : DialogPreference,
  negative_button_text : T,
) -> Unit {
  m_dialog_preference__set_negative_button_text.invoke_void_obj(
    self.0,
    negative_button_text.to_char_sequence(),
  )
}

///|
let m_dialog_preference__set_negative_button_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setNegativeButtonText", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setNegativeButtonText(int)>
pub fn DialogPreference::set_negative_button_text_int(
  self : DialogPreference,
  negative_button_text_res_id : Int32,
) -> Unit {
  m_dialog_preference__set_negative_button_text_int.invoke_void_i32(
    self.0,
    negative_button_text_res_id,
  )
}

///|
let m_dialog_preference__set_positive_button_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setPositiveButtonText", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the text of the positive button of the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_positive_button_text(
  self : DialogPreference,
  positive_button_text : T,
) -> Unit {
  m_dialog_preference__set_positive_button_text.invoke_void_obj(
    self.0,
    positive_button_text.to_char_sequence(),
  )
}

///|
let m_dialog_preference__set_positive_button_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference", b"setPositiveButtonText", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference#setPositiveButtonText(int)>
pub fn DialogPreference::set_positive_button_text_int(
  self : DialogPreference,
  positive_button_text_res_id : Int32,
) -> Unit {
  m_dialog_preference__set_positive_button_text_int.invoke_void_i32(
    self.0,
    positive_button_text_res_id,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogPreference::cast(
  obj : T,
) -> DialogPreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when a preference is being inflated and the default value attribute needs to be read.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] DialogPreference::on_get_default_value(
  self : DialogPreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_preference().on_get_default_value(a, index)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] DialogPreference::set_intent(
  self : DialogPreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn DialogPreference::intent(
  self : DialogPreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn DialogPreference::set_fragment(
  self : DialogPreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn DialogPreference::fragment(self : DialogPreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] DialogPreference::set_preference_data_store(
  self : DialogPreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn DialogPreference::preference_data_store(
  self : DialogPreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn DialogPreference::extras(self : DialogPreference) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn DialogPreference::peek_extras(
  self : DialogPreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn DialogPreference::set_layout_resource(
  self : DialogPreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn DialogPreference::layout_resource(self : DialogPreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn DialogPreference::set_widget_layout_resource(
  self : DialogPreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn DialogPreference::widget_layout_resource(
  self : DialogPreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] DialogPreference::on_bind_view_holder(
  self : DialogPreference,
  holder : T,
) -> Unit {
  self.as_preference().on_bind_view_holder(holder)
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn DialogPreference::set_order(
  self : DialogPreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn DialogPreference::order(self : DialogPreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn DialogPreference::set_view_id(
  self : DialogPreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_title(
  self : DialogPreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn DialogPreference::set_title_int(
  self : DialogPreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn DialogPreference::title(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DialogPreference::set_icon(
  self : DialogPreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn DialogPreference::set_icon_int(
  self : DialogPreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn DialogPreference::icon(
  self : DialogPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn DialogPreference::summary(
  self : DialogPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DialogPreference::set_summary(
  self : DialogPreference,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn DialogPreference::set_summary_int(
  self : DialogPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn DialogPreference::set_enabled(
  self : DialogPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn DialogPreference::is_enabled(self : DialogPreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn DialogPreference::set_selectable(
  self : DialogPreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn DialogPreference::is_selectable(self : DialogPreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn DialogPreference::set_should_disable_view(
  self : DialogPreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn DialogPreference::should_disable_view(self : DialogPreference) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn DialogPreference::set_visible(
  self : DialogPreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn DialogPreference::is_visible(self : DialogPreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn DialogPreference::is_shown(self : DialogPreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn DialogPreference::set_key(self : DialogPreference, key : String) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn DialogPreference::key(self : DialogPreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn DialogPreference::has_key(self : DialogPreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn DialogPreference::is_persistent(self : DialogPreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn DialogPreference::should_persist(self : DialogPreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn DialogPreference::set_persistent(
  self : DialogPreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn DialogPreference::set_single_line_title(
  self : DialogPreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn DialogPreference::is_single_line_title(self : DialogPreference) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn DialogPreference::set_icon_space_reserved(
  self : DialogPreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn DialogPreference::is_icon_space_reserved(
  self : DialogPreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn DialogPreference::set_copying_enabled(
  self : DialogPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn DialogPreference::is_copying_enabled(self : DialogPreference) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] DialogPreference::set_summary_provider(
  self : DialogPreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn DialogPreference::summary_provider(
  self : DialogPreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogPreference::call_change_listener(
  self : DialogPreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] DialogPreference::set_on_preference_change_listener(
  self : DialogPreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn DialogPreference::on_preference_change_listener(
  self : DialogPreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] DialogPreference::set_on_preference_click_listener(
  self : DialogPreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn DialogPreference::on_preference_click_listener(
  self : DialogPreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] DialogPreference::perform_click_view(
  self : DialogPreference,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn DialogPreference::perform_click(self : DialogPreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn DialogPreference::context(
  self : DialogPreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn DialogPreference::shared_preferences(
  self : DialogPreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] DialogPreference::compare_to(
  self : DialogPreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn DialogPreference::notify_changed(self : DialogPreference) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn DialogPreference::notify_hierarchy_changed(
  self : DialogPreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn DialogPreference::preference_manager(
  self : DialogPreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] DialogPreference::on_attached_to_hierarchy(
  self : DialogPreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] DialogPreference::on_attached_to_hierarchy_long(
  self : DialogPreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn DialogPreference::on_attached(self : DialogPreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn DialogPreference::on_detached(self : DialogPreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn DialogPreference::find_preference_in_hierarchy(
  self : DialogPreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn DialogPreference::notify_dependency_change(
  self : DialogPreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] DialogPreference::on_dependency_changed(
  self : DialogPreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] DialogPreference::on_parent_changed(
  self : DialogPreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn DialogPreference::should_disable_dependents(
  self : DialogPreference,
) -> Bool {
  self.as_preference().should_disable_dependents()
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn DialogPreference::set_dependency(
  self : DialogPreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn DialogPreference::dependency(self : DialogPreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn DialogPreference::parent(self : DialogPreference) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn DialogPreference::on_prepare_for_removal(
  self : DialogPreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogPreference::set_default_value(
  self : DialogPreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogPreference::on_set_initial_value_bool_object(
  self : DialogPreference,
  restore_persisted_value : Bool,
  default_value : T,
) -> Unit {
  self
  .as_preference()
  .on_set_initial_value_bool_object(restore_persisted_value, default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DialogPreference::on_set_initial_value(
  self : DialogPreference,
  default_value : T?,
) -> Unit {
  self.as_preference().on_set_initial_value(default_value)
}

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn DialogPreference::persist_string(
  self : DialogPreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn DialogPreference::get_persisted_string(
  self : DialogPreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] DialogPreference::persist_string_set(
  self : DialogPreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] DialogPreference::get_persisted_string_set(
  self : DialogPreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn DialogPreference::persist_int(
  self : DialogPreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn DialogPreference::get_persisted_int(
  self : DialogPreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn DialogPreference::persist_float(
  self : DialogPreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn DialogPreference::get_persisted_float(
  self : DialogPreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn DialogPreference::persist_long(
  self : DialogPreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn DialogPreference::get_persisted_long(
  self : DialogPreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn DialogPreference::persist_boolean(
  self : DialogPreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn DialogPreference::get_persisted_boolean(
  self : DialogPreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn DialogPreference::to_string_(self : DialogPreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogPreference::save_hierarchy_state(
  self : DialogPreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Hook allowing a preference to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSaveInstanceState()>
pub fn DialogPreference::on_save_instance_state(
  self : DialogPreference,
) -> @AndroidOs.Parcelable? {
  self.as_preference().on_save_instance_state()
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DialogPreference::restore_hierarchy_state(
  self : DialogPreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Hook allowing a preference to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] DialogPreference::on_restore_instance_state(
  self : DialogPreference,
  state : T?,
) -> Unit {
  self.as_preference().on_restore_instance_state(state)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] DialogPreference::on_initialize_accessibility_node_info(
  self : DialogPreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
