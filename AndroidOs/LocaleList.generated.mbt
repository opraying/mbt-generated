///|
/// LocaleList is an immutable list of Locales, typically used to keep an ordered list of user preferences for locales.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList>
/// java: android.os.LocaleList
pub struct LocaleList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleList with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleList with fn from_jobject(obj) {
  LocaleList(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleList with fn static_class_name() {
  Some(b"android/os/LocaleList")
}

///|
pub impl Eq for LocaleList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleList with Eq::{equal, not_equal}

///|
pub extend LocaleList with Hash::{hash_combine, hash}

///|
pub extend LocaleList with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleList with fn to_repr(self) {
  @debug.Repr::opaque_("LocaleList", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocaleList with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleList {
  fn as_locale_list(Self) -> LocaleList
}

///|
pub impl IsLocaleList for LocaleList with fn as_locale_list(self) {
  self
}

///|
pub extend LocaleList with IsLocaleList::{as_locale_list}

///|
pub impl IsParcelable for LocaleList with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend LocaleList with IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LocaleList with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleList with @JavaLang.IsObject::{as_object}

///|
let f_locale_list__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/LocaleList", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/LocaleList;>;
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#CREATOR>
pub fn LocaleList::get_creator() -> Parcelable_Creator[@JniRuntime.JObject] {
  match f_locale_list__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_locale_list__adjusted_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"getAdjustedDefault", b"()Landroid/os/LocaleList;",
  true,
)

///|
/// Returns the default locale list, adjusted by moving the default locale to its first position.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#getAdjustedDefault()>
pub fn LocaleList::adjusted_default() -> LocaleList {
  let value = m_locale_list__adjusted_default.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleList::from_jobject(obj)
  }
}

///|
let m_locale_list__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#describeContents()>
pub fn LocaleList::describe_contents(self : LocaleList) -> Int32 {
  let value = m_locale_list__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_locale_list__empty_locale_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"getEmptyLocaleList", b"()Landroid/os/LocaleList;",
  true,
)

///|
/// Retrieve an empty instance of `LocaleList`.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#getEmptyLocaleList()>
pub fn LocaleList::empty_locale_list() -> LocaleList {
  let value = m_locale_list__empty_locale_list.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleList::from_jobject(obj)
  }
}

///|
let m_locale_list__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocaleList::equals(
  self : LocaleList,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_locale_list__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_locale_list__for_language_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"forLanguageTags", b"(Ljava/lang/String;)Landroid/os/LocaleList;",
  true,
)

///|
/// Generates a new LocaleList with the given language tags.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#forLanguageTags(java.lang.String)>
pub fn LocaleList::for_language_tags(list : String?) -> LocaleList {
  let args = m_locale_list__for_language_tags.borrow_args(1)
  args.set_string_opt(0, list)
  let value = m_locale_list__for_language_tags.invoke_static_obj(args)
  args.drop_locals()
  m_locale_list__for_language_tags.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleList::from_jobject(obj)
  }
}

///|
let m_locale_list__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"get", b"(I)Ljava/util/Locale;", false,
)

///|
/// Retrieves the `Locale` at the specified index.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#get(int)>
pub fn LocaleList::get(self : LocaleList, index : Int32) -> @JavaUtil.Locale? {
  let value = m_locale_list__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_locale_list__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"getDefault", b"()Landroid/os/LocaleList;", true,
)

///|
/// The result is guaranteed to include the default Locale returned by Locale.getDefault(), but not necessarily at the top of the list.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#getDefault()>
pub fn LocaleList::get_default() -> LocaleList {
  let value = m_locale_list__get_default.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleList::from_jobject(obj)
  }
}

///|
let m_locale_list__get_first_match : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"getFirstMatch", b"([Ljava/lang/String;)Ljava/util/Locale;",
  false,
)

///|
/// Returns the first match in the locale list given an unordered array of supported locales in BCP 47 format.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#getFirstMatch(java.lang.String[])>
pub fn LocaleList::get_first_match(
  self : LocaleList,
  supported_locales : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JavaUtil.Locale? {
  let value = m_locale_list__get_first_match.invoke_obj_obj(
    self.0,
    supported_locales.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_locale_list__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#hashCode()>
pub fn LocaleList::hash_code(self : LocaleList) -> Int32 {
  let value = m_locale_list__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_locale_list__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"indexOf", b"(Ljava/util/Locale;)I", false,
)

///|
/// Searches this `LocaleList` for the specified `Locale` and returns the index of the first occurrence.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#indexOf(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] LocaleList::index_of(
  self : LocaleList,
  locale : T,
) -> Int32 {
  let value = m_locale_list__index_of.invoke_i32_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  value
}

///|
let m_locale_list__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"isEmpty", b"()Z", false,
)

///|
/// Returns whether the `LocaleList` contains no `Locale` items.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#isEmpty()>
pub fn LocaleList::is_empty(self : LocaleList) -> Bool {
  let value = m_locale_list__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_locale_list__is_pseudo_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"isPseudoLocale", b"(Landroid/icu/util/ULocale;)Z",
  true,
)

///|
/// Returns true if locale is a pseudo-locale, false otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#isPseudoLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] LocaleList::is_pseudo_locale(
  locale : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_u_locale().as_jobject()
  }
  let value = m_locale_list__is_pseudo_locale.invoke_static_bool_obj(held0)
  value
}

///|
pub fn LocaleList::is_pseudo_locale_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_locale_list__matches_language_and_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"matchesLanguageAndScript", b"(Ljava/util/Locale;Ljava/util/Locale;)Z",
  true,
)

///|
/// Determine whether two locales are considered a match, even if they are not exactly equal.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#matchesLanguageAndScript(java.util.Locale,%20java.util.Locale)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : @JavaUtil.IsLocale] LocaleList::matches_language_and_script(
  supported : T0,
  desired : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_locale_list__matches_language_and_script.borrow_args(2)
  let held0 = supported.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = desired.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_list__matches_language_and_script.invoke_static_bool(
    args,
  )
  m_locale_list__matches_language_and_script.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn LocaleList::matches_language_and_script_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_list__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"<init>", b"([Ljava/util/Locale;)V", false,
)

///|
/// Creates a new `LocaleList`.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#LocaleList(java.util.Locale[])>
pub fn LocaleList::new(
  list : @JniRuntime.JObjectArray[@JavaUtil.Locale],
) -> LocaleList {
  let made = m_locale_list__new.invoke_new_obj(list.as_jobject())
  match made {
    Some(obj) => LocaleList::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleList::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_list__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"setDefault", b"(Landroid/os/LocaleList;)V", true,
)

///|
/// Also sets the default locale by calling Locale.setDefault() with the first locale in the list.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#setDefault(android.os.LocaleList)>
pub fn[T : IsLocaleList] LocaleList::set_default(locales : T) -> Unit {
  m_locale_list__set_default.invoke_static_void_obj(
    locales.as_locale_list().as_jobject(),
  )
}

///|
let m_locale_list__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"size", b"()I", false,
)

///|
/// Returns the number of `Locale` items in this `LocaleList`.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#size()>
pub fn LocaleList::size(self : LocaleList) -> Int32 {
  let value = m_locale_list__size.invoke_i32_0(self.0)
  value
}

///|
let m_locale_list__to_language_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"toLanguageTags", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves a String representation of the language tags in this list.
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#toLanguageTags()>
pub fn LocaleList::to_language_tags(self : LocaleList) -> String {
  let value = m_locale_list__to_language_tags.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale_list__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#toString()>
pub fn LocaleList::to_string_(self : LocaleList) -> String? {
  let value = m_locale_list__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_locale_list__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LocaleList", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/LocaleList#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] LocaleList::write_to_parcel(
  self : LocaleList,
  dest : T,
  parcelable_flags : Int32,
) -> Unit {
  m_locale_list__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleList::cast(obj : T) -> LocaleList? {
  @JniRuntime.cast(obj.as_jobject())
}
