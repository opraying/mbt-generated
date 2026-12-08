///|
/// The basic building block that represents an individual setting displayed to a user in the preference hierarchy.
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Landroidx/preference/Preference;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference>
/// java: androidx.preference.Preference
pub struct Preference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Preference with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Preference with fn from_jobject(obj) {
  Preference(obj)
}

///|
pub impl @JniRuntime.JavaObject for Preference with fn static_class_name() {
  Some(b"androidx/preference/Preference")
}

///|
pub impl Eq for Preference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Preference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Preference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preference with Eq::{equal, not_equal}

///|
pub extend Preference with Hash::{hash_combine, hash}

///|
pub extend Preference with Show::{output, to_string}

///|
pub impl @debug.Debug for Preference with fn to_repr(self) {
  @debug.Repr::opaque_("Preference", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Preference with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreference {
  fn as_preference(Self) -> Preference
}

///|
pub impl IsPreference for Preference with fn as_preference(self) {
  self
}

///|
pub extend Preference with IsPreference::{as_preference}

///|
pub impl @JavaLang.IsComparable for Preference with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Preference with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Preference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preference with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#DEFAULT_ORDER>
pub const Preference_DEFAULT_ORDER : Int32 = 2147483647

///|
let m_preference__call_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"callChangeListener", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Call this method after the user changes the preference, but before the internal state is set.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#callChangeListener(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Preference::call_change_listener(
  self : Preference,
  new_value : T,
) -> Bool {
  let value = m_preference__call_change_listener.invoke_bool_obj(
    self.0,
    new_value.as_object().as_jobject(),
  )
  value
}

///|
let m_preference__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"compareTo", b"(Landroidx/preference/Preference;)I",
  false,
)

///|
/// Compares preference objects based on order (if set), otherwise alphabetically on the titles.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#compareTo(androidx.preference.Preference)>
pub fn[T : IsPreference] Preference::compare_to(
  self : Preference,
  another : T,
) -> Int32 {
  let value = m_preference__compare_to.invoke_i32_obj(
    self.0,
    another.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Returns the `Context` of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getContext()>
pub fn Preference::context(self : Preference) -> @AndroidContent.Context {
  let value = m_preference__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_preference__dependency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getDependency", b"()Ljava/lang/String;", false,
)

///|
/// Returns the key of the dependency on this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getDependency()>
pub fn Preference::dependency(self : Preference) -> String? {
  let value = m_preference__dependency.invoke_string_0(self.0)
  value
}

///|
let m_preference__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Return the extras Bundle object associated with this preference, creating a new Bundle if there currently isn't one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getExtras()>
pub fn Preference::extras(self : Preference) -> @AndroidOs.Bundle {
  let value = m_preference__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_preference__find_preference_in_hierarchy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"findPreferenceInHierarchy", b"(Ljava/lang/String;)Landroidx/preference/Preference;",
  false,
)

///|
/// Finds a preference in the entire hierarchy (above or below this preference) with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#findPreferenceInHierarchy(java.lang.String)>
pub fn Preference::find_preference_in_hierarchy(
  self : Preference,
  key : String,
) -> Preference? {
  let args = m_preference__find_preference_in_hierarchy.borrow_args(1)
  args.set_string(0, key)
  let value = m_preference__find_preference_in_hierarchy.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_preference__find_preference_in_hierarchy.release_args()
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
let m_preference__fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getFragment", b"()Ljava/lang/String;", false,
)

///|
/// Return the fragment class name associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getFragment()>
pub fn Preference::fragment(self : Preference) -> String? {
  let value = m_preference__fragment.invoke_string_0(self.0)
  value
}

///|
let m_preference__get_persisted_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedBoolean", b"(Z)Z", false,
)

///|
/// Attempts to get a persisted `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedBoolean(boolean)>
pub fn Preference::get_persisted_boolean(
  self : Preference,
  default_return_value : Bool,
) -> Bool {
  let args = m_preference__get_persisted_boolean.borrow_args(1)
  args.set_bool(0, default_return_value)
  let value = m_preference__get_persisted_boolean.invoke_bool(self.0, args)
  m_preference__get_persisted_boolean.release_args()
  value
}

///|
let m_preference__get_persisted_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedFloat", b"(F)F", false,
)

///|
/// Attempts to get a persisted `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedFloat(float)>
pub fn Preference::get_persisted_float(
  self : Preference,
  default_return_value : Float,
) -> Float {
  let args = m_preference__get_persisted_float.borrow_args(1)
  args.set_f32(0, default_return_value)
  let value = m_preference__get_persisted_float.invoke_f32(self.0, args)
  m_preference__get_persisted_float.release_args()
  value
}

///|
let m_preference__get_persisted_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedInt", b"(I)I", false,
)

///|
/// Attempts to get a persisted `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedInt(int)>
pub fn Preference::get_persisted_int(
  self : Preference,
  default_return_value : Int32,
) -> Int32 {
  let value = m_preference__get_persisted_int.invoke_i32_i32(
    self.0,
    default_return_value,
  )
  value
}

///|
let m_preference__get_persisted_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedLong", b"(J)J", false,
)

///|
/// Attempts to get a persisted `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedLong(long)>
pub fn Preference::get_persisted_long(
  self : Preference,
  default_return_value : Int64,
) -> Int64 {
  let args = m_preference__get_persisted_long.borrow_args(1)
  args.set_i64(0, default_return_value)
  let value = m_preference__get_persisted_long.invoke_i64(self.0, args)
  m_preference__get_persisted_long.release_args()
  value
}

///|
let m_preference__get_persisted_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedString(java.lang.String)>
pub fn Preference::get_persisted_string(
  self : Preference,
  default_return_value : String,
) -> String? {
  let args = m_preference__get_persisted_string.borrow_args(1)
  args.set_string(0, default_return_value)
  let value = m_preference__get_persisted_string.invoke_string(self.0, args)
  args.drop_locals()
  m_preference__get_persisted_string.release_args()
  value
}

///|
let m_preference__get_persisted_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPersistedStringSet", b"(Ljava/util/Set;)Ljava/util/Set;",
  false,
)

///|
/// Attempts to get a persisted set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPersistedStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] Preference::get_persisted_string_set(
  self : Preference,
  default_return_value : T,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_preference__get_persisted_string_set.invoke_obj_obj(
    self.0,
    default_return_value.as_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_preference__has_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"hasKey", b"()Z", false,
)

///|
/// Checks whether this preference has a valid key.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#hasKey()>
pub fn Preference::has_key(self : Preference) -> Bool {
  let value = m_preference__has_key.invoke_bool_0(self.0)
  value
}

///|
let m_preference__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the icon of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIcon()>
pub fn Preference::icon(
  self : Preference,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_preference__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_preference__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getIntent", b"()Landroid/content/Intent;",
  false,
)

///|
/// Return the `Intent` associated with this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getIntent()>
pub fn Preference::intent(self : Preference) -> @AndroidContent.Intent? {
  let value = m_preference__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_preference__is_copying_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isCopyingEnabled", b"()Z", false,
)

///|
/// Returns whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isCopyingEnabled()>
pub fn Preference::is_copying_enabled(self : Preference) -> Bool {
  let value = m_preference__is_copying_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isEnabled", b"()Z", false,
)

///|
/// Checks whether this preference should be enabled in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isEnabled()>
pub fn Preference::is_enabled(self : Preference) -> Bool {
  let value = m_preference__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_icon_space_reserved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isIconSpaceReserved", b"()Z", false,
)

///|
/// Returns whether the space of this preference icon view is reserved.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isIconSpaceReserved()>
pub fn Preference::is_icon_space_reserved(self : Preference) -> Bool {
  let value = m_preference__is_icon_space_reserved.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_persistent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isPersistent", b"()Z", false,
)

///|
/// Checks whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isPersistent()>
pub fn Preference::is_persistent(self : Preference) -> Bool {
  let value = m_preference__is_persistent.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isSelectable", b"()Z", false,
)

///|
/// Checks whether this preference should be selectable in the list.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSelectable()>
pub fn Preference::is_selectable(self : Preference) -> Bool {
  let value = m_preference__is_selectable.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isShown", b"()Z", false,
)

///|
/// Checks whether this preference is shown to the user in the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isShown()>
pub fn Preference::is_shown(self : Preference) -> Bool {
  let value = m_preference__is_shown.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_single_line_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isSingleLineTitle", b"()Z", false,
)

///|
/// Gets whether the title of this preference is constrained to a single line.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isSingleLineTitle()>
pub fn Preference::is_single_line_title(self : Preference) -> Bool {
  let value = m_preference__is_single_line_title.invoke_bool_0(self.0)
  value
}

///|
let m_preference__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"isVisible", b"()Z", false,
)

///|
/// Checks whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#isVisible()>
pub fn Preference::is_visible(self : Preference) -> Bool {
  let value = m_preference__is_visible.invoke_bool_0(self.0)
  value
}

///|
let m_preference__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// Gets the key for this preference, which is also the key used for storing values into `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getKey()>
pub fn Preference::key(self : Preference) -> String? {
  let value = m_preference__key.invoke_string_0(self.0)
  value
}

///|
let m_preference__layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getLayoutResource", b"()I", false,
)

///|
/// Gets the layout resource that will be shown as the `View` for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getLayoutResource()>
pub fn Preference::layout_resource(self : Preference) -> Int32 {
  let value = m_preference__layout_resource.invoke_i32_0(self.0)
  value
}

///|
let m_preference__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Constructor to create a preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#Preference(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Preference::new(
  context : T,
) -> Preference {
  let made = m_preference__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Preference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Constructor that is called when inflating a preference from XML.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#Preference(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Preference::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> Preference {
  let args = m_preference__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_preference__new_attribute_set.invoke_new(args)
  m_preference__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Preference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Perform inflation from XML and apply a class-specific base style.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#Preference(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Preference::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> Preference {
  let args = m_preference__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_preference__new_attribute_set_int.invoke_new(args)
  m_preference__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Preference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Perform inflation from XML and apply a class-specific base style.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#Preference(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Preference::new_attribute_set_int_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Preference {
  let args = m_preference__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_preference__new_attribute_set_int_int.invoke_new(args)
  m_preference__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Preference::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Preference::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_preference__notify_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"notifyChanged", b"()V", false,
)

///|
/// Should be called when the data of this `Preference` has changed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyChanged()>
pub fn Preference::notify_changed(self : Preference) -> Unit {
  m_preference__notify_changed.invoke_void_0(self.0)
}

///|
let m_preference__notify_dependency_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"notifyDependencyChange", b"(Z)V", false,
)

///|
/// Notifies any listening dependents of a change that affects the dependency.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyDependencyChange(boolean)>
pub fn Preference::notify_dependency_change(
  self : Preference,
  disable_dependents : Bool,
) -> Unit {
  m_preference__notify_dependency_change.invoke_void_bool(
    self.0,
    disable_dependents,
  )
}

///|
let m_preference__notify_hierarchy_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"notifyHierarchyChanged", b"()V", false,
)

///|
/// Should be called when a preference has been added/removed from this group, or the ordering should be re-evaluated.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#notifyHierarchyChanged()>
pub fn Preference::notify_hierarchy_changed(self : Preference) -> Unit {
  m_preference__notify_hierarchy_changed.invoke_void_0(self.0)
}

///|
let m_preference__on_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onAttached", b"()V", false,
)

///|
/// Called when the preference hierarchy has been attached to the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttached()>
pub fn Preference::on_attached(self : Preference) -> Unit {
  m_preference__on_attached.invoke_void_0(self.0)
}

///|
let m_preference__on_attached_to_hierarchy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onAttachedToHierarchy", b"(Landroidx/preference/PreferenceManager;)V",
  false,
)

///|
/// Called when this preference has been attached to a preference hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager)>
pub fn[T : IsPreferenceManager] Preference::on_attached_to_hierarchy(
  self : Preference,
  preference_manager : T,
) -> Unit {
  m_preference__on_attached_to_hierarchy.invoke_void_obj(
    self.0,
    preference_manager.as_preference_manager().as_jobject(),
  )
}

///|
let m_preference__on_attached_to_hierarchy_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onAttachedToHierarchy", b"(Landroidx/preference/PreferenceManager;J)V",
  false,
)

///|
/// Called from `PreferenceGroup` to pass in an ID for reuse.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onAttachedToHierarchy(androidx.preference.PreferenceManager,%20long)>
pub fn[T : IsPreferenceManager] Preference::on_attached_to_hierarchy_long(
  self : Preference,
  preference_manager : T,
  id : Int64,
) -> Unit {
  let args = m_preference__on_attached_to_hierarchy_long.borrow_args(2)
  let held0 = preference_manager.as_preference_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, id)
  m_preference__on_attached_to_hierarchy_long.invoke_void(self.0, args)
  m_preference__on_attached_to_hierarchy_long.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference__on_bind_view_holder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onBindViewHolder", b"(Landroidx/preference/PreferenceViewHolder;)V",
  false,
)

///|
/// Binds the created View to the data for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onBindViewHolder(androidx.preference.PreferenceViewHolder)>
pub fn[T : IsPreferenceViewHolder] Preference::on_bind_view_holder(
  self : Preference,
  holder : T,
) -> Unit {
  m_preference__on_bind_view_holder.invoke_void_obj(
    self.0,
    holder.as_preference_view_holder().as_jobject(),
  )
}

///|
let m_preference__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onClick", b"()V", false,
)

///|
/// Processes a click on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onClick()>
pub fn Preference::on_click(self : Preference) -> Unit {
  m_preference__on_click.invoke_void_0(self.0)
}

///|
let m_preference__on_dependency_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onDependencyChanged", b"(Landroidx/preference/Preference;Z)V",
  false,
)

///|
/// Called when the dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDependencyChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] Preference::on_dependency_changed(
  self : Preference,
  dependency : T,
  disable_dependent : Bool,
) -> Unit {
  let args = m_preference__on_dependency_changed.borrow_args(2)
  let held0 = dependency.as_preference().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, disable_dependent)
  m_preference__on_dependency_changed.invoke_void(self.0, args)
  m_preference__on_dependency_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference__on_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onDetached", b"()V", false,
)

///|
/// Called when the preference hierarchy has been detached from the list of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onDetached()>
pub fn Preference::on_detached(self : Preference) -> Unit {
  m_preference__on_detached.invoke_void_0(self.0)
}

///|
let m_preference__on_get_default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onGetDefaultValue", b"(Landroid/content/res/TypedArray;I)Ljava/lang/Object;",
  false,
)

///|
/// Called when a preference is being inflated and the default value attribute needs to be read.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onGetDefaultValue(android.content.res.TypedArray,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] Preference::on_get_default_value(
  self : Preference,
  a : T,
  index : Int32,
) -> @JavaLang.Object? {
  let args = m_preference__on_get_default_value.borrow_args(2)
  let held0 = a.as_typed_array().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_preference__on_get_default_value.invoke_obj(self.0, args)
  m_preference__on_get_default_value.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_preference__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onInitializeAccessibilityNodeInfo", b"(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V",
  false,
)

///|
/// Initializes an `android.view.accessibility.AccessibilityNodeInfo` with information about the View for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onInitializeAccessibilityNodeInfo(androidx.core.view.accessibility.AccessibilityNodeInfoCompat)>
pub fn[T : @AndroidxCoreViewAccessibility.IsAccessibilityNodeInfoCompat] Preference::on_initialize_accessibility_node_info(
  self : Preference,
  info : T,
) -> Unit {
  m_preference__on_initialize_accessibility_node_info.invoke_void_obj(
    self.0,
    info.as_accessibility_node_info_compat().as_jobject(),
  )
}

///|
let m_preference__on_parent_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onParentChanged", b"(Landroidx/preference/Preference;Z)V",
  false,
)

///|
/// Called when the implicit parent dependency changes.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onParentChanged(androidx.preference.Preference,%20boolean)>
pub fn[T : IsPreference] Preference::on_parent_changed(
  self : Preference,
  parent : T,
  disable_child : Bool,
) -> Unit {
  let args = m_preference__on_parent_changed.borrow_args(2)
  let held0 = parent.as_preference().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, disable_child)
  m_preference__on_parent_changed.invoke_void(self.0, args)
  m_preference__on_parent_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_preference__on_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getOnPreferenceChangeListener", b"()Landroidx/preference/Preference$OnPreferenceChangeListener;",
  false,
)

///|
/// Returns the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceChangeListener()>
pub fn Preference::on_preference_change_listener(
  self : Preference,
) -> Preference_OnPreferenceChangeListener? {
  let value = m_preference__on_preference_change_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Preference_OnPreferenceChangeListener::from_jobject(obj))
  }
}

///|
let m_preference__on_preference_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getOnPreferenceClickListener", b"()Landroidx/preference/Preference$OnPreferenceClickListener;",
  false,
)

///|
/// Returns the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOnPreferenceClickListener()>
pub fn Preference::on_preference_click_listener(
  self : Preference,
) -> Preference_OnPreferenceClickListener? {
  let value = m_preference__on_preference_click_listener.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Preference_OnPreferenceClickListener::from_jobject(obj))
  }
}

///|
let m_preference__on_prepare_for_removal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onPrepareForRemoval", b"()V", false,
)

///|
/// Called when this preference is being removed from the hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onPrepareForRemoval()>
pub fn Preference::on_prepare_for_removal(self : Preference) -> Unit {
  m_preference__on_prepare_for_removal.invoke_void_0(self.0)
}

///|
let m_preference__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onRestoreInstanceState", b"(Landroid/os/Parcelable;)V",
  false,
)

///|
/// Hook allowing a preference to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] Preference::on_restore_instance_state(
  self : Preference,
  state : T?,
) -> Unit {
  let held0 = match state {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcelable().as_jobject()
  }
  m_preference__on_restore_instance_state.invoke_void_obj(self.0, held0)
}

///|
let m_preference__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onSaveInstanceState", b"()Landroid/os/Parcelable;",
  false,
)

///|
/// Hook allowing a preference to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSaveInstanceState()>
pub fn Preference::on_save_instance_state(
  self : Preference,
) -> @AndroidOs.Parcelable? {
  let value = m_preference__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_preference__on_set_initial_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onSetInitialValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Preference::on_set_initial_value(
  self : Preference,
  default_value : T?,
) -> Unit {
  let held0 = match default_value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_preference__on_set_initial_value.invoke_void_obj(self.0, held0)
}

///|
let m_preference__on_set_initial_value_bool_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"onSetInitialValue", b"(ZLjava/lang/Object;)V",
  false,
)

///|
/// Implement this to set the initial value of the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#onSetInitialValue(boolean,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Preference::on_set_initial_value_bool_object(
  self : Preference,
  restore_persisted_value : Bool,
  default_value : T,
) -> Unit {
  let args = m_preference__on_set_initial_value_bool_object.borrow_args(2)
  args.set_bool(0, restore_persisted_value)
  let held1 = default_value.as_object().as_jobject()
  args.set_obj(1, held1)
  m_preference__on_set_initial_value_bool_object.invoke_void(self.0, args)
  m_preference__on_set_initial_value_bool_object.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_preference__order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getOrder", b"()I", false,
)

///|
/// Gets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getOrder()>
pub fn Preference::order(self : Preference) -> Int32 {
  let value = m_preference__order.invoke_i32_0(self.0)
  value
}

///|
let m_preference__parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getParent", b"()Landroidx/preference/PreferenceGroup;",
  false,
)

///|
/// Returns the `PreferenceGroup` which is this preference assigned to or `null` if this preference is not assigned to any group or is a root preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getParent()>
pub fn Preference::parent(self : Preference) -> PreferenceGroup? {
  let value = m_preference__parent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceGroup::from_jobject(obj))
  }
}

///|
let m_preference__peek_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"peekExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Return the extras Bundle object associated with this preference, returning `null` if there is not currently one.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#peekExtras()>
pub fn Preference::peek_extras(self : Preference) -> @AndroidOs.Bundle? {
  let value = m_preference__peek_extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_preference__perform_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"performClick", b"()V", false,
)

///|
/// Called when a click should be performed.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick()>
pub fn Preference::perform_click(self : Preference) -> Unit {
  m_preference__perform_click.invoke_void_0(self.0)
}

///|
let m_preference__perform_click_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"performClick", b"(Landroid/view/View;)V",
  false,
)

///|
/// Used by Settings.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#performClick(android.view.View)>
pub fn[T : @AndroidView.IsView] Preference::perform_click_view(
  self : Preference,
  view : T,
) -> Unit {
  m_preference__perform_click_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_preference__persist_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistBoolean", b"(Z)Z", false,
)

///|
/// Attempts to persist a `Boolean` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistBoolean(boolean)>
pub fn Preference::persist_boolean(self : Preference, value : Bool) -> Bool {
  let args = m_preference__persist_boolean.borrow_args(1)
  args.set_bool(0, value)
  let value = m_preference__persist_boolean.invoke_bool(self.0, args)
  m_preference__persist_boolean.release_args()
  value
}

///|
let m_preference__persist_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistFloat", b"(F)Z", false,
)

///|
/// Attempts to persist a `Float` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistFloat(float)>
pub fn Preference::persist_float(self : Preference, value : Float) -> Bool {
  let args = m_preference__persist_float.borrow_args(1)
  args.set_f32(0, value)
  let value = m_preference__persist_float.invoke_bool(self.0, args)
  m_preference__persist_float.release_args()
  value
}

///|
let m_preference__persist_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistInt", b"(I)Z", false,
)

///|
/// Attempts to persist an `Integer` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistInt(int)>
pub fn Preference::persist_int(self : Preference, value : Int32) -> Bool {
  let value = m_preference__persist_int.invoke_bool_i32(self.0, value)
  value
}

///|
let m_preference__persist_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistLong", b"(J)Z", false,
)

///|
/// Attempts to persist a `Long` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistLong(long)>
pub fn Preference::persist_long(self : Preference, value : Int64) -> Bool {
  let args = m_preference__persist_long.borrow_args(1)
  args.set_i64(0, value)
  let value = m_preference__persist_long.invoke_bool(self.0, args)
  m_preference__persist_long.release_args()
  value
}

///|
let m_preference__persist_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistString", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Attempts to persist a `String` if this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistString(java.lang.String)>
pub fn Preference::persist_string(self : Preference, value : String) -> Bool {
  let args = m_preference__persist_string.borrow_args(1)
  args.set_string(0, value)
  let value = m_preference__persist_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_preference__persist_string.release_args()
  value
}

///|
let m_preference__persist_string_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"persistStringSet", b"(Ljava/util/Set;)Z",
  false,
)

///|
/// Attempts to persist a set of Strings if this preference is persistent.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#persistStringSet(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] Preference::persist_string_set(
  self : Preference,
  values : T,
) -> Bool {
  let value = m_preference__persist_string_set.invoke_bool_obj(
    self.0,
    values.as_set().as_jobject(),
  )
  value
}

///|
let m_preference__preference_data_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPreferenceDataStore", b"()Landroidx/preference/PreferenceDataStore;",
  false,
)

///|
/// Returns `PreferenceDataStore` used by this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceDataStore()>
pub fn Preference::preference_data_store(
  self : Preference,
) -> PreferenceDataStore? {
  let value = m_preference__preference_data_store.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceDataStore::from_jobject(obj))
  }
}

///|
let m_preference__preference_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getPreferenceManager", b"()Landroidx/preference/PreferenceManager;",
  false,
)

///|
/// Gets the `PreferenceManager` that manages this preference object's tree.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getPreferenceManager()>
pub fn Preference::preference_manager(self : Preference) -> PreferenceManager? {
  let value = m_preference__preference_manager.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PreferenceManager::from_jobject(obj))
  }
}

///|
let m_preference__restore_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"restoreHierarchyState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Restore this preference hierarchy's previously saved state from the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#restoreHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Preference::restore_hierarchy_state(
  self : Preference,
  container : T,
) -> Unit {
  m_preference__restore_hierarchy_state.invoke_void_obj(
    self.0,
    container.as_bundle().as_jobject(),
  )
}

///|
let m_preference__save_hierarchy_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"saveHierarchyState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Store this preference hierarchy's frozen state into the given container.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#saveHierarchyState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Preference::save_hierarchy_state(
  self : Preference,
  container : T,
) -> Unit {
  m_preference__save_hierarchy_state.invoke_void_obj(
    self.0,
    container.as_bundle().as_jobject(),
  )
}

///|
let m_preference__set_copying_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setCopyingEnabled", b"(Z)V", false,
)

///|
/// Sets whether the summary of this preference can be copied to the clipboard by long pressing on the preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setCopyingEnabled(boolean)>
pub fn Preference::set_copying_enabled(
  self : Preference,
  enabled : Bool,
) -> Unit {
  m_preference__set_copying_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_preference__set_default_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setDefaultValue", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Sets the default value for this preference, which will be set either if persistence is off or persistence is on and the preference is not found in the persistent storage.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDefaultValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Preference::set_default_value(
  self : Preference,
  default_value : T,
) -> Unit {
  m_preference__set_default_value.invoke_void_obj(
    self.0,
    default_value.as_object().as_jobject(),
  )
}

///|
let m_preference__set_dependency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setDependency", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the key of a preference that this preference will depend on.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setDependency(java.lang.String)>
pub fn Preference::set_dependency(
  self : Preference,
  dependency_key : String?,
) -> Unit {
  let args = m_preference__set_dependency.borrow_args(1)
  args.set_string_opt(0, dependency_key)
  m_preference__set_dependency.invoke_void(self.0, args)
  args.drop_locals()
  m_preference__set_dependency.release_args()
}

///|
let m_preference__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setEnabled", b"(Z)V", false,
)

///|
/// Sets whether this preference is enabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setEnabled(boolean)>
pub fn Preference::set_enabled(self : Preference, enabled : Bool) -> Unit {
  m_preference__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_preference__set_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setFragment", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the class name of a fragment to be shown when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setFragment(java.lang.String)>
pub fn Preference::set_fragment(self : Preference, fragment : String?) -> Unit {
  let args = m_preference__set_fragment.borrow_args(1)
  args.set_string_opt(0, fragment)
  m_preference__set_fragment.invoke_void(self.0, args)
  args.drop_locals()
  m_preference__set_fragment.release_args()
}

///|
let m_preference__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the icon for this preference with a Drawable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] Preference::set_icon(
  self : Preference,
  icon : T?,
) -> Unit {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_preference__set_icon.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setIcon", b"(I)V", false,
)

///|
/// Sets the icon for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIcon(int)>
pub fn Preference::set_icon_int(self : Preference, icon_res_id : Int32) -> Unit {
  m_preference__set_icon_int.invoke_void_i32(self.0, icon_res_id)
}

///|
let m_preference__set_icon_space_reserved : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setIconSpaceReserved", b"(Z)V", false,
)

///|
/// Sets whether to reserve the space of this preference icon view when no icon is provided.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIconSpaceReserved(boolean)>
pub fn Preference::set_icon_space_reserved(
  self : Preference,
  icon_space_reserved : Bool,
) -> Unit {
  m_preference__set_icon_space_reserved.invoke_void_bool(
    self.0,
    icon_space_reserved,
  )
}

///|
let m_preference__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setIntent", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Sets an `Intent` to be used for `Context#startActivity(Intent)` when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Preference::set_intent(
  self : Preference,
  intent : T?,
) -> Unit {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  m_preference__set_intent.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setKey", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the key for this preference, which is used as a key to the `SharedPreferences` or `PreferenceDataStore`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setKey(java.lang.String)>
pub fn Preference::set_key(self : Preference, key : String) -> Unit {
  let args = m_preference__set_key.borrow_args(1)
  args.set_string(0, key)
  m_preference__set_key.invoke_void(self.0, args)
  args.drop_locals()
  m_preference__set_key.release_args()
}

///|
let m_preference__set_layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setLayoutResource", b"(I)V", false,
)

///|
/// Sets the layout resource that is inflated as the `View` to be shown for this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setLayoutResource(int)>
pub fn Preference::set_layout_resource(
  self : Preference,
  layout_res_id : Int32,
) -> Unit {
  m_preference__set_layout_resource.invoke_void_i32(self.0, layout_res_id)
}

///|
let m_preference__set_on_preference_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setOnPreferenceChangeListener", b"(Landroidx/preference/Preference$OnPreferenceChangeListener;)V",
  false,
)

///|
/// Sets the callback to be invoked when this preference is changed by the user (but before the internal state has been updated).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceChangeListener(androidx.preference.Preference.OnPreferenceChangeListener)>
pub fn[T : IsPreference_OnPreferenceChangeListener] Preference::set_on_preference_change_listener(
  self : Preference,
  on_preference_change_listener : T?,
) -> Unit {
  let held0 = match on_preference_change_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_on_preference_change_listener().as_jobject()
  }
  m_preference__set_on_preference_change_listener.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_on_preference_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setOnPreferenceClickListener", b"(Landroidx/preference/Preference$OnPreferenceClickListener;)V",
  false,
)

///|
/// Sets the callback to be invoked when this preference is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOnPreferenceClickListener(androidx.preference.Preference.OnPreferenceClickListener)>
pub fn[T : IsPreference_OnPreferenceClickListener] Preference::set_on_preference_click_listener(
  self : Preference,
  on_preference_click_listener : T?,
) -> Unit {
  let held0 = match on_preference_click_listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_on_preference_click_listener().as_jobject()
  }
  m_preference__set_on_preference_click_listener.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_order : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setOrder", b"(I)V", false,
)

///|
/// Sets the order of this preference with respect to other preference objects on the same level.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setOrder(int)>
pub fn Preference::set_order(self : Preference, order : Int32) -> Unit {
  m_preference__set_order.invoke_void_i32(self.0, order)
}

///|
let m_preference__set_persistent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setPersistent", b"(Z)V", false,
)

///|
/// Sets whether this preference is persistent.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPersistent(boolean)>
pub fn Preference::set_persistent(self : Preference, persistent : Bool) -> Unit {
  m_preference__set_persistent.invoke_void_bool(self.0, persistent)
}

///|
let m_preference__set_preference_data_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setPreferenceDataStore", b"(Landroidx/preference/PreferenceDataStore;)V",
  false,
)

///|
/// Sets a `PreferenceDataStore` to be used by this preference instead of using `SharedPreferences`.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setPreferenceDataStore(androidx.preference.PreferenceDataStore)>
pub fn[T : IsPreferenceDataStore] Preference::set_preference_data_store(
  self : Preference,
  data_store : T?,
) -> Unit {
  let held0 = match data_store {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_data_store().as_jobject()
  }
  m_preference__set_preference_data_store.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_selectable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setSelectable", b"(Z)V", false,
)

///|
/// Sets whether this preference is selectable.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSelectable(boolean)>
pub fn Preference::set_selectable(self : Preference, selectable : Bool) -> Unit {
  m_preference__set_selectable.invoke_void_bool(self.0, selectable)
}

///|
let m_preference__set_should_disable_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setShouldDisableView", b"(Z)V", false,
)

///|
/// Sets whether this preference should disable its view when it gets disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setShouldDisableView(boolean)>
pub fn Preference::set_should_disable_view(
  self : Preference,
  should_disable_view : Bool,
) -> Unit {
  m_preference__set_should_disable_view.invoke_void_bool(
    self.0,
    should_disable_view,
  )
}

///|
let m_preference__set_single_line_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setSingleLineTitle", b"(Z)V", false,
)

///|
/// Sets whether to constrain the title of this preference to a single line instead of letting it wrap onto multiple lines.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSingleLineTitle(boolean)>
pub fn Preference::set_single_line_title(
  self : Preference,
  single_line_title : Bool,
) -> Unit {
  m_preference__set_single_line_title.invoke_void_bool(
    self.0,
    single_line_title,
  )
}

///|
let m_preference__set_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setSummary", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the summary for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Preference::set_summary(
  self : Preference,
  summary : T,
) -> Unit {
  m_preference__set_summary.invoke_void_obj(self.0, summary.to_char_sequence())
}

///|
let m_preference__set_summary_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setSummary", b"(I)V", false,
)

///|
/// Sets the summary for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummary(int)>
pub fn Preference::set_summary_int(
  self : Preference,
  summary_res_id : Int32,
) -> Unit {
  m_preference__set_summary_int.invoke_void_i32(self.0, summary_res_id)
}

///|
let m_preference__set_summary_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setSummaryProvider", b"(Landroidx/preference/Preference$SummaryProvider;)V",
  false,
)

///|
/// Set a `SummaryProvider` that will be invoked whenever the summary of this preference is requested.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setSummaryProvider(androidx.preference.Preference.SummaryProvider)>
pub fn[T : IsPreference_SummaryProvider] Preference::set_summary_provider(
  self : Preference,
  summary_provider : T?,
) -> Unit {
  let held0 = match summary_provider {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_preference_summary_provider().as_jobject()
  }
  m_preference__set_summary_provider.invoke_void_obj(self.0, held0)
}

///|
let m_preference__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the title for this preference with a CharSequence.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Preference::set_title(
  self : Preference,
  title : T,
) -> Unit {
  m_preference__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_preference__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setTitle", b"(I)V", false,
)

///|
/// Sets the title for this preference with a resource ID.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setTitle(int)>
pub fn Preference::set_title_int(
  self : Preference,
  title_res_id : Int32,
) -> Unit {
  m_preference__set_title_int.invoke_void_i32(self.0, title_res_id)
}

///|
let m_preference__set_view_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setViewId", b"(I)V", false,
)

///|
/// Set the ID that will be assigned to the overall View representing this preference, once bound.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setViewId(int)>
pub fn Preference::set_view_id(self : Preference, view_id : Int32) -> Unit {
  m_preference__set_view_id.invoke_void_i32(self.0, view_id)
}

///|
let m_preference__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setVisible", b"(Z)V", false,
)

///|
/// Sets whether this preference should be visible to the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setVisible(boolean)>
pub fn Preference::set_visible(self : Preference, visible : Bool) -> Unit {
  m_preference__set_visible.invoke_void_bool(self.0, visible)
}

///|
let m_preference__set_widget_layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"setWidgetLayoutResource", b"(I)V", false,
)

///|
/// Sets the layout for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#setWidgetLayoutResource(int)>
pub fn Preference::set_widget_layout_resource(
  self : Preference,
  widget_layout_res_id : Int32,
) -> Unit {
  m_preference__set_widget_layout_resource.invoke_void_i32(
    self.0,
    widget_layout_res_id,
  )
}

///|
let m_preference__shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getSharedPreferences", b"()Landroid/content/SharedPreferences;",
  false,
)

///|
/// Returns the `SharedPreferences` where this preference can read its value(s).
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSharedPreferences()>
pub fn Preference::shared_preferences(
  self : Preference,
) -> @AndroidContent.SharedPreferences? {
  let value = m_preference__shared_preferences.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.SharedPreferences::from_jobject(obj))
  }
}

///|
let m_preference__should_disable_dependents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"shouldDisableDependents", b"()Z", false,
)

///|
/// Checks whether this preference's dependents should currently be disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldDisableDependents()>
pub fn Preference::should_disable_dependents(self : Preference) -> Bool {
  let value = m_preference__should_disable_dependents.invoke_bool_0(self.0)
  value
}

///|
let m_preference__should_disable_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getShouldDisableView", b"()Z", false,
)

///|
/// Checks whether this preference should disable its view when it's action is disabled.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getShouldDisableView()>
pub fn Preference::should_disable_view(self : Preference) -> Bool {
  let value = m_preference__should_disable_view.invoke_bool_0(self.0)
  value
}

///|
let m_preference__should_persist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"shouldPersist", b"()Z", false,
)

///|
/// Checks whether, at the given time this method is called, this preference should store/restore its value(s) into the `SharedPreferences` or into `PreferenceDataStore` if assigned.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#shouldPersist()>
pub fn Preference::should_persist(self : Preference) -> Bool {
  let value = m_preference__should_persist.invoke_bool_0(self.0)
  value
}

///|
let m_preference__summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getSummary", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummary()>
pub fn Preference::summary(self : Preference) -> @JavaLang.CharSequence? {
  let value = m_preference__summary.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_preference__summary_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getSummaryProvider", b"()Landroidx/preference/Preference$SummaryProvider;",
  false,
)

///|
/// Returns the `SummaryProvider` used to configure the summary of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getSummaryProvider()>
pub fn Preference::summary_provider(
  self : Preference,
) -> Preference_SummaryProvider[@JniRuntime.JObject]? {
  let value = m_preference__summary_provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Preference_SummaryProvider::from_jobject(obj))
  }
}

///|
let m_preference__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the title of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getTitle()>
pub fn Preference::title(self : Preference) -> @JavaLang.CharSequence? {
  let value = m_preference__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_preference__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#toString()>
pub fn Preference::to_string_(self : Preference) -> String {
  let value = m_preference__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_preference__widget_layout_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference", b"getWidgetLayoutResource", b"()I", false,
)

///|
/// Gets the layout resource for the controllable widget portion of this preference.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference#getWidgetLayoutResource()>
pub fn Preference::widget_layout_resource(self : Preference) -> Int32 {
  let value = m_preference__widget_layout_resource.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Preference::cast(obj : T) -> Preference? {
  @JniRuntime.cast(obj.as_jobject())
}
