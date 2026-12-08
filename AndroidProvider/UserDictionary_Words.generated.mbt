///|
/// Contains the user defined words.
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words>
/// java: android.provider.UserDictionary$Words
pub struct UserDictionary_Words(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserDictionary_Words with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserDictionary_Words with fn from_jobject(
  obj,
) {
  UserDictionary_Words(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserDictionary_Words with fn static_class_name() {
  Some(b"android/provider/UserDictionary$Words")
}

///|
pub impl Eq for UserDictionary_Words with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserDictionary_Words with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserDictionary_Words with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserDictionary_Words with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserDictionary_Words with Eq::{equal, not_equal}

///|
pub extend UserDictionary_Words with Hash::{hash_combine, hash}

///|
pub extend UserDictionary_Words with Show::{output, to_string}

///|
pub impl @debug.Debug for UserDictionary_Words with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserDictionary_Words",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserDictionary_Words with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserDictionary_Words {
  fn as_user_dictionary_words(Self) -> UserDictionary_Words
}

///|
pub impl IsUserDictionary_Words for UserDictionary_Words with fn as_user_dictionary_words(
  self,
) {
  self
}

///|
pub extend UserDictionary_Words with IsUserDictionary_Words::{
  as_user_dictionary_words,
}

///|
pub impl IsBaseColumns for UserDictionary_Words with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend UserDictionary_Words with IsBaseColumns::{as_base_columns}

///|
pub impl @JavaLang.IsObject for UserDictionary_Words with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserDictionary_Words with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#APP_ID>
pub const UserDictionary_Words_APP_ID : String = "appid"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#CONTENT_ITEM_TYPE>
pub const UserDictionary_Words_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/vnd.google.userword"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#CONTENT_TYPE>
pub const UserDictionary_Words_CONTENT_TYPE : String = "vnd.android.cursor.dir/vnd.google.userword"

///|
let f_user_dictionary_words__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/UserDictionary$Words", b"CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#CONTENT_URI>
pub fn UserDictionary_Words::get_content_uri() -> @AndroidNet.Uri? {
  match f_user_dictionary_words__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#DEFAULT_SORT_ORDER>
pub const UserDictionary_Words_DEFAULT_SORT_ORDER : String = "frequency DESC"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#FREQUENCY>
pub const UserDictionary_Words_FREQUENCY : String = "frequency"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#LOCALE>
pub const UserDictionary_Words_LOCALE : String = "locale"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#LOCALE_TYPE_ALL>
pub const UserDictionary_Words_LOCALE_TYPE_ALL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#LOCALE_TYPE_CURRENT>
pub const UserDictionary_Words_LOCALE_TYPE_CURRENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#SHORTCUT>
pub const UserDictionary_Words_SHORTCUT : String = "shortcut"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#WORD>
pub const UserDictionary_Words_WORD : String = "word"

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#_ID>
pub const UserDictionary_Words__ID : String = "_id"

///|
let m_user_dictionary_words__add_word : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/UserDictionary$Words", b"addWord", b"(Landroid/content/Context;Ljava/lang/String;II)V",
  true,
)

///|
/// Adds a word to the dictionary, with the given frequency and the specified specified locale type.
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#addWord(android.content.Context,%20java.lang.String,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] UserDictionary_Words::add_word(
  context : T,
  word : String,
  frequency : Int32,
  locale_type : Int32,
) -> Unit {
  let args = m_user_dictionary_words__add_word.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, word)
  args.set_i32(2, frequency)
  args.set_i32(3, locale_type)
  m_user_dictionary_words__add_word.invoke_static_void(args)
  args.drop_locals()
  m_user_dictionary_words__add_word.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_user_dictionary_words__add_word_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/UserDictionary$Words", b"addWord", b"(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/util/Locale;)V",
  true,
)

///|
/// Adds a word to the dictionary, with the given frequency and the specified locale type.
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#addWord(android.content.Context,%20java.lang.String,%20int,%20java.lang.String,%20java.util.Locale)>
pub fn[T0 : @AndroidContent.IsContext, T4 : @JavaUtil.IsLocale] UserDictionary_Words::add_word_string_locale(
  context : T0,
  word : String,
  frequency : Int32,
  shortcut : String,
  locale : T4,
) -> Unit {
  let args = m_user_dictionary_words__add_word_string_locale.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, word)
  args.set_i32(2, frequency)
  args.set_string(3, shortcut)
  let held4 = locale.as_locale().as_jobject()
  args.set_obj(4, held4)
  m_user_dictionary_words__add_word_string_locale.invoke_static_void(args)
  args.drop_locals()
  m_user_dictionary_words__add_word_string_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
}

///|
let m_user_dictionary_words__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/UserDictionary$Words", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/UserDictionary.Words#Words()>
pub fn UserDictionary_Words::new() -> UserDictionary_Words {
  let made = m_user_dictionary_words__new.invoke_new_0()
  match made {
    Some(obj) => UserDictionary_Words::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserDictionary_Words::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserDictionary_Words::cast(
  obj : T,
) -> UserDictionary_Words? {
  @JniRuntime.cast(obj.as_jobject())
}
