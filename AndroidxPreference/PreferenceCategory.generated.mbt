///|
/// A container that is used to group similar `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory>
/// java: androidx.preference.PreferenceCategory
pub struct PreferenceCategory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceCategory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceCategory with fn from_jobject(obj) {
  PreferenceCategory(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceCategory with fn static_class_name() {
  Some(b"androidx/preference/PreferenceCategory")
}

///|
pub impl Eq for PreferenceCategory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceCategory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceCategory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceCategory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceCategory with Eq::{equal, not_equal}

///|
pub extend PreferenceCategory with Hash::{hash_combine, hash}

///|
pub extend PreferenceCategory with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceCategory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceCategory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceCategory with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceCategory {
  fn as_preference_category(Self) -> PreferenceCategory
}

///|
pub impl IsPreferenceCategory for PreferenceCategory with fn as_preference_category(
  self,
) {
  self
}

///|
pub extend PreferenceCategory with IsPreferenceCategory::{
  as_preference_category,
}

///|
pub impl IsPreference for PreferenceCategory with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend PreferenceCategory with IsPreference::{as_preference}

///|
pub impl IsPreferenceGroup for PreferenceCategory with fn as_preference_group(
  self,
) {
  PreferenceGroup::from_jobject(self.0)
}

///|
pub extend PreferenceCategory with IsPreferenceGroup::{as_preference_group}

///|
pub impl @JavaLang.IsComparable for PreferenceCategory with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PreferenceCategory with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for PreferenceCategory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceCategory with @JavaLang.IsObject::{as_object}

///|
let m_preference_category__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#isEnabled()>
pub fn PreferenceCategory::is_enabled(self : PreferenceCategory) -> Bool {
  let value = m_preference_category__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_preference_category__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#PreferenceCategory(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PreferenceCategory::new(
  context : T,
) -> PreferenceCategory {
  let made = m_preference_category__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => PreferenceCategory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceCategory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_category__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#PreferenceCategory(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceCategory::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> PreferenceCategory {
  let args = m_preference_category__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_preference_category__new_attribute_set.invoke_new(args)
  m_preference_category__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceCategory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceCategory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_category__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#PreferenceCategory(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceCategory::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> PreferenceCategory {
  let args = m_preference_category__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_preference_category__new_attribute_set_int.invoke_new(args)
  m_preference_category__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceCategory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceCategory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_category__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#PreferenceCategory(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceCategory::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> PreferenceCategory {
  let args = m_preference_category__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_preference_category__new_attribute_set_int_int.invoke_new(args)
  m_preference_category__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceCategory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceCategory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_category__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceCategory::on_bind_view_holder(
  self : PreferenceCategory,
  holder : T,
) -> Unit {
  m_preference_category__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_preference_category__should_disable_dependents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceCategory", b"shouldDisableDependents", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceCategory#shouldDisableDependents()>
pub fn PreferenceCategory::should_disable_dependents(
  self : PreferenceCategory,
) -> Bool {
  let value = m_preference_category__should_disable_dependents.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceCategory::cast(
  obj : T,
) -> PreferenceCategory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Whether to order the `Preference` children of this group as they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOrderingAsAdded(boolean)>
pub fn PreferenceCategory::set_ordering_as_added(
  self : PreferenceCategory,
  ordering_as_added : Bool,
) -> Unit {
  self.as_preference_group().set_ordering_as_added(ordering_as_added)
}

///|
/// Whether this group is ordering preferences in the order they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isOrderingAsAdded()>
pub fn PreferenceCategory::is_ordering_as_added(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference_group().is_ordering_as_added()
}

///|
/// Sets the maximal number of children that are shown when the preference group is launched where the rest of the children will be hidden.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setInitialExpandedChildrenCount(int)>
pub fn PreferenceCategory::set_initial_expanded_children_count(
  self : PreferenceCategory,
  expanded_count : Int32,
) -> Unit {
  self.as_preference_group().set_initial_expanded_children_count(expanded_count)
}

///|
/// Gets the maximal number of children that are initially shown.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getInitialExpandedChildrenCount()>
pub fn PreferenceCategory::initial_expanded_children_count(
  self : PreferenceCategory,
) -> Int32 {
  self.as_preference_group().initial_expanded_children_count()
}

///|
/// Called by the inflater to add an item to this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addItemFromInflater(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceCategory::add_item_from_inflater(
  self : PreferenceCategory,
  preference : T,
) -> Unit {
  self.as_preference_group().add_item_from_inflater(preference)
}

///|
/// Returns the number of children `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreferenceCount()>
pub fn PreferenceCategory::preference_count(self : PreferenceCategory) -> Int32 {
  self.as_preference_group().preference_count()
}

///|
/// Returns the `Preference` at a particular index.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreference(int)>
pub fn PreferenceCategory::get_preference(
  self : PreferenceCategory,
  index : Int32,
) -> Preference {
  self.as_preference_group().get_preference(index)
}

///|
/// Adds a `Preference` at the correct position based on the preference's order.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceCategory::add_preference(
  self : PreferenceCategory,
  preference : T,
) -> Bool {
  self.as_preference_group().add_preference(preference)
}

///|
/// Removes a `Preference` from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceCategory::remove_preference(
  self : PreferenceCategory,
  preference : T,
) -> Bool {
  self.as_preference_group().remove_preference(preference)
}

///|
/// Recursively finds and removes a `Preference` from this group or a nested group lower down in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreferenceRecursively(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceCategory::remove_preference_recursively(
  self : PreferenceCategory,
  key : T,
) -> Bool {
  self.as_preference_group().remove_preference_recursively(key)
}

///|
/// Removes all `Preference`s from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removeAll()>
pub fn PreferenceCategory::remove_all(self : PreferenceCategory) -> Unit {
  self.as_preference_group().remove_all()
}

///|
/// Prepares a `Preference` to be added to the group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onPrepareAddPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceCategory::on_prepare_add_preference(
  self : PreferenceCategory,
  preference : T,
) -> Bool {
  self.as_preference_group().on_prepare_add_preference(preference)
}

///|
/// Finds a `Preference` based on its key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceCategory::find_preference(
  self : PreferenceCategory,
  key : W,
) -> Preference? {
  self.as_preference_group().find_preference(key)
}

///|
/// Whether this preference group should be shown on the same screen as its contained preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isOnSameScreenAsChildren()>
pub fn PreferenceCategory::is_on_same_screen_as_children(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference_group().is_on_same_screen_as_children()
}

///|
/// Returns true if we're between `#onAttached()` and `#onPrepareForRemoval()`
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isAttached()>
pub fn PreferenceCategory::is_attached(self : PreferenceCategory) -> Bool {
  self.as_preference_group().is_attached()
}

///|
/// Sets the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOnExpandButtonClickListener(androidx.preference.PreferenceGroup.OnExpandButtonClickListener)>
pub fn[T : IsPreferenceGroup_OnExpandButtonClickListener] PreferenceCategory::set_on_expand_button_click_listener(
  self : PreferenceCategory,
  on_expand_button_click_listener : T?,
) -> Unit {
  self
  .as_preference_group()
  .set_on_expand_button_click_listener(on_expand_button_click_listener)
}

///|
/// Returns the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getOnExpandButtonClickListener()>
pub fn PreferenceCategory::on_expand_button_click_listener(
  self : PreferenceCategory,
) -> PreferenceGroup_OnExpandButtonClickListener? {
  self.as_preference_group().on_expand_button_click_listener()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onAttached()>
pub fn PreferenceCategory::on_attached(self : PreferenceCategory) -> Unit {
  self.as_preference_group().on_attached()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onDetached()>
pub fn PreferenceCategory::on_detached(self : PreferenceCategory) -> Unit {
  self.as_preference_group().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#notifyDependencyChange(boolean)>
pub fn PreferenceCategory::notify_dependency_change(
  self : PreferenceCategory,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference_group().notify_dependency_change(disable_dependents)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceCategory::dispatch_save_instance_state(
  self : PreferenceCategory,
  container : T,
) -> Unit {
  self.as_preference_group().dispatch_save_instance_state(container)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceCategory::dispatch_restore_instance_state(
  self : PreferenceCategory,
  container : T,
) -> Unit {
  self.as_preference_group().dispatch_restore_instance_state(container)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onSaveInstanceState()>
pub fn PreferenceCategory::on_save_instance_state(
  self : PreferenceCategory,
) -> @AndroidOs.Parcelable {
  self.as_preference_group().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] PreferenceCategory::on_restore_instance_state(
  self : PreferenceCategory,
  state : T?,
) -> Unit {
  self.as_preference_group().on_restore_instance_state(state)
}

///|
/// Called when a preference is being inflated and the default value attribute needs to be read.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] PreferenceCategory::on_get_default_value(
  self : PreferenceCategory,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_preference().on_get_default_value(a, index)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceCategory::set_intent(
  self : PreferenceCategory,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn PreferenceCategory::intent(
  self : PreferenceCategory,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn PreferenceCategory::set_fragment(
  self : PreferenceCategory,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn PreferenceCategory::fragment(self : PreferenceCategory) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] PreferenceCategory::set_preference_data_store(
  self : PreferenceCategory,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn PreferenceCategory::preference_data_store(
  self : PreferenceCategory,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn PreferenceCategory::extras(
  self : PreferenceCategory,
) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn PreferenceCategory::peek_extras(
  self : PreferenceCategory,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn PreferenceCategory::set_layout_resource(
  self : PreferenceCategory,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn PreferenceCategory::layout_resource(self : PreferenceCategory) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn PreferenceCategory::set_widget_layout_resource(
  self : PreferenceCategory,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn PreferenceCategory::widget_layout_resource(
  self : PreferenceCategory,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn PreferenceCategory::set_order(
  self : PreferenceCategory,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn PreferenceCategory::order(self : PreferenceCategory) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn PreferenceCategory::set_view_id(
  self : PreferenceCategory,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceCategory::set_title(
  self : PreferenceCategory,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn PreferenceCategory::set_title_int(
  self : PreferenceCategory,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn PreferenceCategory::title(
  self : PreferenceCategory,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PreferenceCategory::set_icon(
  self : PreferenceCategory,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn PreferenceCategory::set_icon_int(
  self : PreferenceCategory,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn PreferenceCategory::icon(
  self : PreferenceCategory,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn PreferenceCategory::summary(
  self : PreferenceCategory,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceCategory::set_summary(
  self : PreferenceCategory,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn PreferenceCategory::set_summary_int(
  self : PreferenceCategory,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn PreferenceCategory::set_enabled(
  self : PreferenceCategory,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn PreferenceCategory::set_selectable(
  self : PreferenceCategory,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn PreferenceCategory::is_selectable(self : PreferenceCategory) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn PreferenceCategory::set_should_disable_view(
  self : PreferenceCategory,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn PreferenceCategory::should_disable_view(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn PreferenceCategory::set_visible(
  self : PreferenceCategory,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn PreferenceCategory::is_visible(self : PreferenceCategory) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn PreferenceCategory::is_shown(self : PreferenceCategory) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Processes a click on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onClick()>
pub fn PreferenceCategory::on_click(self : PreferenceCategory) -> Unit {
  self.as_preference().on_click()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn PreferenceCategory::set_key(
  self : PreferenceCategory,
  key : String,
) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn PreferenceCategory::key(self : PreferenceCategory) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn PreferenceCategory::has_key(self : PreferenceCategory) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn PreferenceCategory::is_persistent(self : PreferenceCategory) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn PreferenceCategory::should_persist(self : PreferenceCategory) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn PreferenceCategory::set_persistent(
  self : PreferenceCategory,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn PreferenceCategory::set_single_line_title(
  self : PreferenceCategory,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn PreferenceCategory::is_single_line_title(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn PreferenceCategory::set_icon_space_reserved(
  self : PreferenceCategory,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn PreferenceCategory::is_icon_space_reserved(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn PreferenceCategory::set_copying_enabled(
  self : PreferenceCategory,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn PreferenceCategory::is_copying_enabled(
  self : PreferenceCategory,
) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] PreferenceCategory::set_summary_provider(
  self : PreferenceCategory,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn PreferenceCategory::summary_provider(
  self : PreferenceCategory,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceCategory::call_change_listener(
  self : PreferenceCategory,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] PreferenceCategory::set_on_preference_change_listener(
  self : PreferenceCategory,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn PreferenceCategory::on_preference_change_listener(
  self : PreferenceCategory,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] PreferenceCategory::set_on_preference_click_listener(
  self : PreferenceCategory,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn PreferenceCategory::on_preference_click_listener(
  self : PreferenceCategory,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceCategory::perform_click_view(
  self : PreferenceCategory,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn PreferenceCategory::perform_click(self : PreferenceCategory) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn PreferenceCategory::context(
  self : PreferenceCategory,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn PreferenceCategory::shared_preferences(
  self : PreferenceCategory,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceCategory::compare_to(
  self : PreferenceCategory,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn PreferenceCategory::notify_changed(self : PreferenceCategory) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn PreferenceCategory::notify_hierarchy_changed(
  self : PreferenceCategory,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn PreferenceCategory::preference_manager(
  self : PreferenceCategory,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] PreferenceCategory::on_attached_to_hierarchy(
  self : PreferenceCategory,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] PreferenceCategory::on_attached_to_hierarchy_long(
  self : PreferenceCategory,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn PreferenceCategory::find_preference_in_hierarchy(
  self : PreferenceCategory,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceCategory::on_dependency_changed(
  self : PreferenceCategory,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceCategory::on_parent_changed(
  self : PreferenceCategory,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn PreferenceCategory::set_dependency(
  self : PreferenceCategory,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn PreferenceCategory::dependency(self : PreferenceCategory) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn PreferenceCategory::parent(
  self : PreferenceCategory,
) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn PreferenceCategory::on_prepare_for_removal(
  self : PreferenceCategory,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceCategory::set_default_value(
  self : PreferenceCategory,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceCategory::on_set_initial_value_bool_object(
  self : PreferenceCategory,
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
pub fn[T : @JavaLang.IsObject] PreferenceCategory::on_set_initial_value(
  self : PreferenceCategory,
  default_value : T?,
) -> Unit {
  self.as_preference().on_set_initial_value(default_value)
}

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn PreferenceCategory::persist_string(
  self : PreferenceCategory,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn PreferenceCategory::get_persisted_string(
  self : PreferenceCategory,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceCategory::persist_string_set(
  self : PreferenceCategory,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceCategory::get_persisted_string_set(
  self : PreferenceCategory,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn PreferenceCategory::persist_int(
  self : PreferenceCategory,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn PreferenceCategory::get_persisted_int(
  self : PreferenceCategory,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn PreferenceCategory::persist_float(
  self : PreferenceCategory,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn PreferenceCategory::get_persisted_float(
  self : PreferenceCategory,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn PreferenceCategory::persist_long(
  self : PreferenceCategory,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn PreferenceCategory::get_persisted_long(
  self : PreferenceCategory,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn PreferenceCategory::persist_boolean(
  self : PreferenceCategory,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn PreferenceCategory::get_persisted_boolean(
  self : PreferenceCategory,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn PreferenceCategory::to_string_(self : PreferenceCategory) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceCategory::save_hierarchy_state(
  self : PreferenceCategory,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceCategory::restore_hierarchy_state(
  self : PreferenceCategory,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] PreferenceCategory::on_initialize_accessibility_node_info(
  self : PreferenceCategory,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
