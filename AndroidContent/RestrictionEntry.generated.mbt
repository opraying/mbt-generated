///|
/// Applications can expose restrictions for a restricted user on a multiuser device.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry>
/// java: android.content.RestrictionEntry
pub struct RestrictionEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RestrictionEntry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RestrictionEntry with fn from_jobject(obj) {
  RestrictionEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for RestrictionEntry with fn static_class_name() {
  Some(b"android/content/RestrictionEntry")
}

///|
pub impl Eq for RestrictionEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RestrictionEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RestrictionEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RestrictionEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RestrictionEntry with Eq::{equal, not_equal}

///|
pub extend RestrictionEntry with Hash::{hash_combine, hash}

///|
pub extend RestrictionEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for RestrictionEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RestrictionEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RestrictionEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsRestrictionEntry {
  fn as_restriction_entry(Self) -> RestrictionEntry
}

///|
pub impl IsRestrictionEntry for RestrictionEntry with fn as_restriction_entry(
  self,
) {
  self
}

///|
pub extend RestrictionEntry with IsRestrictionEntry::{as_restriction_entry}

///|
pub impl @AndroidOs.IsParcelable for RestrictionEntry with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RestrictionEntry with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RestrictionEntry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RestrictionEntry with @JavaLang.IsObject::{as_object}

///|
let f_restriction_entry__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/RestrictionEntry", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/RestrictionEntry;>;
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#CREATOR>
pub fn RestrictionEntry::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_restriction_entry__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_BOOLEAN>
pub const RestrictionEntry_TYPE_BOOLEAN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_BUNDLE>
pub const RestrictionEntry_TYPE_BUNDLE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_BUNDLE_ARRAY>
pub const RestrictionEntry_TYPE_BUNDLE_ARRAY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_CHOICE>
pub const RestrictionEntry_TYPE_CHOICE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_INTEGER>
pub const RestrictionEntry_TYPE_INTEGER : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_MULTI_SELECT>
pub const RestrictionEntry_TYPE_MULTI_SELECT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_NULL>
pub const RestrictionEntry_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#TYPE_STRING>
pub const RestrictionEntry_TYPE_STRING : Int32 = 6

///|
let m_restriction_entry__all_selected_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getAllSelectedStrings", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the list of currently selected values.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getAllSelectedStrings()>
pub fn RestrictionEntry::all_selected_strings(
  self : RestrictionEntry,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_restriction_entry__all_selected_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_restriction_entry__choice_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getChoiceEntries", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the list of strings, set earlier, that will be presented as choices to the user.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getChoiceEntries()>
pub fn RestrictionEntry::choice_entries(
  self : RestrictionEntry,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_restriction_entry__choice_entries.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_restriction_entry__choice_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getChoiceValues", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the list of possible string values set earlier.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getChoiceValues()>
pub fn RestrictionEntry::choice_values(
  self : RestrictionEntry,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_restriction_entry__choice_values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_restriction_entry__create_bundle_array_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"createBundleArrayEntry", b"(Ljava/lang/String;[Landroid/content/RestrictionEntry;)Landroid/content/RestrictionEntry;",
  true,
)

///|
/// Creates an entry of type `#TYPE_BUNDLE_ARRAY`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#createBundleArrayEntry(java.lang.String,%20android.content.RestrictionEntry[])>
pub fn RestrictionEntry::create_bundle_array_entry(
  key : String,
  restriction_entries : @JniRuntime.JObjectArray[RestrictionEntry],
) -> RestrictionEntry? {
  let args = m_restriction_entry__create_bundle_array_entry.borrow_args(2)
  args.set_string(0, key)
  let held1 = restriction_entries.as_jobject()
  args.set_obj(1, held1)
  let value = m_restriction_entry__create_bundle_array_entry.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_restriction_entry__create_bundle_array_entry.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RestrictionEntry::from_jobject(obj))
  }
}

///|
let m_restriction_entry__create_bundle_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"createBundleEntry", b"(Ljava/lang/String;[Landroid/content/RestrictionEntry;)Landroid/content/RestrictionEntry;",
  true,
)

///|
/// Creates an entry of type `#TYPE_BUNDLE`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#createBundleEntry(java.lang.String,%20android.content.RestrictionEntry[])>
pub fn RestrictionEntry::create_bundle_entry(
  key : String,
  restriction_entries : @JniRuntime.JObjectArray[RestrictionEntry],
) -> RestrictionEntry? {
  let args = m_restriction_entry__create_bundle_entry.borrow_args(2)
  args.set_string(0, key)
  let held1 = restriction_entries.as_jobject()
  args.set_obj(1, held1)
  let value = m_restriction_entry__create_bundle_entry.invoke_static_obj(args)
  args.drop_locals()
  m_restriction_entry__create_bundle_entry.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RestrictionEntry::from_jobject(obj))
  }
}

///|
let m_restriction_entry__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#describeContents()>
pub fn RestrictionEntry::describe_contents(self : RestrictionEntry) -> Int32 {
  let value = m_restriction_entry__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_restriction_entry__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the provided user-visible description of the entry, if any.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getDescription()>
pub fn RestrictionEntry::description(self : RestrictionEntry) -> String? {
  let value = m_restriction_entry__description.invoke_string_0(self.0)
  value
}

///|
let m_restriction_entry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RestrictionEntry::equals(
  self : RestrictionEntry,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_restriction_entry__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_restriction_entry__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getType", b"()I", false,
)

///|
/// Returns the type for this restriction.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getType()>
pub fn RestrictionEntry::get_type(self : RestrictionEntry) -> Int32 {
  let value = m_restriction_entry__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_restriction_entry__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#hashCode()>
pub fn RestrictionEntry::hash_code(self : RestrictionEntry) -> Int32 {
  let value = m_restriction_entry__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_restriction_entry__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getIntValue", b"()I", false,
)

///|
/// Returns the value of the entry as an integer when the type is `#TYPE_INTEGER`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getIntValue()>
pub fn RestrictionEntry::int_value(self : RestrictionEntry) -> Int32 {
  let value = m_restriction_entry__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_restriction_entry__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// This is the unique key for the restriction entry.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getKey()>
pub fn RestrictionEntry::key(self : RestrictionEntry) -> String? {
  let value = m_restriction_entry__key.invoke_string_0(self.0)
  value
}

///|
let m_restriction_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] RestrictionEntry::new(
  in_ : T,
) -> RestrictionEntry {
  let made = m_restriction_entry__new.invoke_new_obj(
    in_.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__new_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(ILjava/lang/String;)V", false,
)

///|
/// Constructor for specifying the type and key, with no initial value;
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(int,%20java.lang.String)>
pub fn RestrictionEntry::new_int_string(
  type_ : Int32,
  key : String,
) -> RestrictionEntry {
  let args = m_restriction_entry__new_int_string.borrow_args(2)
  args.set_i32(0, type_)
  args.set_string(1, key)
  let made = m_restriction_entry__new_int_string.invoke_new(args)
  args.drop_locals()
  m_restriction_entry__new_int_string.release_args()
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__new_string_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// Constructor for `#TYPE_MULTI_SELECT` type.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(java.lang.String,%20java.lang.String[])>
pub fn RestrictionEntry::new_string_array_string(
  key : String,
  selected_strings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> RestrictionEntry {
  let args = m_restriction_entry__new_string_array_string.borrow_args(2)
  args.set_string(0, key)
  let held1 = selected_strings.as_jobject()
  args.set_obj(1, held1)
  let made = m_restriction_entry__new_string_array_string.invoke_new(args)
  args.drop_locals()
  m_restriction_entry__new_string_array_string.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Constructor for `#TYPE_BOOLEAN` type.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(java.lang.String,%20boolean)>
pub fn RestrictionEntry::new_string_bool(
  key : String,
  selected_state : Bool,
) -> RestrictionEntry {
  let args = m_restriction_entry__new_string_bool.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, selected_state)
  let made = m_restriction_entry__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_restriction_entry__new_string_bool.release_args()
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Constructor for `#TYPE_INTEGER` type.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(java.lang.String,%20int)>
pub fn RestrictionEntry::new_string_int(
  key : String,
  selected_int : Int32,
) -> RestrictionEntry {
  let args = m_restriction_entry__new_string_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, selected_int)
  let made = m_restriction_entry__new_string_int.invoke_new(args)
  args.drop_locals()
  m_restriction_entry__new_string_int.release_args()
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Constructor for `#TYPE_CHOICE` type.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#RestrictionEntry(java.lang.String,%20java.lang.String)>
pub fn RestrictionEntry::new_string_string(
  key : String,
  selected_string : String,
) -> RestrictionEntry {
  let args = m_restriction_entry__new_string_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, selected_string)
  let made = m_restriction_entry__new_string_string.invoke_new(args)
  args.drop_locals()
  m_restriction_entry__new_string_string.release_args()
  match made {
    Some(obj) => RestrictionEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RestrictionEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_restriction_entry__restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getRestrictions", b"()[Landroid/content/RestrictionEntry;",
  false,
)

///|
/// Returns array of possible restriction entries that this entry may contain.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getRestrictions()>
pub fn RestrictionEntry::restrictions(
  self : RestrictionEntry,
) -> @JniRuntime.JObjectArray[RestrictionEntry]? {
  let value = m_restriction_entry__restrictions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_restriction_entry__selected_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getSelectedState", b"()Z", false,
)

///|
/// Returns the current selected state for an entry of type `#TYPE_BOOLEAN`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getSelectedState()>
pub fn RestrictionEntry::selected_state(self : RestrictionEntry) -> Bool {
  let value = m_restriction_entry__selected_state.invoke_bool_0(self.0)
  value
}

///|
let m_restriction_entry__selected_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getSelectedString", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the currently selected string value.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getSelectedString()>
pub fn RestrictionEntry::selected_string(self : RestrictionEntry) -> String? {
  let value = m_restriction_entry__selected_string.invoke_string_0(self.0)
  value
}

///|
let m_restriction_entry__set_all_selected_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setAllSelectedStrings", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Sets the current list of selected values for an entry of type `#TYPE_MULTI_SELECT`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setAllSelectedStrings(java.lang.String[])>
pub fn RestrictionEntry::set_all_selected_strings(
  self : RestrictionEntry,
  all_selected_strings : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_restriction_entry__set_all_selected_strings.invoke_void_obj(
    self.0,
    all_selected_strings.as_jobject(),
  )
}

///|
let m_restriction_entry__set_choice_entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setChoiceEntries", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Sets a list of strings that will be presented as choices to the user.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setChoiceEntries(java.lang.String[])>
pub fn RestrictionEntry::set_choice_entries(
  self : RestrictionEntry,
  choice_entries : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_restriction_entry__set_choice_entries.invoke_void_obj(
    self.0,
    choice_entries.as_jobject(),
  )
}

///|
let m_restriction_entry__set_choice_entries_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setChoiceEntries", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Sets a list of strings that will be presented as choices to the user.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setChoiceEntries(android.content.Context,%20int)>
pub fn[T : IsContext] RestrictionEntry::set_choice_entries_context_int(
  self : RestrictionEntry,
  context : T,
  string_array_res_id : Int32,
) -> Unit {
  m_restriction_entry__set_choice_entries_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    string_array_res_id,
  )
}

///|
let m_restriction_entry__set_choice_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setChoiceValues", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Sets a list of string values that can be selected by the user.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setChoiceValues(java.lang.String[])>
pub fn RestrictionEntry::set_choice_values(
  self : RestrictionEntry,
  choice_values : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_restriction_entry__set_choice_values.invoke_void_obj(
    self.0,
    choice_values.as_jobject(),
  )
}

///|
let m_restriction_entry__set_choice_values_context_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setChoiceValues", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Sets a list of string values that can be selected by the user, similar to `#setChoiceValues(String[])`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setChoiceValues(android.content.Context,%20int)>
pub fn[T : IsContext] RestrictionEntry::set_choice_values_context_int(
  self : RestrictionEntry,
  context : T,
  string_array_res_id : Int32,
) -> Unit {
  m_restriction_entry__set_choice_values_context_int.invoke_void_obj_i32(
    self.0,
    context.as_context().as_jobject(),
    string_array_res_id,
  )
}

///|
let m_restriction_entry__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setDescription", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the user-visible description of the entry, as a possible sub-text for the title.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setDescription(java.lang.String)>
pub fn RestrictionEntry::set_description(
  self : RestrictionEntry,
  description : String,
) -> Unit {
  let args = m_restriction_entry__set_description.borrow_args(1)
  args.set_string(0, description)
  m_restriction_entry__set_description.invoke_void(self.0, args)
  args.drop_locals()
  m_restriction_entry__set_description.release_args()
}

///|
let m_restriction_entry__set_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setIntValue", b"(I)V", false,
)

///|
/// Sets the integer value of the entry when the type is `#TYPE_INTEGER`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setIntValue(int)>
pub fn RestrictionEntry::set_int_value(
  self : RestrictionEntry,
  value : Int32,
) -> Unit {
  m_restriction_entry__set_int_value.invoke_void_i32(self.0, value)
}

///|
let m_restriction_entry__set_restrictions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setRestrictions", b"([Landroid/content/RestrictionEntry;)V",
  false,
)

///|
/// Sets an array of possible restriction entries, that this entry may contain.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setRestrictions(android.content.RestrictionEntry[])>
pub fn RestrictionEntry::set_restrictions(
  self : RestrictionEntry,
  restrictions : @JniRuntime.JObjectArray[RestrictionEntry],
) -> Unit {
  m_restriction_entry__set_restrictions.invoke_void_obj(
    self.0,
    restrictions.as_jobject(),
  )
}

///|
let m_restriction_entry__set_selected_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setSelectedState", b"(Z)V", false,
)

///|
/// Sets the current selected state for an entry of type `#TYPE_BOOLEAN`.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setSelectedState(boolean)>
pub fn RestrictionEntry::set_selected_state(
  self : RestrictionEntry,
  state : Bool,
) -> Unit {
  m_restriction_entry__set_selected_state.invoke_void_bool(self.0, state)
}

///|
let m_restriction_entry__set_selected_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setSelectedString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the string value to use as the selected value for this restriction.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setSelectedString(java.lang.String)>
pub fn RestrictionEntry::set_selected_string(
  self : RestrictionEntry,
  selected_string : String,
) -> Unit {
  let args = m_restriction_entry__set_selected_string.borrow_args(1)
  args.set_string(0, selected_string)
  m_restriction_entry__set_selected_string.invoke_void(self.0, args)
  args.drop_locals()
  m_restriction_entry__set_selected_string.release_args()
}

///|
let m_restriction_entry__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setTitle", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the user-visible title for the entry.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setTitle(java.lang.String)>
pub fn RestrictionEntry::set_title(
  self : RestrictionEntry,
  title : String,
) -> Unit {
  let args = m_restriction_entry__set_title.borrow_args(1)
  args.set_string(0, title)
  m_restriction_entry__set_title.invoke_void(self.0, args)
  args.drop_locals()
  m_restriction_entry__set_title.release_args()
}

///|
let m_restriction_entry__set_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"setType", b"(I)V", false,
)

///|
/// Sets the type for this restriction.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#setType(int)>
pub fn RestrictionEntry::set_type(
  self : RestrictionEntry,
  type_ : Int32,
) -> Unit {
  m_restriction_entry__set_type.invoke_void_i32(self.0, type_)
}

///|
let m_restriction_entry__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"getTitle", b"()Ljava/lang/String;", false,
)

///|
/// Returns the user-visible title for the entry, if any.
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#getTitle()>
pub fn RestrictionEntry::title(self : RestrictionEntry) -> String? {
  let value = m_restriction_entry__title.invoke_string_0(self.0)
  value
}

///|
let m_restriction_entry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#toString()>
pub fn RestrictionEntry::to_string_(self : RestrictionEntry) -> String? {
  let value = m_restriction_entry__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_restriction_entry__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/RestrictionEntry", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/RestrictionEntry#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RestrictionEntry::write_to_parcel(
  self : RestrictionEntry,
  dest : T,
  flags : Int32,
) -> Unit {
  m_restriction_entry__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RestrictionEntry::cast(
  obj : T,
) -> RestrictionEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
