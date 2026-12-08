///|
/// Docs: <https://developer.android.com/reference/android/content/Entity.NamedContentValues>
/// java: android.content.Entity$NamedContentValues
pub struct Entity_NamedContentValues(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Entity_NamedContentValues with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Entity_NamedContentValues with fn from_jobject(
  obj,
) {
  Entity_NamedContentValues(obj)
}

///|
pub impl @JniRuntime.JavaObject for Entity_NamedContentValues with fn static_class_name() {
  Some(b"android/content/Entity$NamedContentValues")
}

///|
pub impl Eq for Entity_NamedContentValues with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Entity_NamedContentValues with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Entity_NamedContentValues with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Entity_NamedContentValues with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Entity_NamedContentValues with Eq::{equal, not_equal}

///|
pub extend Entity_NamedContentValues with Hash::{hash_combine, hash}

///|
pub extend Entity_NamedContentValues with Show::{output, to_string}

///|
pub impl @debug.Debug for Entity_NamedContentValues with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Entity_NamedContentValues",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Entity_NamedContentValues with @debug.Debug::{to_repr}

///|
pub(open) trait IsEntity_NamedContentValues {
  fn as_entity_named_content_values(Self) -> Entity_NamedContentValues
}

///|
pub impl IsEntity_NamedContentValues for Entity_NamedContentValues with fn as_entity_named_content_values(
  self,
) {
  self
}

///|
pub extend Entity_NamedContentValues with IsEntity_NamedContentValues::{
  as_entity_named_content_values,
}

///|
pub impl @JavaLang.IsObject for Entity_NamedContentValues with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Entity_NamedContentValues with @JavaLang.IsObject::{as_object}

///|
let f_entity_named_content_values__uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Entity$NamedContentValues", b"uri", b"Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity.NamedContentValues#uri>
pub fn Entity_NamedContentValues::get_uri(
  self : Entity_NamedContentValues,
) -> @AndroidNet.Uri? {
  match f_entity_named_content_values__uri.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let f_entity_named_content_values__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/Entity$NamedContentValues", b"values", b"Landroid/content/ContentValues;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity.NamedContentValues#values>
pub fn Entity_NamedContentValues::get_values(
  self : Entity_NamedContentValues,
) -> ContentValues? {
  match f_entity_named_content_values__values.get_obj(self.0) {
    None => None
    Some(obj) => Some(ContentValues::from_jobject(obj))
  }
}

///|
let m_entity_named_content_values__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity$NamedContentValues", b"<init>", b"(Landroid/net/Uri;Landroid/content/ContentValues;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity.NamedContentValues#NamedContentValues(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] Entity_NamedContentValues::new(
  uri : T0,
  values : T1,
) -> Entity_NamedContentValues {
  let args = m_entity_named_content_values__new.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = values.as_content_values().as_jobject()
  args.set_obj(1, held1)
  let made = m_entity_named_content_values__new.invoke_new(args)
  m_entity_named_content_values__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Entity_NamedContentValues::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Entity_NamedContentValues::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Entity_NamedContentValues::cast(
  obj : T,
) -> Entity_NamedContentValues? {
  @JniRuntime.cast(obj.as_jobject())
}
