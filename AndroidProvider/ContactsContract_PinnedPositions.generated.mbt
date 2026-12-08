///|
/// Contact-specific information about whether or not a contact has been pinned by the user at a particular position within the system contact application's user interface.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions>
/// java: android.provider.ContactsContract$PinnedPositions
pub struct ContactsContract_PinnedPositions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PinnedPositions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PinnedPositions with fn from_jobject(
  obj,
) {
  ContactsContract_PinnedPositions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_PinnedPositions with fn static_class_name() {
  Some(b"android/provider/ContactsContract$PinnedPositions")
}

///|
pub impl Eq for ContactsContract_PinnedPositions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_PinnedPositions with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_PinnedPositions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_PinnedPositions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_PinnedPositions with Eq::{equal, not_equal}

///|
pub extend ContactsContract_PinnedPositions with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_PinnedPositions with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_PinnedPositions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_PinnedPositions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_PinnedPositions with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_PinnedPositions {
  fn as_contacts_contract_pinned_positions(Self) -> ContactsContract_PinnedPositions
}

///|
pub impl IsContactsContract_PinnedPositions for ContactsContract_PinnedPositions with fn as_contacts_contract_pinned_positions(
  self,
) {
  self
}

///|
pub extend ContactsContract_PinnedPositions with IsContactsContract_PinnedPositions::{
  as_contacts_contract_pinned_positions,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_PinnedPositions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_PinnedPositions with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions#DEMOTED>
pub const ContactsContract_PinnedPositions_DEMOTED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions#UNPINNED>
pub const ContactsContract_PinnedPositions_UNPINNED : Int32 = 0

///|
let m_contacts_contract_pinned_positions__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$PinnedPositions", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions#PinnedPositions()>
pub fn ContactsContract_PinnedPositions::new() -> ContactsContract_PinnedPositions {
  let made = m_contacts_contract_pinned_positions__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_PinnedPositions::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_PinnedPositions::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_contacts_contract_pinned_positions__pin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$PinnedPositions", b"pin", b"(Landroid/content/ContentResolver;JI)V",
  true,
)

///|
/// Pins a contact at a provided position, or unpins a contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions#pin(android.content.ContentResolver,%20long,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_PinnedPositions::pin(
  content_resolver : T,
  contact_id : Int64,
  pinned_position : Int32,
) -> Unit {
  let args = m_contacts_contract_pinned_positions__pin.borrow_args(3)
  let held0 = content_resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, contact_id)
  args.set_i32(2, pinned_position)
  m_contacts_contract_pinned_positions__pin.invoke_static_void(args)
  m_contacts_contract_pinned_positions__pin.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_contacts_contract_pinned_positions__undemote : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$PinnedPositions", b"undemote", b"(Landroid/content/ContentResolver;J)V",
  true,
)

///|
/// Undemotes a formerly demoted contact.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.PinnedPositions#undemote(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] ContactsContract_PinnedPositions::undemote(
  content_resolver : T,
  contact_id : Int64,
) -> Unit {
  let args = m_contacts_contract_pinned_positions__undemote.borrow_args(2)
  let held0 = content_resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, contact_id)
  m_contacts_contract_pinned_positions__undemote.invoke_static_void(args)
  m_contacts_contract_pinned_positions__undemote.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_PinnedPositions::cast(
  obj : T,
) -> ContactsContract_PinnedPositions? {
  @JniRuntime.cast(obj.as_jobject())
}
