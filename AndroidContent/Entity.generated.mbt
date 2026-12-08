///|
/// A representation of a item using ContentValues.
/// Docs: <https://developer.android.com/reference/android/content/Entity>
/// java: android.content.Entity
pub struct Entity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Entity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Entity with fn from_jobject(obj) {
  Entity(obj)
}

///|
pub impl @JniRuntime.JavaObject for Entity with fn static_class_name() {
  Some(b"android/content/Entity")
}

///|
pub impl Eq for Entity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Entity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Entity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Entity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Entity with Eq::{equal, not_equal}

///|
pub extend Entity with Hash::{hash_combine, hash}

///|
pub extend Entity with Show::{output, to_string}

///|
pub impl @debug.Debug for Entity with fn to_repr(self) {
  @debug.Repr::opaque_("Entity", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Entity with @debug.Debug::{to_repr}

///|
pub(open) trait IsEntity {
  fn as_entity(Self) -> Entity
}

///|
pub impl IsEntity for Entity with fn as_entity(self) {
  self
}

///|
pub extend Entity with IsEntity::{as_entity}

///|
pub impl @JavaLang.IsObject for Entity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Entity with @JavaLang.IsObject::{as_object}

///|
let m_entity__add_sub_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity", b"addSubValue", b"(Landroid/net/Uri;Landroid/content/ContentValues;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity#addSubValue(android.net.Uri,%20android.content.ContentValues)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsContentValues] Entity::add_sub_value(
  self : Entity,
  uri : T0,
  values : T1,
) -> Unit {
  m_entity__add_sub_value.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    values.as_content_values().as_jobject(),
  )
}

///|
let m_entity__entity_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity", b"getEntityValues", b"()Landroid/content/ContentValues;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity#getEntityValues()>
pub fn Entity::entity_values(self : Entity) -> ContentValues? {
  let value = m_entity__entity_values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ContentValues::from_jobject(obj))
  }
}

///|
let m_entity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity", b"<init>", b"(Landroid/content/ContentValues;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity#Entity(android.content.ContentValues)>
pub fn[T : IsContentValues] Entity::new(values : T) -> Entity {
  let made = m_entity__new.invoke_new_obj(
    values.as_content_values().as_jobject(),
  )
  match made {
    Some(obj) => Entity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Entity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_entity__sub_values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity", b"getSubValues", b"()Ljava/util/ArrayList;", false,
)

///|
/// signature: ()Ljava/util/ArrayList<Landroid/content/Entity$NamedContentValues;>;
/// Docs: <https://developer.android.com/reference/android/content/Entity#getSubValues()>
pub fn Entity::sub_values(
  self : Entity,
) -> @JavaUtil.ArrayList[Entity_NamedContentValues]? {
  let value = m_entity__sub_values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_entity__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/Entity", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/Entity#toString()>
pub fn Entity::to_string_(self : Entity) -> String? {
  let value = m_entity__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Entity::cast(obj : T) -> Entity? {
  @JniRuntime.cast(obj.as_jobject())
}
