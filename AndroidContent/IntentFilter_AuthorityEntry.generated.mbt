///|
/// This is an entry for a single authority in the Iterator returned by `#authoritiesIterator()`.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry>
/// java: android.content.IntentFilter$AuthorityEntry
pub struct IntentFilter_AuthorityEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentFilter_AuthorityEntry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter_AuthorityEntry with fn from_jobject(
  obj,
) {
  IntentFilter_AuthorityEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter_AuthorityEntry with fn static_class_name() {
  Some(b"android/content/IntentFilter$AuthorityEntry")
}

///|
pub impl Eq for IntentFilter_AuthorityEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentFilter_AuthorityEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentFilter_AuthorityEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentFilter_AuthorityEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentFilter_AuthorityEntry with Eq::{equal, not_equal}

///|
pub extend IntentFilter_AuthorityEntry with Hash::{hash_combine, hash}

///|
pub extend IntentFilter_AuthorityEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentFilter_AuthorityEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentFilter_AuthorityEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentFilter_AuthorityEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentFilter_AuthorityEntry {
  fn as_intent_filter_authority_entry(Self) -> IntentFilter_AuthorityEntry
}

///|
pub impl IsIntentFilter_AuthorityEntry for IntentFilter_AuthorityEntry with fn as_intent_filter_authority_entry(
  self,
) {
  self
}

///|
pub extend IntentFilter_AuthorityEntry with IsIntentFilter_AuthorityEntry::{
  as_intent_filter_authority_entry,
}

///|
pub impl @JavaLang.IsObject for IntentFilter_AuthorityEntry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentFilter_AuthorityEntry with @JavaLang.IsObject::{as_object}

///|
let m_intent_filter_authority_entry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$AuthorityEntry", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IntentFilter_AuthorityEntry::equals(
  self : IntentFilter_AuthorityEntry,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_intent_filter_authority_entry__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_intent_filter_authority_entry__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$AuthorityEntry", b"getHost", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry#getHost()>
pub fn IntentFilter_AuthorityEntry::host(
  self : IntentFilter_AuthorityEntry,
) -> String? {
  let value = m_intent_filter_authority_entry__host.invoke_string_0(self.0)
  value
}

///|
let m_intent_filter_authority_entry__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$AuthorityEntry", b"match", b"(Landroid/net/Uri;)I",
  false,
)

///|
/// Determine whether this AuthorityEntry matches the given data Uri.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry#match(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] IntentFilter_AuthorityEntry::match_(
  self : IntentFilter_AuthorityEntry,
  data : T,
) -> Int32 {
  let value = m_intent_filter_authority_entry__match_.invoke_i32_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  value
}

///|
let m_intent_filter_authority_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$AuthorityEntry", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry#AuthorityEntry(java.lang.String,%20java.lang.String)>
pub fn IntentFilter_AuthorityEntry::new(
  host : String,
  port : String,
) -> IntentFilter_AuthorityEntry {
  let args = m_intent_filter_authority_entry__new.borrow_args(2)
  args.set_string(0, host)
  args.set_string(1, port)
  let made = m_intent_filter_authority_entry__new.invoke_new(args)
  args.drop_locals()
  m_intent_filter_authority_entry__new.release_args()
  match made {
    Some(obj) => IntentFilter_AuthorityEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter_AuthorityEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_filter_authority_entry__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter$AuthorityEntry", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter.AuthorityEntry#getPort()>
pub fn IntentFilter_AuthorityEntry::port(
  self : IntentFilter_AuthorityEntry,
) -> Int32 {
  let value = m_intent_filter_authority_entry__port.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentFilter_AuthorityEntry::cast(
  obj : T,
) -> IntentFilter_AuthorityEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
