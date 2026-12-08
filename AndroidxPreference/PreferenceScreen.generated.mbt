///|
/// A top-level container that represents a settings screen.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen>
/// java: androidx.preference.PreferenceScreen
pub struct PreferenceScreen(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceScreen with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceScreen with fn from_jobject(obj) {
  PreferenceScreen(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceScreen with fn static_class_name() {
  Some(b"androidx/preference/PreferenceScreen")
}

///|
pub impl Eq for PreferenceScreen with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceScreen with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceScreen with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceScreen with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceScreen with Eq::{equal, not_equal}

///|
pub extend PreferenceScreen with Hash::{hash_combine, hash}

///|
pub extend PreferenceScreen with Show::{output, to_string}

///|
pub impl @debug.Debug for PreferenceScreen with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PreferenceScreen",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceScreen with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreferenceScreen {
  fn as_preference_screen(Self) -> PreferenceScreen
}

///|
pub impl IsPreferenceScreen for PreferenceScreen with fn as_preference_screen(
  self,
) {
  self
}

///|
pub extend PreferenceScreen with IsPreferenceScreen::{as_preference_screen}

///|
pub impl IsPreference for PreferenceScreen with fn as_preference(self) {
  Preference::from_jobject(self.0)
}

///|
pub extend PreferenceScreen with IsPreference::{as_preference}

///|
pub impl IsPreferenceGroup for PreferenceScreen with fn as_preference_group(
  self,
) {
  PreferenceGroup::from_jobject(self.0)
}

///|
pub extend PreferenceScreen with IsPreferenceGroup::{as_preference_group}

///|
pub impl @JavaLang.IsComparable for PreferenceScreen with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend PreferenceScreen with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for PreferenceScreen with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceScreen with @JavaLang.IsObject::{as_object}

///|
let m_preference_screen__is_on_same_screen_as_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceScreen", b"isOnSameScreenAsChildren", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen#isOnSameScreenAsChildren()>
pub fn PreferenceScreen::is_on_same_screen_as_children(
  self : PreferenceScreen,
) -> Bool {
  let value = m_preference_screen__is_on_same_screen_as_children.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_preference_screen__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceScreen", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Do NOT use this constructor, use `PreferenceManager#createPreferenceScreen(Context)`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen#PreferenceScreen(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] PreferenceScreen::new(
  context : T0,
  attrs : T1?,
) -> PreferenceScreen {
  let args = m_preference_screen__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_preference_screen__new.invoke_new(args)
  m_preference_screen__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PreferenceScreen::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceScreen::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference_screen__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceScreen", b"onClick", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen#onClick()>
pub fn PreferenceScreen::on_click(self : PreferenceScreen) -> Unit {
  m_preference_screen__on_click.invoke_void_0(self.0)
}

///|
let m_preference_screen__set_should_use_generated_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceScreen", b"setShouldUseGeneratedIds", b"(Z)V",
  false,
)

///|
/// Set whether the adapter created for this screen should attempt to use the preference IDs generated by `PreferenceGroup#addPreference(Preference)` as stable item IDs.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen#setShouldUseGeneratedIds(boolean)>
pub fn PreferenceScreen::set_should_use_generated_ids(
  self : PreferenceScreen,
  should_use_generated_ids : Bool,
) -> Unit {
  m_preference_screen__set_should_use_generated_ids.invoke_void_bool(
    self.0,
    should_use_generated_ids,
  )
}

///|
let m_preference_screen__should_use_generated_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceScreen", b"shouldUseGeneratedIds", b"()Z", false,
)

///|
/// See `#setShouldUseGeneratedIds(boolean)`
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceScreen#shouldUseGeneratedIds()>
pub fn PreferenceScreen::should_use_generated_ids(
  self : PreferenceScreen,
) -> Bool {
  let value = m_preference_screen__should_use_generated_ids.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceScreen::cast(
  obj : T,
) -> PreferenceScreen? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Whether to order the `Preference` children of this group as they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOrderingAsAdded(boolean)>
pub fn PreferenceScreen::set_ordering_as_added(
  self : PreferenceScreen,
  ordering_as_added : Bool,
) -> Unit {
  self.as_preference_group().set_ordering_as_added(ordering_as_added)
}

///|
/// Whether this group is ordering preferences in the order they are added.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isOrderingAsAdded()>
pub fn PreferenceScreen::is_ordering_as_added(self : PreferenceScreen) -> Bool {
  self.as_preference_group().is_ordering_as_added()
}

///|
/// Sets the maximal number of children that are shown when the preference group is launched where the rest of the children will be hidden.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setInitialExpandedChildrenCount(int)>
pub fn PreferenceScreen::set_initial_expanded_children_count(
  self : PreferenceScreen,
  expanded_count : Int32,
) -> Unit {
  self.as_preference_group().set_initial_expanded_children_count(expanded_count)
}

///|
/// Gets the maximal number of children that are initially shown.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getInitialExpandedChildrenCount()>
pub fn PreferenceScreen::initial_expanded_children_count(
  self : PreferenceScreen,
) -> Int32 {
  self.as_preference_group().initial_expanded_children_count()
}

///|
/// Called by the inflater to add an item to this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addItemFromInflater(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceScreen::add_item_from_inflater(
  self : PreferenceScreen,
  preference : T,
) -> Unit {
  self.as_preference_group().add_item_from_inflater(preference)
}

///|
/// Returns the number of children `Preference`s.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreferenceCount()>
pub fn PreferenceScreen::preference_count(self : PreferenceScreen) -> Int32 {
  self.as_preference_group().preference_count()
}

///|
/// Returns the `Preference` at a particular index.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getPreference(int)>
pub fn PreferenceScreen::get_preference(
  self : PreferenceScreen,
  index : Int32,
) -> Preference {
  self.as_preference_group().get_preference(index)
}

///|
/// Adds a `Preference` at the correct position based on the preference's order.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#addPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceScreen::add_preference(
  self : PreferenceScreen,
  preference : T,
) -> Bool {
  self.as_preference_group().add_preference(preference)
}

///|
/// Removes a `Preference` from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceScreen::remove_preference(
  self : PreferenceScreen,
  preference : T,
) -> Bool {
  self.as_preference_group().remove_preference(preference)
}

///|
/// Recursively finds and removes a `Preference` from this group or a nested group lower down in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removePreferenceRecursively(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceScreen::remove_preference_recursively(
  self : PreferenceScreen,
  key : T,
) -> Bool {
  self.as_preference_group().remove_preference_recursively(key)
}

///|
/// Removes all `Preference`s from this group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#removeAll()>
pub fn PreferenceScreen::remove_all(self : PreferenceScreen) -> Unit {
  self.as_preference_group().remove_all()
}

///|
/// Prepares a `Preference` to be added to the group.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onPrepareAddPreference(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceScreen::on_prepare_add_preference(
  self : PreferenceScreen,
  preference : T,
) -> Bool {
  self.as_preference_group().on_prepare_add_preference(preference)
}

///|
/// Finds a `Preference` based on its key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] PreferenceScreen::find_preference(
  self : PreferenceScreen,
  key : W,
) -> Preference? {
  self.as_preference_group().find_preference(key)
}

///|
/// Returns true if we're between `#onAttached()` and `#onPrepareForRemoval()`
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#isAttached()>
pub fn PreferenceScreen::is_attached(self : PreferenceScreen) -> Bool {
  self.as_preference_group().is_attached()
}

///|
/// Sets the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#setOnExpandButtonClickListener(androidx.preference.PreferenceGroup.OnExpandButtonClickListener)>
pub fn[T : IsPreferenceGroup_OnExpandButtonClickListener] PreferenceScreen::set_on_expand_button_click_listener(
  self : PreferenceScreen,
  on_expand_button_click_listener : T?,
) -> Unit {
  self
  .as_preference_group()
  .set_on_expand_button_click_listener(on_expand_button_click_listener)
}

///|
/// Returns the callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#getOnExpandButtonClickListener()>
pub fn PreferenceScreen::on_expand_button_click_listener(
  self : PreferenceScreen,
) -> PreferenceGroup_OnExpandButtonClickListener? {
  self.as_preference_group().on_expand_button_click_listener()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onAttached()>
pub fn PreferenceScreen::on_attached(self : PreferenceScreen) -> Unit {
  self.as_preference_group().on_attached()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onDetached()>
pub fn PreferenceScreen::on_detached(self : PreferenceScreen) -> Unit {
  self.as_preference_group().on_detached()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#notifyDependencyChange(boolean)>
pub fn PreferenceScreen::notify_dependency_change(
  self : PreferenceScreen,
  disable_dependents : Bool,
) -> Unit {
  self.as_preference_group().notify_dependency_change(disable_dependents)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchSaveInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceScreen::dispatch_save_instance_state(
  self : PreferenceScreen,
  container : T,
) -> Unit {
  self.as_preference_group().dispatch_save_instance_state(container)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#dispatchRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceScreen::dispatch_restore_instance_state(
  self : PreferenceScreen,
  container : T,
) -> Unit {
  self.as_preference_group().dispatch_restore_instance_state(container)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onSaveInstanceState()>
pub fn PreferenceScreen::on_save_instance_state(
  self : PreferenceScreen,
) -> @AndroidOs.Parcelable {
  self.as_preference_group().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] PreferenceScreen::on_restore_instance_state(
  self : PreferenceScreen,
  state : T?,
) -> Unit {
  self.as_preference_group().on_restore_instance_state(state)
}

///|
/// Called when a preference is being inflated and the default value attribute needs to be read.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] PreferenceScreen::on_get_default_value(
  self : PreferenceScreen,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  self.as_preference().on_get_default_value(a, index)
}

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] PreferenceScreen::set_intent(
  self : PreferenceScreen,
  intent : T?,
) -> Unit {
  self.as_preference().set_intent(intent)
}

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn PreferenceScreen::intent(
  self : PreferenceScreen,
) -> @AndroidContent.Intent? {
  self.as_preference().intent()
}

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn PreferenceScreen::set_fragment(
  self : PreferenceScreen,
  fragment : String?,
) -> Unit {
  self.as_preference().set_fragment(fragment)
}

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn PreferenceScreen::fragment(self : PreferenceScreen) -> String? {
  self.as_preference().fragment()
}

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] PreferenceScreen::set_preference_data_store(
  self : PreferenceScreen,
  data_store : T?,
) -> Unit {
  self.as_preference().set_preference_data_store(data_store)
}

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn PreferenceScreen::preference_data_store(
  self : PreferenceScreen,
) -> PreferenceDataStore? {
  self.as_preference().preference_data_store()
}

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn PreferenceScreen::extras(self : PreferenceScreen) -> @AndroidOs.Bundle {
  self.as_preference().extras()
}

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn PreferenceScreen::peek_extras(
  self : PreferenceScreen,
) -> @AndroidOs.Bundle? {
  self.as_preference().peek_extras()
}

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn PreferenceScreen::set_layout_resource(
  self : PreferenceScreen,
  layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_layout_resource(layout_res_id)
}

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn PreferenceScreen::layout_resource(self : PreferenceScreen) -> Int32 {
  self.as_preference().layout_resource()
}

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn PreferenceScreen::set_widget_layout_resource(
  self : PreferenceScreen,
  widget_layout_res_id : Int32,
) -> Unit {
  self.as_preference().set_widget_layout_resource(widget_layout_res_id)
}

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn PreferenceScreen::widget_layout_resource(
  self : PreferenceScreen,
) -> Int32 {
  self.as_preference().widget_layout_resource()
}

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] PreferenceScreen::on_bind_view_holder(
  self : PreferenceScreen,
  holder : T,
) -> Unit {
  self.as_preference().on_bind_view_holder(holder)
}

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn PreferenceScreen::set_order(
  self : PreferenceScreen,
  order : Int32,
) -> Unit {
  self.as_preference().set_order(order)
}

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn PreferenceScreen::order(self : PreferenceScreen) -> Int32 {
  self.as_preference().order()
}

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn PreferenceScreen::set_view_id(
  self : PreferenceScreen,
  view_id : Int32,
) -> Unit {
  self.as_preference().set_view_id(view_id)
}

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceScreen::set_title(
  self : PreferenceScreen,
  title : T,
) -> Unit {
  self.as_preference().set_title(title)
}

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn PreferenceScreen::set_title_int(
  self : PreferenceScreen,
  title_res_id : Int32,
) -> Unit {
  self.as_preference().set_title_int(title_res_id)
}

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn PreferenceScreen::title(
  self : PreferenceScreen,
) -> @JavaLang.CharSequence? {
  self.as_preference().title()
}

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] PreferenceScreen::set_icon(
  self : PreferenceScreen,
  icon : T?,
) -> Unit {
  self.as_preference().set_icon(icon)
}

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn PreferenceScreen::set_icon_int(
  self : PreferenceScreen,
  icon_res_id : Int32,
) -> Unit {
  self.as_preference().set_icon_int(icon_res_id)
}

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn PreferenceScreen::icon(
  self : PreferenceScreen,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_preference().icon()
}

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn PreferenceScreen::summary(
  self : PreferenceScreen,
) -> @JavaLang.CharSequence? {
  self.as_preference().summary()
}

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PreferenceScreen::set_summary(
  self : PreferenceScreen,
  summary : T,
) -> Unit {
  self.as_preference().set_summary(summary)
}

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn PreferenceScreen::set_summary_int(
  self : PreferenceScreen,
  summary_res_id : Int32,
) -> Unit {
  self.as_preference().set_summary_int(summary_res_id)
}

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn PreferenceScreen::set_enabled(
  self : PreferenceScreen,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_enabled(enabled)
}

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn PreferenceScreen::is_enabled(self : PreferenceScreen) -> Bool {
  self.as_preference().is_enabled()
}

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn PreferenceScreen::set_selectable(
  self : PreferenceScreen,
  selectable : Bool,
) -> Unit {
  self.as_preference().set_selectable(selectable)
}

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn PreferenceScreen::is_selectable(self : PreferenceScreen) -> Bool {
  self.as_preference().is_selectable()
}

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn PreferenceScreen::set_should_disable_view(
  self : PreferenceScreen,
  should_disable_view : Bool,
) -> Unit {
  self.as_preference().set_should_disable_view(should_disable_view)
}

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn PreferenceScreen::should_disable_view(self : PreferenceScreen) -> Bool {
  self.as_preference().should_disable_view()
}

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn PreferenceScreen::set_visible(
  self : PreferenceScreen,
  visible : Bool,
) -> Unit {
  self.as_preference().set_visible(visible)
}

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn PreferenceScreen::is_visible(self : PreferenceScreen) -> Bool {
  self.as_preference().is_visible()
}

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn PreferenceScreen::is_shown(self : PreferenceScreen) -> Bool {
  self.as_preference().is_shown()
}

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn PreferenceScreen::set_key(self : PreferenceScreen, key : String) -> Unit {
  self.as_preference().set_key(key)
}

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn PreferenceScreen::key(self : PreferenceScreen) -> String? {
  self.as_preference().key()
}

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn PreferenceScreen::has_key(self : PreferenceScreen) -> Bool {
  self.as_preference().has_key()
}

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn PreferenceScreen::is_persistent(self : PreferenceScreen) -> Bool {
  self.as_preference().is_persistent()
}

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn PreferenceScreen::should_persist(self : PreferenceScreen) -> Bool {
  self.as_preference().should_persist()
}

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn PreferenceScreen::set_persistent(
  self : PreferenceScreen,
  persistent : Bool,
) -> Unit {
  self.as_preference().set_persistent(persistent)
}

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn PreferenceScreen::set_single_line_title(
  self : PreferenceScreen,
  single_line_title : Bool,
) -> Unit {
  self.as_preference().set_single_line_title(single_line_title)
}

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn PreferenceScreen::is_single_line_title(self : PreferenceScreen) -> Bool {
  self.as_preference().is_single_line_title()
}

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn PreferenceScreen::set_icon_space_reserved(
  self : PreferenceScreen,
  icon_space_reserved : Bool,
) -> Unit {
  self.as_preference().set_icon_space_reserved(icon_space_reserved)
}

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn PreferenceScreen::is_icon_space_reserved(
  self : PreferenceScreen,
) -> Bool {
  self.as_preference().is_icon_space_reserved()
}

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn PreferenceScreen::set_copying_enabled(
  self : PreferenceScreen,
  enabled : Bool,
) -> Unit {
  self.as_preference().set_copying_enabled(enabled)
}

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn PreferenceScreen::is_copying_enabled(self : PreferenceScreen) -> Bool {
  self.as_preference().is_copying_enabled()
}

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] PreferenceScreen::set_summary_provider(
  self : PreferenceScreen,
  summary_provider : T?,
) -> Unit {
  self.as_preference().set_summary_provider(summary_provider)
}

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn PreferenceScreen::summary_provider(
  self : PreferenceScreen,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  self.as_preference().summary_provider()
}

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceScreen::call_change_listener(
  self : PreferenceScreen,
  new_value : T,
) -> Bool {
  self.as_preference().call_change_listener(new_value)
}

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] PreferenceScreen::set_on_preference_change_listener(
  self : PreferenceScreen,
  on_preference_change_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_change_listener(on_preference_change_listener)
}

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn PreferenceScreen::on_preference_change_listener(
  self : PreferenceScreen,
) -> Preference_OnPreferenceChangeListener? {
  self.as_preference().on_preference_change_listener()
}

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] PreferenceScreen::set_on_preference_click_listener(
  self : PreferenceScreen,
  on_preference_click_listener : T?,
) -> Unit {
  self
  .as_preference()
  .set_on_preference_click_listener(on_preference_click_listener)
}

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn PreferenceScreen::on_preference_click_listener(
  self : PreferenceScreen,
) -> Preference_OnPreferenceClickListener? {
  self.as_preference().on_preference_click_listener()
}

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] PreferenceScreen::perform_click_view(
  self : PreferenceScreen,
  view : T,
) -> Unit {
  self.as_preference().perform_click_view(view)
}

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn PreferenceScreen::perform_click(self : PreferenceScreen) -> Unit {
  self.as_preference().perform_click()
}

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn PreferenceScreen::context(
  self : PreferenceScreen,
) -> @AndroidContent.Context {
  self.as_preference().context()
}

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn PreferenceScreen::shared_preferences(
  self : PreferenceScreen,
) -> @AndroidContent.SharedPreferences? {
  self.as_preference().shared_preferences()
}

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceScreen::compare_to(
  self : PreferenceScreen,
  another : T,
) -> Int32 {
  self.as_preference().compare_to(another)
}

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn PreferenceScreen::notify_changed(self : PreferenceScreen) -> Unit {
  self.as_preference().notify_changed()
}

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn PreferenceScreen::notify_hierarchy_changed(
  self : PreferenceScreen,
) -> Unit {
  self.as_preference().notify_hierarchy_changed()
}

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn PreferenceScreen::preference_manager(
  self : PreferenceScreen,
) -> PreferenceManager? {
  self.as_preference().preference_manager()
}

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] PreferenceScreen::on_attached_to_hierarchy(
  self : PreferenceScreen,
  preference_manager : T,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy(preference_manager)
}

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] PreferenceScreen::on_attached_to_hierarchy_long(
  self : PreferenceScreen,
  preference_manager : T,
  id : Int64,
) -> Unit {
  self.as_preference().on_attached_to_hierarchy_long(preference_manager, id)
}

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn PreferenceScreen::find_preference_in_hierarchy(
  self : PreferenceScreen,
  key : String,
) -> Preference? {
  self.as_preference().find_preference_in_hierarchy(key)
}

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceScreen::on_dependency_changed(
  self : PreferenceScreen,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  self.as_preference().on_dependency_changed(dependency, disable_dependent)
}

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] PreferenceScreen::on_parent_changed(
  self : PreferenceScreen,
  parent : T,
  disable_child : Bool,
) -> Unit {
  self.as_preference().on_parent_changed(parent, disable_child)
}

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn PreferenceScreen::should_disable_dependents(
  self : PreferenceScreen,
) -> Bool {
  self.as_preference().should_disable_dependents()
}

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn PreferenceScreen::set_dependency(
  self : PreferenceScreen,
  dependency_key : String?,
) -> Unit {
  self.as_preference().set_dependency(dependency_key)
}

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn PreferenceScreen::dependency(self : PreferenceScreen) -> String? {
  self.as_preference().dependency()
}

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn PreferenceScreen::parent(self : PreferenceScreen) -> PreferenceGroup? {
  self.as_preference().parent()
}

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn PreferenceScreen::on_prepare_for_removal(
  self : PreferenceScreen,
) -> Unit {
  self.as_preference().on_prepare_for_removal()
}

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceScreen::set_default_value(
  self : PreferenceScreen,
  default_value : T,
) -> Unit {
  self.as_preference().set_default_value(default_value)
}

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PreferenceScreen::on_set_initial_value_bool_object(
  self : PreferenceScreen,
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
pub fn[T : @JavaLang.IsObject] PreferenceScreen::on_set_initial_value(
  self : PreferenceScreen,
  default_value : T?,
) -> Unit {
  self.as_preference().on_set_initial_value(default_value)
}

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn PreferenceScreen::persist_string(
  self : PreferenceScreen,
  value : String,
) -> Bool {
  self.as_preference().persist_string(value)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn PreferenceScreen::get_persisted_string(
  self : PreferenceScreen,
  default_return_value : String,
) -> String? {
  self.as_preference().get_persisted_string(default_return_value)
}

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceScreen::persist_string_set(
  self : PreferenceScreen,
  values : T,
) -> Bool {
  self.as_preference().persist_string_set(values)
}

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] PreferenceScreen::get_persisted_string_set(
  self : PreferenceScreen,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  self.as_preference().get_persisted_string_set(default_return_value)
}

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn PreferenceScreen::persist_int(
  self : PreferenceScreen,
  value : Int32,
) -> Bool {
  self.as_preference().persist_int(value)
}

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn PreferenceScreen::get_persisted_int(
  self : PreferenceScreen,
  default_return_value : Int32,
) -> Int32 {
  self.as_preference().get_persisted_int(default_return_value)
}

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn PreferenceScreen::persist_float(
  self : PreferenceScreen,
  value : Float,
) -> Bool {
  self.as_preference().persist_float(value)
}

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn PreferenceScreen::get_persisted_float(
  self : PreferenceScreen,
  default_return_value : Float,
) -> Float {
  self.as_preference().get_persisted_float(default_return_value)
}

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn PreferenceScreen::persist_long(
  self : PreferenceScreen,
  value : Int64,
) -> Bool {
  self.as_preference().persist_long(value)
}

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn PreferenceScreen::get_persisted_long(
  self : PreferenceScreen,
  default_return_value : Int64,
) -> Int64 {
  self.as_preference().get_persisted_long(default_return_value)
}

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn PreferenceScreen::persist_boolean(
  self : PreferenceScreen,
  value : Bool,
) -> Bool {
  self.as_preference().persist_boolean(value)
}

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn PreferenceScreen::get_persisted_boolean(
  self : PreferenceScreen,
  default_return_value : Bool,
) -> Bool {
  self.as_preference().get_persisted_boolean(default_return_value)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn PreferenceScreen::to_string_(self : PreferenceScreen) -> String {
  self.as_preference().to_string_()
}

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceScreen::save_hierarchy_state(
  self : PreferenceScreen,
  container : T,
) -> Unit {
  self.as_preference().save_hierarchy_state(container)
}

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PreferenceScreen::restore_hierarchy_state(
  self : PreferenceScreen,
  container : T,
) -> Unit {
  self.as_preference().restore_hierarchy_state(container)
}

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] PreferenceScreen::on_initialize_accessibility_node_info(
  self : PreferenceScreen,
  info : T,
) -> Unit {
  self.as_preference().on_initialize_accessibility_node_info(info)
}
