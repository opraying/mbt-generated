///|
/// A container for multiple `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup>
/// java: androidx.preference.PreferenceGroup
pub struct PreferenceGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup with fn from_jobject(obj) {
  PreferenceGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup with fn static_class_name() {
  Some(b"androidx/preference/PreferenceGroup")
}

///|
pub impl Eq for PreferenceGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceGroup with Eq::{equal, not_equal}

///|
pub extend PreferenceGroup with Hash::{hash_combine, hash}

///|
pub extend PreferenceGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceGroup {
  fn as_preference_group(Self) -> PreferenceGroup
}

///|
pub impl IsPreferenceGroup for PreferenceGroup with fn as_preference_group(self) {
  self
}

///|
pub extend PreferenceGroup with IsPreferenceGroup::{as_preference_group}

///|
pub impl IsPreference for PreferenceGroup with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend PreferenceGroup with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for PreferenceGroup with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PreferenceGroup with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for PreferenceGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceGroup with @JavaLang.IsObject::{as_object}

///|
let m_preference_group__add_item_from_inflater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"addItemFromInflater", b"(Landroidx/preference/Preference;)V",
  false,
)

///|
/// Called by the inflater to add an item to this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addItemFromInflater(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup::add_item_from_inflater(
  self : PreferenceGroup,
  preference : T,
) -> Unit {
  m_preference_group__add_item_from_inflater.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
let m_preference_group__add_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"addPreference", b"(Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Adds a `Preference` at the correct position based on the preference's order.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup::add_preference(
  self : PreferenceGroup,
  preference : T,
) -> Bool {
  let value = m_preference_group__add_preference.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_group__dispatch_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"dispatchRestoreInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceGroup::dispatch_restore_instance_state(
  self : PreferenceGroup,
  container : T,
) -> Unit {
  m_preference_group__dispatch_restore_instance_state.invoke_void_obj(
    self.0,
    container.as_bundle().as_jobject(),
  )
}

///|
let m_preference_group__dispatch_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"dispatchSaveInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceGroup::dispatch_save_instance_state(
  self : PreferenceGroup,
  container : T,
) -> Unit {
  m_preference_group__dispatch_save_instance_state.invoke_void_obj(
    self.0,
    container.as_bundle().as_jobject(),
  )
}

///|
let m_preference_group__find_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"findPreference", b"(Ljava/lang/CharSequence;)Landroidx/preference/Preference;",
  false,
)

///|
/// Finds a `Preference` based on its key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceGroup::find_preference(
  self : PreferenceGroup,
  key : W,
) -> Preference? {
  let value = m_preference_group__find_preference.invoke_obj_obj(
    self.0,
    key.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference_group__get_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"getPreference", b"(I)Landroidx/preference/Preference;",
  false,
)

///|
/// Returns the `Preference` at a particular index.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreference(int)>
pub fn PreferenceGroup::get_preference(
  self : PreferenceGroup,
  index : Int32,
) -> Preference {
  let value = m_preference_group__get_preference.invoke_obj_i32(self.0, index)
  match value {
    None => {
      @JniRuntime.abort_null()
      Preference::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Preference::from_jobject(obj)
  }
}

///|
let m_preference_group__initial_expanded_children_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"getInitialExpandedChildrenCount", b"()I",
  false,
)

///|
/// Gets the maximal number of children that are initially shown.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getInitialExpandedChildrenCount()>
pub fn PreferenceGroup::initial_expanded_children_count(
  self : PreferenceGroup,
) -> Int32 {
  let value = m_preference_group__initial_expanded_children_count.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_preference_group__is_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"isAttached", b"()Z", false,
)

///|
/// Returns true if we're between `#onAttached()` and `#onPrepareForRemoval()`
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isAttached()>
pub fn PreferenceGroup::is_attached(self : PreferenceGroup) -> Bool {
  let value = m_preference_group__is_attached.invoke_bool_0(self.0)
  value
}

///|
let m_preference_group__is_on_same_screen_as_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"isOnSameScreenAsChildren", b"()Z", false,
)

///|
/// Whether this preference group should be shown on the same screen as its contained preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isOnSameScreenAsChildren()>
pub fn PreferenceGroup::is_on_same_screen_as_children(
  self : PreferenceGroup,
) -> Bool {
  let value = m_preference_group__is_on_same_screen_as_children.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_group__is_ordering_as_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"isOrderingAsAdded", b"()Z", false,
)

///|
/// Whether this group is ordering preferences in the order they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isOrderingAsAdded()>
pub fn PreferenceGroup::is_ordering_as_added(self : PreferenceGroup) -> Bool {
  let value = m_preference_group__is_ordering_as_added.invoke_bool_0(self.0)
  value
}

///|
let m_preference_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#PreferenceGroup(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceGroup::new(
  context : T0,
  attrs : T1?,
) -> PreferenceGroup {
  let args = m_preference_group__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_preference_group__new.invoke_new(args)
  m_preference_group__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_group__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#PreferenceGroup(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceGroup::new_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> PreferenceGroup {
  let args = m_preference_group__new_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_preference_group__new_int.invoke_new(args)
  m_preference_group__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_group__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#PreferenceGroup(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceGroup::new_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> PreferenceGroup {
  let args = m_preference_group__new_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_preference_group__new_int_int.invoke_new(args)
  m_preference_group__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_group__notify_dependency_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"notifyDependencyChange", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#notifyDependencyChange(boolean)>
pub fn PreferenceGroup::notify_dependency_change(
  self : PreferenceGroup,
  disable_dependents : Bool,
) -> Unit {
  m_preference_group__notify_dependency_change.invoke_void_bool(
    self.0,
    disable_dependents,
  )
}

///|
let m_preference_group__on_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"onAttached", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onAttached()>
pub fn PreferenceGroup::on_attached(self : PreferenceGroup) -> Unit {
  m_preference_group__on_attached.invoke_void_0(self.0)
}

///|
let m_preference_group__on_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"onDetached", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onDetached()>
pub fn PreferenceGroup::on_detached(self : PreferenceGroup) -> Unit {
  m_preference_group__on_detached.invoke_void_0(self.0)
}

///|
let m_preference_group__on_expand_button_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"getOnExpandButtonClickListener", b"()Landroidx/preference/PreferenceGroup$OnExpandButtonClickListener;",
  false,
)

///|
/// Returns the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getOnExpandButtonClickListener()>
pub fn PreferenceGroup::on_expand_button_click_listener(
  self : PreferenceGroup,
) -> PreferenceGroup_OnExpandButtonClickListener? {
  let value = m_preference_group__on_expand_button_click_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(PreferenceGroup_OnExpandButtonClickListener::from_jobject(obj))
  }
}

///|
let m_preference_group__on_prepare_add_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"onPrepareAddPreference", b"(Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Prepares a `Preference` to be added to the group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onPrepareAddPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup::on_prepare_add_preference(
  self : PreferenceGroup,
  preference : T,
) -> Bool {
  let value = m_preference_group__on_prepare_add_preference.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_group__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] PreferenceGroup::on_restore_instance_state(
  self : PreferenceGroup,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_preference_group__on_restore_instance_state.invoke_void_obj(self.0, held0)
}

///|
let m_preference_group__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onSaveInstanceState()>
pub fn PreferenceGroup::on_save_instance_state(
  self : PreferenceGroup,
) -> @AndroidOs.Parcelable {
  let value = m_preference_group__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable::from_jobject(obj)
  }
}

///|
let m_preference_group__preference_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"getPreferenceCount", b"()I", false,
)

///|
/// Returns the number of children `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreferenceCount()>
pub fn PreferenceGroup::preference_count(self : PreferenceGroup) -> Int32 {
  let value = m_preference_group__preference_count.invoke_i32_0(self.0)
  value
}

///|
let m_preference_group__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"removeAll", b"()V", false,
)

///|
/// Removes all `Preference`s from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removeAll()>
pub fn PreferenceGroup::remove_all(self : PreferenceGroup) -> Unit {
  m_preference_group__remove_all.invoke_void_0(self.0)
}

///|
let m_preference_group__remove_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"removePreference", b"(Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Removes a `Preference` from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup::remove_preference(
  self : PreferenceGroup,
  preference : T,
) -> Bool {
  let value = m_preference_group__remove_preference.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_group__remove_preference_recursively : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"removePreferenceRecursively", b"(Ljava/lang/CharSequence;)Z",
  false,
)

///|
/// Recursively finds and removes a `Preference` from this group or a nested group lower down in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreferenceRecursively(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceGroup::remove_preference_recursively(
  self : PreferenceGroup,
  key : T,
) -> Bool {
  let value = m_preference_group__remove_preference_recursively.invoke_bool_obj(
    self.0,
    key.to_char_sequence(),
  )
  value
}

///|
let m_preference_group__set_initial_expanded_children_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"setInitialExpandedChildrenCount", b"(I)V",
  false,
)

///|
/// Sets the maximal number of children that are shown when the preference group is launched where the rest of the children will be hidden.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setInitialExpandedChildrenCount(int)>
pub fn PreferenceGroup::set_initial_expanded_children_count(
  self : PreferenceGroup,
  expanded_count : Int32,
) -> Unit {
  m_preference_group__set_initial_expanded_children_count.invoke_void_i32(
    self.0,
    expanded_count,
  )
}

///|
let m_preference_group__set_on_expand_button_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"setOnExpandButtonClickListener", b"(Landroidx/preference/PreferenceGroup$OnExpandButtonClickListener;)V",
  false,
)

///|
/// Sets the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOnExpandButtonClickListener(androidx.preference.PreferenceGroup.OnExpandButtonClickListener)>
pub fn[T : IsPreferenceGroup_OnExpandButtonClickListener] PreferenceGroup::set_on_expand_button_click_listener(
  self : PreferenceGroup,
  on_expand_button_click_listener : T?,
) -> Unit {
  let held0 = match on_expand_button_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_preference_group_on_expand_button_click_listener().as_jobject()
  }
  m_preference_group__set_on_expand_button_click_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_preference_group__set_ordering_as_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup", b"setOrderingAsAdded", b"(Z)V", false,
)

///|
/// Whether to order the `Preference` children of this group as they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOrderingAsAdded(boolean)>
pub fn PreferenceGroup::set_ordering_as_added(
  self : PreferenceGroup,
  ordering_as_added : Bool,
) -> Unit {
  m_preference_group__set_ordering_as_added.invoke_void_bool(
    self.0,
    ordering_as_added,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceGroup::cast(
  obj : T,
) -> PreferenceGroup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when a preference is being inflated and the default value attribute needs to be read.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] PreferenceGroup::on_get_default_value(
  self : PreferenceGroup,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_preference().on_get_default_value(a, index)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceGroup::set_intent(
  self : PreferenceGroup,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn PreferenceGroup::intent(
  self : PreferenceGroup,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn PreferenceGroup::set_fragment(
  self : PreferenceGroup,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn PreferenceGroup::fragment(self : PreferenceGroup) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] PreferenceGroup::set_preference_data_store(
  self : PreferenceGroup,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn PreferenceGroup::preference_data_store(
  self : PreferenceGroup,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn PreferenceGroup::extras(self : PreferenceGroup) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn PreferenceGroup::peek_extras(
  self : PreferenceGroup,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn PreferenceGroup::set_layout_resource(
  self : PreferenceGroup,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn PreferenceGroup::layout_resource(self : PreferenceGroup) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn PreferenceGroup::set_widget_layout_resource(
  self : PreferenceGroup,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn PreferenceGroup::widget_layout_resource(self : PreferenceGroup) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceGroup::on_bind_view_holder(
  self : PreferenceGroup,
  holder : T,
) -> Unit {
  self.as_preference().on_bind_view_holder(holder)
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn PreferenceGroup::set_order(
  self : PreferenceGroup,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn PreferenceGroup::order(self : PreferenceGroup) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn PreferenceGroup::set_view_id(
  self : PreferenceGroup,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceGroup::set_title(
  self : PreferenceGroup,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn PreferenceGroup::set_title_int(
  self : PreferenceGroup,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn PreferenceGroup::title(
  self : PreferenceGroup,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PreferenceGroup::set_icon(
  self : PreferenceGroup,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn PreferenceGroup::set_icon_int(
  self : PreferenceGroup,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn PreferenceGroup::icon(
  self : PreferenceGroup,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn PreferenceGroup::summary(
  self : PreferenceGroup,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceGroup::set_summary(
  self : PreferenceGroup,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn PreferenceGroup::set_summary_int(
  self : PreferenceGroup,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn PreferenceGroup::set_enabled(
  self : PreferenceGroup,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn PreferenceGroup::is_enabled(self : PreferenceGroup) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn PreferenceGroup::set_selectable(
  self : PreferenceGroup,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn PreferenceGroup::is_selectable(self : PreferenceGroup) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn PreferenceGroup::set_should_disable_view(
  self : PreferenceGroup,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn PreferenceGroup::should_disable_view(self : PreferenceGroup) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn PreferenceGroup::set_visible(
  self : PreferenceGroup,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn PreferenceGroup::is_visible(self : PreferenceGroup) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn PreferenceGroup::is_shown(self : PreferenceGroup) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Processes a click on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onClick()>
pub fn PreferenceGroup::on_click(self : PreferenceGroup) -> Unit {
  self.as_preference().on_click()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn PreferenceGroup::set_key(self : PreferenceGroup, key : String) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn PreferenceGroup::key(self : PreferenceGroup) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn PreferenceGroup::has_key(self : PreferenceGroup) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn PreferenceGroup::is_persistent(self : PreferenceGroup) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn PreferenceGroup::should_persist(self : PreferenceGroup) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn PreferenceGroup::set_persistent(
  self : PreferenceGroup,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn PreferenceGroup::set_single_line_title(
  self : PreferenceGroup,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn PreferenceGroup::is_single_line_title(self : PreferenceGroup) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn PreferenceGroup::set_icon_space_reserved(
  self : PreferenceGroup,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn PreferenceGroup::is_icon_space_reserved(self : PreferenceGroup) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn PreferenceGroup::set_copying_enabled(
  self : PreferenceGroup,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn PreferenceGroup::is_copying_enabled(self : PreferenceGroup) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] PreferenceGroup::set_summary_provider(
  self : PreferenceGroup,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn PreferenceGroup::summary_provider(
  self : PreferenceGroup,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceGroup::call_change_listener(
  self : PreferenceGroup,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] PreferenceGroup::set_on_preference_change_listener(
  self : PreferenceGroup,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn PreferenceGroup::on_preference_change_listener(
  self : PreferenceGroup,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] PreferenceGroup::set_on_preference_click_listener(
  self : PreferenceGroup,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn PreferenceGroup::on_preference_click_listener(
  self : PreferenceGroup,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceGroup::perform_click_view(
  self : PreferenceGroup,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn PreferenceGroup::perform_click(self : PreferenceGroup) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn PreferenceGroup::context(
  self : PreferenceGroup,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn PreferenceGroup::shared_preferences(
  self : PreferenceGroup,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup::compare_to(
  self : PreferenceGroup,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn PreferenceGroup::notify_changed(self : PreferenceGroup) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn PreferenceGroup::notify_hierarchy_changed(
  self : PreferenceGroup,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn PreferenceGroup::preference_manager(
  self : PreferenceGroup,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] PreferenceGroup::on_attached_to_hierarchy(
  self : PreferenceGroup,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] PreferenceGroup::on_attached_to_hierarchy_long(
  self : PreferenceGroup,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn PreferenceGroup::find_preference_in_hierarchy(
  self : PreferenceGroup,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceGroup::on_dependency_changed(
  self : PreferenceGroup,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceGroup::on_parent_changed(
  self : PreferenceGroup,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn PreferenceGroup::should_disable_dependents(
  self : PreferenceGroup,
) -> Bool {
  self.as_preference().should_disable_dependents()
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn PreferenceGroup::set_dependency(
  self : PreferenceGroup,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn PreferenceGroup::dependency(self : PreferenceGroup) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn PreferenceGroup::parent(self : PreferenceGroup) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn PreferenceGroup::on_prepare_for_removal(self : PreferenceGroup) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceGroup::set_default_value(
  self : PreferenceGroup,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceGroup::on_set_initial_value_bool_object(
  self : PreferenceGroup,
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
pub fn[T : @JavaLang.IsObject] PreferenceGroup::on_set_initial_value(
  self : PreferenceGroup,
  default_value : T?,
) -> Unit {
  self.as_preference().on_set_initial_value(default_value)
}

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn PreferenceGroup::persist_string(
  self : PreferenceGroup,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn PreferenceGroup::get_persisted_string(
  self : PreferenceGroup,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceGroup::persist_string_set(
  self : PreferenceGroup,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceGroup::get_persisted_string_set(
  self : PreferenceGroup,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn PreferenceGroup::persist_int(
  self : PreferenceGroup,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn PreferenceGroup::get_persisted_int(
  self : PreferenceGroup,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn PreferenceGroup::persist_float(
  self : PreferenceGroup,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn PreferenceGroup::get_persisted_float(
  self : PreferenceGroup,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn PreferenceGroup::persist_long(
  self : PreferenceGroup,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn PreferenceGroup::get_persisted_long(
  self : PreferenceGroup,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn PreferenceGroup::persist_boolean(
  self : PreferenceGroup,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn PreferenceGroup::get_persisted_boolean(
  self : PreferenceGroup,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn PreferenceGroup::to_string_(self : PreferenceGroup) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceGroup::save_hierarchy_state(
  self : PreferenceGroup,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceGroup::restore_hierarchy_state(
  self : PreferenceGroup,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] PreferenceGroup::on_initialize_accessibility_node_info(
  self : PreferenceGroup,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
