///|
/// Users should implement this interface to persist the given `Token` (across app restarts).
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TokenStore>
/// java: androidx.browser.trusted.TokenStore
pub struct TokenStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TokenStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TokenStore with fn from_jobject(obj) {
  TokenStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for TokenStore with fn static_class_name() {
  Some(b"androidx/browser/trusted/TokenStore")
}

///|
pub impl Eq for TokenStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TokenStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TokenStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TokenStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TokenStore with Eq::{equal, not_equal}

///|
pub extend TokenStore with Hash::{hash_combine, hash}

///|
pub extend TokenStore with Show::{output, to_string}

///|
pub impl @debug.Debug for TokenStore with fn to_repr(self) {
  @debug.Repr::opaque_("TokenStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TokenStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsTokenStore {
  fn as_token_store(Self) -> TokenStore
}

///|
pub impl IsTokenStore for TokenStore with fn as_token_store(self) {
  self
}

///|
pub extend TokenStore with IsTokenStore::{as_token_store}

///|
pub impl @JavaLang.IsObject for TokenStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TokenStore with @JavaLang.IsObject::{as_object}

///|
let m_token_store__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TokenStore", b"load", b"()Landroidx/browser/trusted/Token;",
  false,
)

///|
/// This method returns the `Token` previously persisted by a call to `#store`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TokenStore#load()>
pub fn TokenStore::load(self : TokenStore) -> Token? {
  let value = m_token_store__load.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Token::from_jobject(obj))
  }
}

///|
let m_token_store__store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TokenStore", b"store", b"(Landroidx/browser/trusted/Token;)V",
  false,
)

///|
/// This method should persist the given `Token`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TokenStore#store(androidx.browser.trusted.Token)>
pub fn[T : IsToken] TokenStore::store(self : TokenStore, token : T?) -> Unit {
  let held0 = match token {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_token().as_jobject()
  }
  m_token_store__store.invoke_void_obj(self.0, held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TokenStore::cast(obj : T) -> TokenStore? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.trusted.TokenStore`.
pub fn TokenStore::implement(
  store? : (Token?) -> Unit raise?,
  load? : () -> Token? raise?,
) -> TokenStore raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/trusted/TokenStore"],
    (__sig, __args) => {
      if __sig == "store(Landroidx/browser/trusted/Token;)V" &&
        __args.length() >= 1 {
        match store {
          None => None
          Some(__cb) => {
            let __a0 : Token? = match __args[0] {
              None => None
              Some(obj) => Some(Token::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "load()Landroidx/browser/trusted/Token;" {
        match load {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  TokenStore::from_jobject(__proxy)
}
