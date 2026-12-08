///|
/// Preference based on android.preference.SeekBarPreference but uses support preference as a base .
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference>
/// java: androidx.preference.SeekBarPreference
pub struct SeekBarPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SeekBarPreference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SeekBarPreference with fn from_jobject(obj) {
  SeekBarPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for SeekBarPreference with fn static_class_name() {
  Some(b"androidx/preference/SeekBarPreference")
}

///|
pub impl Eq for SeekBarPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SeekBarPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SeekBarPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SeekBarPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SeekBarPreference with Eq::{equal, not_equal}

///|
pub extend SeekBarPreference with Hash::{hash_combine, hash}

///|
pub extend SeekBarPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for SeekBarPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SeekBarPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SeekBarPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsSeekBarPreference {
  fn as_seek_bar_preference(Self) -> SeekBarPreference
}

///|
pub impl IsSeekBarPreference for SeekBarPreference with fn as_seek_bar_preference(
  self,
) {
  self
}

///|
pub extend SeekBarPreference with IsSeekBarPreference::{as_seek_bar_preference}

///|
pub impl IsPreference for SeekBarPreference with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend SeekBarPreference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for SeekBarPreference with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SeekBarPreference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for SeekBarPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SeekBarPreference with @JavaLang.IsObject::{as_object}

///|
let m_seek_bar_preference__is_adjustable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"isAdjustable", b"()Z", false,
)

///|
/// Gets whether the `SeekBar` should respond to the left/right keys.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#isAdjustable()>
pub fn SeekBarPreference::is_adjustable(self : SeekBarPreference) -> Bool {
  let value = m_seek_bar_preference__is_adjustable.invoke_bool_0(self.0)
  value
}

///|
let m_seek_bar_preference__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getMax", b"()I", false,
)

///|
/// Gets the upper bound set on the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getMax()>
pub fn SeekBarPreference::max(self : SeekBarPreference) -> Int32 {
  let value = m_seek_bar_preference__max.invoke_i32_0(self.0)
  value
}

///|
let m_seek_bar_preference__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getMin", b"()I", false,
)

///|
/// Gets the lower bound set on the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getMin()>
pub fn SeekBarPreference::min(self : SeekBarPreference) -> Int32 {
  let value = m_seek_bar_preference__min.invoke_i32_0(self.0)
  value
}

///|
let m_seek_bar_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#SeekBarPreference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] SeekBarPreference::new(
  context : T,
) -> SeekBarPreference {
  let made = m_seek_bar_preference__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => SeekBarPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SeekBarPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_seek_bar_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#SeekBarPreference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SeekBarPreference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> SeekBarPreference {
  let args = m_seek_bar_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_seek_bar_preference__new_attribute_set.invoke_new(args)
  m_seek_bar_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SeekBarPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SeekBarPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_seek_bar_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#SeekBarPreference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SeekBarPreference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> SeekBarPreference {
  let args = m_seek_bar_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_seek_bar_preference__new_attribute_set_int.invoke_new(args)
  m_seek_bar_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SeekBarPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SeekBarPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_seek_bar_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#SeekBarPreference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] SeekBarPreference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> SeekBarPreference {
  let args = m_seek_bar_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_seek_bar_preference__new_attribute_set_int_int.invoke_new(args)
  m_seek_bar_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SeekBarPreference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SeekBarPreference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_seek_bar_preference__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] SeekBarPreference::on_bind_view_holder(
  self : SeekBarPreference,
  holder : T,
) -> Unit {
  m_seek_bar_preference__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_seek_bar_preference__on_get_default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"onGetDefaultValue", b"(Landroid/content/res/TypedArray;I)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] SeekBarPreference::on_get_default_value(
  self : SeekBarPreference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  let args = m_seek_bar_preference__on_get_default_value.borrow_args(2)
  let held0 = a.as_typed_array().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_seek_bar_preference__on_get_default_value.invoke_obj(
    self.0,
    args,
  )
  m_seek_bar_preference__on_get_default_value.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_seek_bar_preference__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] SeekBarPreference::on_restore_instance_state(
  self : SeekBarPreference,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_seek_bar_preference__on_restore_instance_state.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_seek_bar_preference__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#onSaveInstanceState()>
pub fn SeekBarPreference::on_save_instance_state(
  self : SeekBarPreference,
) -> @AndroidOs.Parcelable? {
  let value = m_seek_bar_preference__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_seek_bar_preference__on_set_initial_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"onSetInitialValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SeekBarPreference::on_set_initial_value(
  self : SeekBarPreference,
  default_value : T,
) -> Unit {
  m_seek_bar_preference__on_set_initial_value.invoke_void_obj(
    self.0,
    default_value.as_object().as_jobject(),
  )
}

///|
let m_seek_bar_preference__seek_bar_increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getSeekBarIncrement", b"()I", false,
)

///|
/// Returns the amount of increment change via each arrow key click.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getSeekBarIncrement()>
pub fn SeekBarPreference::seek_bar_increment(self : SeekBarPreference) -> Int32 {
  let value = m_seek_bar_preference__seek_bar_increment.invoke_i32_0(self.0)
  value
}

///|
let m_seek_bar_preference__set_adjustable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setAdjustable", b"(Z)V", false,
)

///|
/// Sets whether the `SeekBar` should respond to the left/right keys.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setAdjustable(boolean)>
pub fn SeekBarPreference::set_adjustable(
  self : SeekBarPreference,
  adjustable : Bool,
) -> Unit {
  m_seek_bar_preference__set_adjustable.invoke_void_bool(self.0, adjustable)
}

///|
let m_seek_bar_preference__set_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setMax", b"(I)V", false,
)

///|
/// Sets the upper bound on the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setMax(int)>
pub fn SeekBarPreference::set_max(
  self : SeekBarPreference,
  max : Int32,
) -> Unit {
  m_seek_bar_preference__set_max.invoke_void_i32(self.0, max)
}

///|
let m_seek_bar_preference__set_min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setMin", b"(I)V", false,
)

///|
/// Sets the lower bound on the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setMin(int)>
pub fn SeekBarPreference::set_min(
  self : SeekBarPreference,
  min : Int32,
) -> Unit {
  m_seek_bar_preference__set_min.invoke_void_i32(self.0, min)
}

///|
let m_seek_bar_preference__set_seek_bar_increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setSeekBarIncrement", b"(I)V", false,
)

///|
/// Sets the increment amount on the `SeekBar` for each arrow key press.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setSeekBarIncrement(int)>
pub fn SeekBarPreference::set_seek_bar_increment(
  self : SeekBarPreference,
  seek_bar_increment : Int32,
) -> Unit {
  m_seek_bar_preference__set_seek_bar_increment.invoke_void_i32(
    self.0,
    seek_bar_increment,
  )
}

///|
let m_seek_bar_preference__set_show_seek_bar_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setShowSeekBarValue", b"(Z)V", false,
)

///|
/// Sets whether the current `SeekBar` value is displayed to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setShowSeekBarValue(boolean)>
pub fn SeekBarPreference::set_show_seek_bar_value(
  self : SeekBarPreference,
  show_seek_bar_value : Bool,
) -> Unit {
  m_seek_bar_preference__set_show_seek_bar_value.invoke_void_bool(
    self.0,
    show_seek_bar_value,
  )
}

///|
let m_seek_bar_preference__set_updates_continuously : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setUpdatesContinuously", b"(Z)V", false,
)

///|
/// Sets whether the `SeekBarPreference` should continuously save the `SeekBar` value while it is being dragged.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setUpdatesContinuously(boolean)>
pub fn SeekBarPreference::set_updates_continuously(
  self : SeekBarPreference,
  updates_continuously : Bool,
) -> Unit {
  m_seek_bar_preference__set_updates_continuously.invoke_void_bool(
    self.0,
    updates_continuously,
  )
}

///|
let m_seek_bar_preference__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"setValue", b"(I)V", false,
)

///|
/// Sets the current progress of the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#setValue(int)>
pub fn SeekBarPreference::set_value(
  self : SeekBarPreference,
  seek_bar_value : Int32,
) -> Unit {
  m_seek_bar_preference__set_value.invoke_void_i32(self.0, seek_bar_value)
}

///|
let m_seek_bar_preference__show_seek_bar_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getShowSeekBarValue", b"()Z", false,
)

///|
/// Gets whether the current `SeekBar` value is displayed to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getShowSeekBarValue()>
pub fn SeekBarPreference::show_seek_bar_value(self : SeekBarPreference) -> Bool {
  let value = m_seek_bar_preference__show_seek_bar_value.invoke_bool_0(self.0)
  value
}

///|
let m_seek_bar_preference__updates_continuously : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getUpdatesContinuously", b"()Z", false,
)

///|
/// Gets whether the `SeekBarPreference` should continuously save the `SeekBar` value while it is being dragged.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getUpdatesContinuously()>
pub fn SeekBarPreference::updates_continuously(
  self : SeekBarPreference,
) -> Bool {
  let value = m_seek_bar_preference__updates_continuously.invoke_bool_0(self.0)
  value
}

///|
let m_seek_bar_preference__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/SeekBarPreference", b"getValue", b"()I", false,
)

///|
/// Gets the current progress of the `SeekBar`.
/// Docs: <https://developer.android.com/reference/androidx/preference/SeekBarPreference#getValue()>
pub fn SeekBarPreference::value(self : SeekBarPreference) -> Int32 {
  let value = m_seek_bar_preference__value.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SeekBarPreference::cast(
  obj : T,
) -> SeekBarPreference? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] SeekBarPreference::set_intent(
  self : SeekBarPreference,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn SeekBarPreference::intent(
  self : SeekBarPreference,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn SeekBarPreference::set_fragment(
  self : SeekBarPreference,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn SeekBarPreference::fragment(self : SeekBarPreference) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] SeekBarPreference::set_preference_data_store(
  self : SeekBarPreference,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn SeekBarPreference::preference_data_store(
  self : SeekBarPreference,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn SeekBarPreference::extras(self : SeekBarPreference) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn SeekBarPreference::peek_extras(
  self : SeekBarPreference,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn SeekBarPreference::set_layout_resource(
  self : SeekBarPreference,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn SeekBarPreference::layout_resource(self : SeekBarPreference) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn SeekBarPreference::set_widget_layout_resource(
  self : SeekBarPreference,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn SeekBarPreference::widget_layout_resource(
  self : SeekBarPreference,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn SeekBarPreference::set_order(
  self : SeekBarPreference,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn SeekBarPreference::order(self : SeekBarPreference) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn SeekBarPreference::set_view_id(
  self : SeekBarPreference,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SeekBarPreference::set_title(
  self : SeekBarPreference,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn SeekBarPreference::set_title_int(
  self : SeekBarPreference,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn SeekBarPreference::title(
  self : SeekBarPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] SeekBarPreference::set_icon(
  self : SeekBarPreference,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn SeekBarPreference::set_icon_int(
  self : SeekBarPreference,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn SeekBarPreference::icon(
  self : SeekBarPreference,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn SeekBarPreference::summary(
  self : SeekBarPreference,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SeekBarPreference::set_summary(
  self : SeekBarPreference,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn SeekBarPreference::set_summary_int(
  self : SeekBarPreference,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn SeekBarPreference::set_enabled(
  self : SeekBarPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn SeekBarPreference::is_enabled(self : SeekBarPreference) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn SeekBarPreference::set_selectable(
  self : SeekBarPreference,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn SeekBarPreference::is_selectable(self : SeekBarPreference) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn SeekBarPreference::set_should_disable_view(
  self : SeekBarPreference,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn SeekBarPreference::should_disable_view(self : SeekBarPreference) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn SeekBarPreference::set_visible(
  self : SeekBarPreference,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn SeekBarPreference::is_visible(self : SeekBarPreference) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn SeekBarPreference::is_shown(self : SeekBarPreference) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Processes a click on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onClick()>
pub fn SeekBarPreference::on_click(self : SeekBarPreference) -> Unit {
  self.as_preference().on_click()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn SeekBarPreference::set_key(
  self : SeekBarPreference,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn SeekBarPreference::key(self : SeekBarPreference) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn SeekBarPreference::has_key(self : SeekBarPreference) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn SeekBarPreference::is_persistent(self : SeekBarPreference) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn SeekBarPreference::should_persist(self : SeekBarPreference) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn SeekBarPreference::set_persistent(
  self : SeekBarPreference,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn SeekBarPreference::set_single_line_title(
  self : SeekBarPreference,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn SeekBarPreference::is_single_line_title(
  self : SeekBarPreference,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn SeekBarPreference::set_icon_space_reserved(
  self : SeekBarPreference,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn SeekBarPreference::is_icon_space_reserved(
  self : SeekBarPreference,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn SeekBarPreference::set_copying_enabled(
  self : SeekBarPreference,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn SeekBarPreference::is_copying_enabled(self : SeekBarPreference) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] SeekBarPreference::set_summary_provider(
  self : SeekBarPreference,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn SeekBarPreference::summary_provider(
  self : SeekBarPreference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SeekBarPreference::call_change_listener(
  self : SeekBarPreference,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] SeekBarPreference::set_on_preference_change_listener(
  self : SeekBarPreference,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn SeekBarPreference::on_preference_change_listener(
  self : SeekBarPreference,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] SeekBarPreference::set_on_preference_click_listener(
  self : SeekBarPreference,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn SeekBarPreference::on_preference_click_listener(
  self : SeekBarPreference,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] SeekBarPreference::perform_click_view(
  self : SeekBarPreference,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn SeekBarPreference::perform_click(self : SeekBarPreference) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn SeekBarPreference::context(
  self : SeekBarPreference,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn SeekBarPreference::shared_preferences(
  self : SeekBarPreference,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] SeekBarPreference::compare_to(
  self : SeekBarPreference,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn SeekBarPreference::notify_changed(self : SeekBarPreference) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn SeekBarPreference::notify_hierarchy_changed(
  self : SeekBarPreference,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn SeekBarPreference::preference_manager(
  self : SeekBarPreference,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] SeekBarPreference::on_attached_to_hierarchy(
  self : SeekBarPreference,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] SeekBarPreference::on_attached_to_hierarchy_long(
  self : SeekBarPreference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn SeekBarPreference::on_attached(self : SeekBarPreference) -> Unit {
  self.as_preference().on_attached()
}

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn SeekBarPreference::on_detached(self : SeekBarPreference) -> Unit {
  self.as_preference().on_detached()
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn SeekBarPreference::find_preference_in_hierarchy(
  self : SeekBarPreference,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn SeekBarPreference::notify_dependency_change(
  self : SeekBarPreference,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference().notify_dependency_change(disable_dependents)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] SeekBarPreference::on_dependency_changed(
  self : SeekBarPreference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] SeekBarPreference::on_parent_changed(
  self : SeekBarPreference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn SeekBarPreference::should_disable_dependents(
  self : SeekBarPreference,
) -> Bool {
  self.as_preference().should_disable_dependents()
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn SeekBarPreference::set_dependency(
  self : SeekBarPreference,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn SeekBarPreference::dependency(self : SeekBarPreference) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn SeekBarPreference::parent(self : SeekBarPreference) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn SeekBarPreference::on_prepare_for_removal(
  self : SeekBarPreference,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SeekBarPreference::set_default_value(
  self : SeekBarPreference,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SeekBarPreference::on_set_initial_value_bool_object(
  self : SeekBarPreference,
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
pub fn SeekBarPreference::persist_string(
  self : SeekBarPreference,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn SeekBarPreference::get_persisted_string(
  self : SeekBarPreference,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SeekBarPreference::persist_string_set(
  self : SeekBarPreference,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] SeekBarPreference::get_persisted_string_set(
  self : SeekBarPreference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn SeekBarPreference::persist_int(
  self : SeekBarPreference,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn SeekBarPreference::get_persisted_int(
  self : SeekBarPreference,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn SeekBarPreference::persist_float(
  self : SeekBarPreference,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn SeekBarPreference::get_persisted_float(
  self : SeekBarPreference,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn SeekBarPreference::persist_long(
  self : SeekBarPreference,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn SeekBarPreference::get_persisted_long(
  self : SeekBarPreference,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn SeekBarPreference::persist_boolean(
  self : SeekBarPreference,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn SeekBarPreference::get_persisted_boolean(
  self : SeekBarPreference,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn SeekBarPreference::to_string_(self : SeekBarPreference) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SeekBarPreference::save_hierarchy_state(
  self : SeekBarPreference,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] SeekBarPreference::restore_hierarchy_state(
  self : SeekBarPreference,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] SeekBarPreference::on_initialize_accessibility_node_info(
  self : SeekBarPreference,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
