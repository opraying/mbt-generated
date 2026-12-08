///|
/// Helper methods to display QuickContact dialogs that display all the information belonging to a specific `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact>
/// java: android.provider.ContactsContract$QuickContact
pub struct ContactsContract_QuickContact(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_QuickContact with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_QuickContact with fn from_jobject(
  obj,
) {
  ContactsContract_QuickContact(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_QuickContact with fn static_class_name() {
  Some(b"android/provider/ContactsContract$QuickContact")
}

///|
pub impl Eq for ContactsContract_QuickContact with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_QuickContact with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_QuickContact with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_QuickContact with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_QuickContact with Eq::{equal, not_equal}

///|
pub extend ContactsContract_QuickContact with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_QuickContact with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_QuickContact with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_QuickContact",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_QuickContact with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_QuickContact {
  fn as_contacts_contract_quick_contact(Self) -> ContactsContract_QuickContact
}

///|
pub impl IsContactsContract_QuickContact for ContactsContract_QuickContact with fn as_contacts_contract_quick_contact(
  self,
) {
  self
}

///|
pub extend ContactsContract_QuickContact with IsContactsContract_QuickContact::{
  as_contacts_contract_quick_contact,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_QuickContact with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_QuickContact with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#ACTION_QUICK_CONTACT>
pub const ContactsContract_QuickContact_ACTION_QUICK_CONTACT : String = "android.provider.action.QUICK_CONTACT"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#EXTRA_EXCLUDE_MIMES>
pub const ContactsContract_QuickContact_EXTRA_EXCLUDE_MIMES : String = "android.provider.extra.EXCLUDE_MIMES"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#EXTRA_MODE>
pub const ContactsContract_QuickContact_EXTRA_MODE : String = "android.provider.extra.MODE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#EXTRA_PRIORITIZED_MIMETYPE>
pub const ContactsContract_QuickContact_EXTRA_PRIORITIZED_MIMETYPE : String = "android.provider.extra.PRIORITIZED_MIMETYPE"

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#MODE_LARGE>
pub const ContactsContract_QuickContact_MODE_LARGE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#MODE_MEDIUM>
pub const ContactsContract_QuickContact_MODE_MEDIUM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#MODE_SMALL>
pub const ContactsContract_QuickContact_MODE_SMALL : Int32 = 1

///|
let m_contacts_contract_quick_contact__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$QuickContact", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#QuickContact()>
pub fn ContactsContract_QuickContact::new() -> ContactsContract_QuickContact {
  let made = m_contacts_contract_quick_contact__new.invoke_new_0()
  match made {
    Some(obj) => ContactsContract_QuickContact::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContactsContract_QuickContact::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_contacts_contract_quick_contact__show_quick_contact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$QuickContact", b"showQuickContact", b"(Landroid/content/Context;Landroid/graphics/Rect;Landroid/net/Uri;I[Ljava/lang/String;)V",
  true,
)

///|
/// Trigger a dialog that lists the various methods of interacting with the requested `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#showQuickContact(android.content.Context,%20android.graphics.Rect,%20android.net.Uri,%20int,%20java.lang.String[])>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidNet.IsUri,
] ContactsContract_QuickContact::show_quick_contact(
  context : T0,
  target : T1,
  lookup_uri : T2,
  mode : Int32,
  exclude_mimes : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_contacts_contract_quick_contact__show_quick_contact.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = lookup_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, mode)
  let held4 = exclude_mimes.as_jobject()
  args.set_obj(4, held4)
  m_contacts_contract_quick_contact__show_quick_contact.invoke_static_void(args)
  m_contacts_contract_quick_contact__show_quick_contact.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
}

///|
let m_contacts_contract_quick_contact__show_quick_contact_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$QuickContact", b"showQuickContact", b"(Landroid/content/Context;Landroid/graphics/Rect;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Trigger a dialog that lists the various methods of interacting with the requested `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#showQuickContact(android.content.Context,%20android.graphics.Rect,%20android.net.Uri,%20java.lang.String[],%20java.lang.String)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidNet.IsUri,
] ContactsContract_QuickContact::show_quick_contact_array_string_string(
  context : T0,
  target : T1,
  lookup_uri : T2,
  exclude_mimes : @JniRuntime.JObjectArray[@JavaLang.JString],
  prioritized_mime_type : String,
) -> Unit {
  let args = m_contacts_contract_quick_contact__show_quick_contact_array_string_string.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = lookup_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = exclude_mimes.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, prioritized_mime_type)
  m_contacts_contract_quick_contact__show_quick_contact_array_string_string.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_contacts_contract_quick_contact__show_quick_contact_array_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_contacts_contract_quick_contact__show_quick_contact_view_uri_array_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$QuickContact", b"showQuickContact", b"(Landroid/content/Context;Landroid/view/View;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;)V",
  true,
)

///|
/// Trigger a dialog that lists the various methods of interacting with the requested `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#showQuickContact(android.content.Context,%20android.view.View,%20android.net.Uri,%20java.lang.String[],%20java.lang.String)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsView,
  T2 : @AndroidNet.IsUri,
] ContactsContract_QuickContact::show_quick_contact_view_uri_array_string_string(
  context : T0,
  target : T1,
  lookup_uri : T2,
  exclude_mimes : @JniRuntime.JObjectArray[@JavaLang.JString],
  prioritized_mime_type : String,
) -> Unit {
  let args = m_contacts_contract_quick_contact__show_quick_contact_view_uri_array_string_string.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = lookup_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = exclude_mimes.as_jobject()
  args.set_obj(3, held3)
  args.set_string(4, prioritized_mime_type)
  m_contacts_contract_quick_contact__show_quick_contact_view_uri_array_string_string.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_contacts_contract_quick_contact__show_quick_contact_view_uri_array_string_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_contacts_contract_quick_contact__show_quick_contact_view_uri_int_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$QuickContact", b"showQuickContact", b"(Landroid/content/Context;Landroid/view/View;Landroid/net/Uri;I[Ljava/lang/String;)V",
  true,
)

///|
/// Trigger a dialog that lists the various methods of interacting with the requested `Contacts` entry.
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.QuickContact#showQuickContact(android.content.Context,%20android.view.View,%20android.net.Uri,%20int,%20java.lang.String[])>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidView.IsView,
  T2 : @AndroidNet.IsUri,
] ContactsContract_QuickContact::show_quick_contact_view_uri_int_array_string(
  context : T0,
  target : T1,
  lookup_uri : T2,
  mode : Int32,
  exclude_mimes : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_contacts_contract_quick_contact__show_quick_contact_view_uri_int_array_string.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = lookup_uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, mode)
  let held4 = exclude_mimes.as_jobject()
  args.set_obj(4, held4)
  m_contacts_contract_quick_contact__show_quick_contact_view_uri_int_array_string.invoke_static_void(
    args,
  )
  m_contacts_contract_quick_contact__show_quick_contact_view_uri_int_array_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_QuickContact::cast(
  obj : T,
) -> ContactsContract_QuickContact? {
  @JniRuntime.cast(obj.as_jobject())
}
