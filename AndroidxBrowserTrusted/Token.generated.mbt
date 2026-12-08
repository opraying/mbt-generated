///|
/// Stores a package's identity, a combination of its package name and signing certificate.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/Token>
/// java: androidx.browser.trusted.Token
pub struct Token(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Token with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Token with fn from_jobject(obj) {
  Token(obj)
}

///|
pub impl @JniRuntime.JavaObject for Token with fn static_class_name() {
  Some(b"androidx/browser/trusted/Token")
}

///|
pub impl Eq for Token with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Token with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Token with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Token with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Token with Eq::{equal, not_equal}

///|
pub extend Token with Hash::{hash_combine, hash}

///|
pub extend Token with Show::{output, to_string}

///|
pub impl @debug.Debug for Token with fn to_repr(self) {
  @debug.Repr::opaque_("Token", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Token with @debug.Debug::{to_repr}

///|
pub(open) trait IsToken {
  fn as_token(Self) -> Token
}

///|
pub impl IsToken for Token with fn as_token(self) {
  self
}

///|
pub extend Token with IsToken::{as_token}

///|
pub impl @JavaLang.IsObject for Token with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Token with @JavaLang.IsObject::{as_object}

///|
let m_token__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/Token", b"create", b"(Ljava/lang/String;Landroid/content/pm/PackageManager;)Landroidx/browser/trusted/Token;",
  true,
)

///|
/// Creates a `Token` for the given package, taking into account the package name and its signing signature.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/Token#create(java.lang.String,%20android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] Token::create(
  package_name : String,
  package_manager : T,
) -> Token? {
  let args = m_token__create.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = package_manager.as_package_manager().as_jobject()
  args.set_obj(1, held1)
  let value = m_token__create.invoke_static_obj(args)
  args.drop_locals()
  m_token__create.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Token::from_jobject(obj))
  }
}

///|
let m_token__deserialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/Token", b"deserialize", b"([B)Landroidx/browser/trusted/Token;",
  true,
)

///|
/// Reconstructs a `Token` from the output of its `#serialize`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/Token#deserialize(byte[])>
pub fn Token::deserialize(serialized : @JniRuntime.JByteArray) -> Token {
  let value = m_token__deserialize.invoke_static_obj_obj(
    serialized.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Token::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Token::from_jobject(obj)
  }
}

///|
let m_token__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/Token", b"matches", b"(Ljava/lang/String;Landroid/content/pm/PackageManager;)Z",
  false,
)

///|
/// Whether the given package matches the package that was used to create the original Token.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/Token#matches(java.lang.String,%20android.content.pm.PackageManager)>
pub fn[T : @AndroidContentPm.IsPackageManager] Token::matches(
  self : Token,
  package_name : String,
  package_manager : T,
) -> Bool {
  let args = m_token__matches.borrow_args(2)
  args.set_string(0, package_name)
  let held1 = package_manager.as_package_manager().as_jobject()
  args.set_obj(1, held1)
  let value = m_token__matches.invoke_bool(self.0, args)
  args.drop_locals()
  m_token__matches.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_token__serialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/Token", b"serialize", b"()[B", false,
)

///|
/// Serializes the `Token` to a form that can later be restored by the `#deserialize` method.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/Token#serialize()>
pub fn Token::serialize(self : Token) -> @JniRuntime.JByteArray {
  let value = m_token__serialize.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Token::cast(obj : T) -> Token? {
  @JniRuntime.cast(obj.as_jobject())
}
