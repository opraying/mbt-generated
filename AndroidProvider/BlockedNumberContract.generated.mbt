///|
/// The contract between the blockednumber provider and applications.
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract>
/// java: android.provider.BlockedNumberContract
pub struct BlockedNumberContract(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract with fn from_jobject(
  obj,
) {
  BlockedNumberContract(obj)
}

///|
pub impl @JniRuntime.JavaObject for BlockedNumberContract with fn static_class_name() {
  Some(b"android/provider/BlockedNumberContract")
}

///|
pub impl Eq for BlockedNumberContract with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BlockedNumberContract with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BlockedNumberContract with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BlockedNumberContract with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BlockedNumberContract with Eq::{equal, not_equal}

///|
pub extend BlockedNumberContract with Hash::{hash_combine, hash}

///|
pub extend BlockedNumberContract with Show::{output, to_string}

///|
pub impl @debug.Debug for BlockedNumberContract with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BlockedNumberContract",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BlockedNumberContract with @debug.Debug::{to_repr}

///|
pub(open) trait IsBlockedNumberContract {
  fn as_blocked_number_contract(Self) -> BlockedNumberContract
}

///|
pub impl IsBlockedNumberContract for BlockedNumberContract with fn as_blocked_number_contract(
  self,
) {
  self
}

///|
pub extend BlockedNumberContract with IsBlockedNumberContract::{
  as_blocked_number_contract,
}

///|
pub impl @JavaLang.IsObject for BlockedNumberContract with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BlockedNumberContract with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract#AUTHORITY>
pub const BlockedNumberContract_AUTHORITY : String = "com.android.blockednumber"

///|
let f_blocked_number_contract__authority_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/BlockedNumberContract", b"AUTHORITY_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract#AUTHORITY_URI>
pub fn BlockedNumberContract::get_authority_uri() -> @AndroidNet.Uri? {
  match f_blocked_number_contract__authority_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_blocked_number_contract__can_current_user_block_numbers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/BlockedNumberContract", b"canCurrentUserBlockNumbers", b"(Landroid/content/Context;)Z",
  true,
)

///|
/// Checks if blocking numbers is supported for the current user.
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract#canCurrentUserBlockNumbers(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BlockedNumberContract::can_current_user_block_numbers(
  context : T,
) -> Bool {
  let value = m_blocked_number_contract__can_current_user_block_numbers.invoke_static_bool_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_blocked_number_contract__is_blocked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/BlockedNumberContract", b"isBlocked", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  true,
)

///|
/// Returns whether a given number is in the blocked list.
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract#isBlocked(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] BlockedNumberContract::is_blocked(
  context : T,
  phone_number : String,
) -> Bool {
  let args = m_blocked_number_contract__is_blocked.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, phone_number)
  let value = m_blocked_number_contract__is_blocked.invoke_static_bool(args)
  args.drop_locals()
  m_blocked_number_contract__is_blocked.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_blocked_number_contract__unblock : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/BlockedNumberContract", b"unblock", b"(Landroid/content/Context;Ljava/lang/String;)I",
  true,
)

///|
/// Unblocks the `phoneNumber` if it is blocked.
/// Docs: <https://developer.android.com/reference/android/provider/BlockedNumberContract#unblock(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] BlockedNumberContract::unblock(
  context : T,
  phone_number : String,
) -> Int32 {
  let args = m_blocked_number_contract__unblock.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, phone_number)
  let value = m_blocked_number_contract__unblock.invoke_static_i32(args)
  args.drop_locals()
  m_blocked_number_contract__unblock.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BlockedNumberContract::cast(
  obj : T,
) -> BlockedNumberContract? {
  @JniRuntime.cast(obj.as_jobject())
}
