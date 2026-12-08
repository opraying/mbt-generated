///|
/// This table contains people.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People>
/// java: android.provider.Contacts$People
pub struct Contacts_People(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Contacts_People with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People with fn from_jobject(obj) {
  Contacts_People(obj)
}

///|
pub impl @JniRuntime.JavaObject for Contacts_People with fn static_class_name() {
  Some(b"android/provider/Contacts$People")
}

///|
pub impl Eq for Contacts_People with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Contacts_People with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Contacts_People with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Contacts_People with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Contacts_People with Eq::{equal, not_equal}

///|
pub extend Contacts_People with Hash::{hash_combine, hash}

///|
pub extend Contacts_People with Show::{output, to_string}

///|
pub impl @debug.Debug for Contacts_People with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Contacts_People",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Contacts_People with @debug.Debug::{to_repr}

///|
pub(open) trait IsContacts_People {
  fn as_contacts_people(Self) -> Contacts_People
}

///|
pub impl IsContacts_People for Contacts_People with fn as_contacts_people(self) {
  self
}

///|
pub extend Contacts_People with IsContacts_People::{as_contacts_people}

///|
pub impl IsBaseColumns for Contacts_People with fn as_base_columns(self) {
  BaseColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People with IsBaseColumns::{as_base_columns}

///|
pub impl IsContacts_PeopleColumns for Contacts_People with fn as_contacts_people_columns(
  self,
) {
  Contacts_PeopleColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People with IsContacts_PeopleColumns::{
  as_contacts_people_columns,
}

///|
pub impl IsContacts_PhonesColumns for Contacts_People with fn as_contacts_phones_columns(
  self,
) {
  Contacts_PhonesColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People with IsContacts_PhonesColumns::{
  as_contacts_phones_columns,
}

///|
pub impl IsContacts_PresenceColumns for Contacts_People with fn as_contacts_presence_columns(
  self,
) {
  Contacts_PresenceColumns::from_jobject(self.0)
}

///|
pub extend Contacts_People with IsContacts_PresenceColumns::{
  as_contacts_presence_columns,
}

///|
pub impl @JavaLang.IsObject for Contacts_People with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Contacts_People with @JavaLang.IsObject::{as_object}

///|
let f_contacts_people__content_filter_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$People", b"CONTENT_FILTER_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#CONTENT_FILTER_URI>
pub fn Contacts_People::get_content_filter_uri() -> @AndroidNet.Uri? {
  match f_contacts_people__content_filter_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#CONTENT_ITEM_TYPE>
pub const Contacts_People_CONTENT_ITEM_TYPE : String = "vnd.android.cursor.item/person"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#CONTENT_TYPE>
pub const Contacts_People_CONTENT_TYPE : String = "vnd.android.cursor.dir/person"

///|
let f_contacts_people__content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$People", b"CONTENT_URI", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#CONTENT_URI>
pub fn Contacts_People::get_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_people__content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#DEFAULT_SORT_ORDER>
pub const Contacts_People_DEFAULT_SORT_ORDER : String = "name ASC"

///|
let f_contacts_people__deleted_content_uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/Contacts$People", b"DELETED_CONTENT_URI", b"Landroid/net/Uri;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#DELETED_CONTENT_URI>
pub fn Contacts_People::get_deleted_content_uri() -> @AndroidNet.Uri? {
  match f_contacts_people__deleted_content_uri.get_static_obj() {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#PRIMARY_EMAIL_ID>
pub const Contacts_People_PRIMARY_EMAIL_ID : String = "primary_email"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#PRIMARY_ORGANIZATION_ID>
pub const Contacts_People_PRIMARY_ORGANIZATION_ID : String = "primary_organization"

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#PRIMARY_PHONE_ID>
pub const Contacts_People_PRIMARY_PHONE_ID : String = "primary_phone"

///|
let m_contacts_people__add_to_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"addToGroup", b"(Landroid/content/ContentResolver;JLjava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Adds a person to a group referred to by name.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#addToGroup(android.content.ContentResolver,%20long,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_People::add_to_group(
  resolver : T,
  person_id : Int64,
  group_name : String,
) -> @AndroidNet.Uri? {
  let args = m_contacts_people__add_to_group.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, person_id)
  args.set_string(2, group_name)
  let value = m_contacts_people__add_to_group.invoke_static_obj(args)
  args.drop_locals()
  m_contacts_people__add_to_group.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_people__add_to_group_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"addToGroup", b"(Landroid/content/ContentResolver;JJ)Landroid/net/Uri;",
  true,
)

///|
/// Adds a person to a group.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#addToGroup(android.content.ContentResolver,%20long,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_People::add_to_group_long(
  resolver : T,
  person_id : Int64,
  group_id : Int64,
) -> @AndroidNet.Uri? {
  let args = m_contacts_people__add_to_group_long.borrow_args(3)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, person_id)
  args.set_i64(2, group_id)
  let value = m_contacts_people__add_to_group_long.invoke_static_obj(args)
  m_contacts_people__add_to_group_long.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_people__add_to_my_contacts_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"addToMyContactsGroup", b"(Landroid/content/ContentResolver;J)Landroid/net/Uri;",
  true,
)

///|
/// Adds a person to the My Contacts group.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#addToMyContactsGroup(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_People::add_to_my_contacts_group(
  resolver : T,
  person_id : Int64,
) -> @AndroidNet.Uri? {
  let args = m_contacts_people__add_to_my_contacts_group.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, person_id)
  let value = m_contacts_people__add_to_my_contacts_group.invoke_static_obj(
    args,
  )
  m_contacts_people__add_to_my_contacts_group.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_people__create_person_in_my_contacts_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"createPersonInMyContactsGroup", b"(Landroid/content/ContentResolver;Landroid/content/ContentValues;)Landroid/net/Uri;",
  true,
)

///|
/// Creates a new contacts and adds it to the "My Contacts" group.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#createPersonInMyContactsGroup(android.content.ContentResolver,%20android.content.ContentValues)>
pub fn[
  T0 : @AndroidContent.IsContentResolver,
  T1 : @AndroidContent.IsContentValues,
] Contacts_People::create_person_in_my_contacts_group(
  resolver : T0,
  values : T1,
) -> @AndroidNet.Uri? {
  let args = m_contacts_people__create_person_in_my_contacts_group.borrow_args(
    2,
  )
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_people__create_person_in_my_contacts_group.invoke_static_obj(
    args,
  )
  m_contacts_people__create_person_in_my_contacts_group.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_contacts_people__load_contact_photo : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"loadContactPhoto", b"(Landroid/content/Context;Landroid/net/Uri;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Opens an InputStream for the person's photo and returns the photo as a Bitmap.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#loadContactPhoto(android.content.Context,%20android.net.Uri,%20int,%20android.graphics.BitmapFactory.Options)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @AndroidNet.IsUri,
  T3 : @AndroidGraphics.IsBitmapFactory_Options,
] Contacts_People::load_contact_photo(
  context : T0,
  person : T1,
  placeholder_image_resource : Int32,
  options : T3,
) -> @AndroidGraphics.Bitmap? {
  let args = m_contacts_people__load_contact_photo.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = person.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, placeholder_image_resource)
  let held3 = options.as_bitmap_factory_options().as_jobject()
  args.set_obj(3, held3)
  let value = m_contacts_people__load_contact_photo.invoke_static_obj(args)
  m_contacts_people__load_contact_photo.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_contacts_people__mark_as_contacted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"markAsContacted", b"(Landroid/content/ContentResolver;J)V",
  true,
)

///|
/// This API is no longer supported as of O.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#markAsContacted(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_People::mark_as_contacted(
  resolver : T,
  person_id : Int64,
) -> Unit {
  let args = m_contacts_people__mark_as_contacted.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, person_id)
  m_contacts_people__mark_as_contacted.invoke_static_void(args)
  m_contacts_people__mark_as_contacted.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_contacts_people__open_contact_photo_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"openContactPhotoInputStream", b"(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/io/InputStream;",
  true,
)

///|
/// Opens an InputStream for the person's photo and returns the photo as a Bitmap.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#openContactPhotoInputStream(android.content.ContentResolver,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] Contacts_People::open_contact_photo_input_stream(
  cr : T0,
  person : T1,
) -> @JavaIo.InputStream? {
  let args = m_contacts_people__open_contact_photo_input_stream.borrow_args(2)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = person.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_contacts_people__open_contact_photo_input_stream.invoke_static_obj(
    args,
  )
  m_contacts_people__open_contact_photo_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_contacts_people__query_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"queryGroups", b"(Landroid/content/ContentResolver;J)Landroid/database/Cursor;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#queryGroups(android.content.ContentResolver,%20long)>
pub fn[T : @AndroidContent.IsContentResolver] Contacts_People::query_groups(
  resolver : T,
  person : Int64,
) -> @AndroidDatabase.Cursor? {
  let args = m_contacts_people__query_groups.borrow_args(2)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, person)
  let value = m_contacts_people__query_groups.invoke_static_obj(args)
  m_contacts_people__query_groups.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@AndroidDatabase.Cursor::from_jobject(obj))
  }
}

///|
let m_contacts_people__set_photo_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Contacts$People", b"setPhotoData", b"(Landroid/content/ContentResolver;Landroid/net/Uri;[B)V",
  true,
)

///|
/// Set the photo for this person.
/// Docs: <https://developer.android.com/reference/android/provider/Contacts.People#setPhotoData(android.content.ContentResolver,%20android.net.Uri,%20byte[])>
pub fn[T0 : @AndroidContent.IsContentResolver, T1 : @AndroidNet.IsUri] Contacts_People::set_photo_data(
  cr : T0,
  person : T1,
  data : @JniRuntime.JByteArray,
) -> Unit {
  let args = m_contacts_people__set_photo_data.borrow_args(3)
  let held0 = cr.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = person.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  m_contacts_people__set_photo_data.invoke_static_void(args)
  m_contacts_people__set_photo_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] Contacts_People::cast(
  obj : T,
) -> Contacts_People? {
  @JniRuntime.cast(obj.as_jobject())
}
