///|
/// Helper for accessing features in `LocaleList`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat>
/// java: androidx.core.os.LocaleListCompat
pub struct LocaleListCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleListCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleListCompat with fn from_jobject(obj) {
  LocaleListCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleListCompat with fn static_class_name() {
  Some(b"androidx/core/os/LocaleListCompat")
}

///|
pub impl Eq for LocaleListCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleListCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleListCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleListCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleListCompat with Eq::{equal, not_equal}

///|
pub extend LocaleListCompat with Hash::{hash_combine, hash}

///|
pub extend LocaleListCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleListCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocaleListCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleListCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleListCompat {
  fn as_locale_list_compat(Self) -> LocaleListCompat
}

///|
pub impl IsLocaleListCompat for LocaleListCompat with fn as_locale_list_compat(
  self,
) {
  self
}

///|
pub extend LocaleListCompat with IsLocaleListCompat::{as_locale_list_compat}

///|
pub impl @JavaLang.IsObject for LocaleListCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleListCompat with @JavaLang.IsObject::{as_object}

///|
let m_locale_list_compat__adjusted_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"getAdjustedDefault", b"()Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Returns the default locale list, adjusted by moving the default locale to its first position.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#getAdjustedDefault()>
pub fn LocaleListCompat::adjusted_default() -> LocaleListCompat {
  let value = m_locale_list_compat__adjusted_default.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"create", b"([Ljava/util/Locale;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Creates a new instance of `LocaleListCompat` from the `Locale` array.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#create(java.util.Locale[])>
pub fn LocaleListCompat::create(
  locale_list : @JniRuntime.JObjectArray[@JavaUtil.Locale],
) -> LocaleListCompat {
  let value = m_locale_list_compat__create.invoke_static_obj_obj(
    locale_list.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__empty_locale_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"getEmptyLocaleList", b"()Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Retrieve an empty instance of `LocaleListCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#getEmptyLocaleList()>
pub fn LocaleListCompat::empty_locale_list() -> LocaleListCompat {
  let value = m_locale_list_compat__empty_locale_list.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocaleListCompat::equals(
  self : LocaleListCompat,
  other : T,
) -> Bool {
  let value = m_locale_list_compat__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_locale_list_compat__for_language_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"forLanguageTags", b"(Ljava/lang/String;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Generates a new LocaleList with the given language tags.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#forLanguageTags(java.lang.String)>
pub fn LocaleListCompat::for_language_tags(list : String?) -> LocaleListCompat {
  let args = m_locale_list_compat__for_language_tags.borrow_args(1)
  args.set_string_opt(0, list)
  let value = m_locale_list_compat__for_language_tags.invoke_static_obj(args)
  args.drop_locals()
  m_locale_list_compat__for_language_tags.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"get", b"(I)Ljava/util/Locale;", false,
)

///|
/// Retrieves the `Locale` at the specified index.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#get(int)>
pub fn LocaleListCompat::get(
  self : LocaleListCompat,
  index : Int32,
) -> @JavaUtil.Locale? {
  let value = m_locale_list_compat__get.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_locale_list_compat__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"getDefault", b"()Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// The result is guaranteed to include the default Locale returned by Locale.getDefault(), but not necessarily at the top of the list.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#getDefault()>
pub fn LocaleListCompat::get_default() -> LocaleListCompat {
  let value = m_locale_list_compat__get_default.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__get_first_match : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"getFirstMatch", b"([Ljava/lang/String;)Ljava/util/Locale;",
  false,
)

///|
/// Returns the first match in the locale list given an unordered array of supported locales in BCP 47 format.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#getFirstMatch(java.lang.String[])>
pub fn LocaleListCompat::get_first_match(
  self : LocaleListCompat,
  supported_locales : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> @JavaUtil.Locale? {
  let value = m_locale_list_compat__get_first_match.invoke_obj_obj(
    self.0,
    supported_locales.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_locale_list_compat__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#hashCode()>
pub fn LocaleListCompat::hash_code(self : LocaleListCompat) -> Int32 {
  let value = m_locale_list_compat__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_locale_list_compat__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"indexOf", b"(Ljava/util/Locale;)I", false,
)

///|
/// Searches this `LocaleListCompat` for the specified `Locale` and returns the index of the first occurrence.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#indexOf(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] LocaleListCompat::index_of(
  self : LocaleListCompat,
  locale : T?,
) -> Int32 {
  let held0 = match locale {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale().as_jobject()
  }
  let value = m_locale_list_compat__index_of.invoke_i32_obj(self.0, held0)
  value
}

///|
let m_locale_list_compat__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"isEmpty", b"()Z", false,
)

///|
/// Returns whether the `LocaleListCompat` contains no `Locale` items.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#isEmpty()>
pub fn LocaleListCompat::is_empty(self : LocaleListCompat) -> Bool {
  let value = m_locale_list_compat__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_locale_list_compat__matches_language_and_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"matchesLanguageAndScript", b"(Ljava/util/Locale;Ljava/util/Locale;)Z",
  true,
)

///|
/// Determine whether two locales are considered a match, even if they are not exactly equal.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#matchesLanguageAndScript(java.util.Locale,%20java.util.Locale)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : @JavaUtil.IsLocale] LocaleListCompat::matches_language_and_script(
  supported : T0,
  desired : T1,
) -> Bool {
  let args = m_locale_list_compat__matches_language_and_script.borrow_args(2)
  let held0 = supported.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = desired.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_list_compat__matches_language_and_script.invoke_static_bool(
    args,
  )
  m_locale_list_compat__matches_language_and_script.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_locale_list_compat__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"size", b"()I", false,
)

///|
/// Returns the number of `Locale` items in this `LocaleListCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#size()>
pub fn LocaleListCompat::size(self : LocaleListCompat) -> Int32 {
  let value = m_locale_list_compat__size.invoke_i32_0(self.0)
  value
}

///|
let m_locale_list_compat__to_language_tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"toLanguageTags", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieves a String representation of the language tags in this list.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#toLanguageTags()>
pub fn LocaleListCompat::to_language_tags(self : LocaleListCompat) -> String {
  let value = m_locale_list_compat__to_language_tags.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale_list_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#toString()>
pub fn LocaleListCompat::to_string_(self : LocaleListCompat) -> String {
  let value = m_locale_list_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale_list_compat__unwrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"unwrap", b"()Ljava/lang/Object;", false,
)

///|
/// Gets the underlying framework object.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#unwrap()>
pub fn LocaleListCompat::unwrap(self : LocaleListCompat) -> @JavaLang.Object? {
  let value = m_locale_list_compat__unwrap.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_locale_list_compat__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"wrap", b"(Landroid/os/LocaleList;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Creates a new instance of `LocaleListCompat` from the Locale list.
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#wrap(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] LocaleListCompat::wrap(
  locale_list : T,
) -> LocaleListCompat {
  let value = m_locale_list_compat__wrap.invoke_static_obj_obj(
    locale_list.as_locale_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_list_compat__wrap_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/LocaleListCompat", b"wrap", b"(Ljava/lang/Object;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/LocaleListCompat#wrap(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocaleListCompat::wrap_object(
  locale_list : T,
) -> LocaleListCompat? {
  let value = m_locale_list_compat__wrap_object.invoke_static_obj_obj(
    locale_list.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocaleListCompat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleListCompat::cast(
  obj : T,
) -> LocaleListCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
