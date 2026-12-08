///|
/// Provides an immutable reference to an entity that appears repeatedly on different surfaces of the platform.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person>
/// java: androidx.core.app.Person
pub struct Person(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Person with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Person with fn from_jobject(obj) {
  Person(obj)
}

///|
pub impl @JniRuntime.JavaObject for Person with fn static_class_name() {
  Some(b"androidx/core/app/Person")
}

///|
pub impl Eq for Person with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Person with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Person with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Person with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Person with Eq::{equal, not_equal}

///|
pub extend Person with Hash::{hash_combine, hash}

///|
pub extend Person with Show::{output, to_string}

///|
pub impl @debug.Debug for Person with fn to_repr(self) {
  @debug.Repr::opaque_("Person", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Person with @debug.Debug::{to_repr}

///|
pub(open) trait IsPerson {
  fn as_person(Self) -> Person
}

///|
pub impl IsPerson for Person with fn as_person(self) {
  self
}

///|
pub extend Person with IsPerson::{as_person}

///|
pub impl @JavaLang.IsObject for Person with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Person with @JavaLang.IsObject::{as_object}

///|
let m_person__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Person::equals(
  self : Person,
  other_object : T?,
) -> Bool {
  let held0 = match other_object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_person__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_person__from_android_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"fromAndroidPerson", b"(Landroid/app/Person;)Landroidx/core/app/Person;",
  true,
)

///|
/// Converts an Android framework `android.app.Person` to a compat `Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#fromAndroidPerson(android.app.Person)>
pub fn[T : @AndroidApp.IsPerson] Person::from_android_person(
  person : T,
) -> Person {
  let value = m_person__from_android_person.invoke_static_obj_obj(
    person.as_person().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
let m_person__from_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"fromBundle", b"(Landroid/os/Bundle;)Landroidx/core/app/Person;",
  true,
)

///|
/// Extracts and returns the `Person` written to the `bundle`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#fromBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Person::from_bundle(bundle : T) -> Person {
  let value = m_person__from_bundle.invoke_static_obj_obj(
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
let m_person__from_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"fromPersistableBundle", b"(Landroid/os/PersistableBundle;)Landroidx/core/app/Person;",
  true,
)

///|
/// Extracts and returns the `Person` written to the `bundle`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#fromPersistableBundle(android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] Person::from_persistable_bundle(
  bundle : T,
) -> Person {
  let value = m_person__from_persistable_bundle.invoke_static_obj_obj(
    bundle.as_persistable_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
let m_person__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#hashCode()>
pub fn Person::hash_code(self : Person) -> Int32 {
  let value = m_person__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_person__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"getIcon", b"()Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Returns the icon for this `Person` or `null` if no icon was provided.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#getIcon()>
pub fn Person::icon(self : Person) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_person__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_person__is_bot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"isBot", b"()Z", false,
)

///|
/// Returns whether or not this `Person` is a machine rather than a human.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#isBot()>
pub fn Person::is_bot(self : Person) -> Bool {
  let value = m_person__is_bot.invoke_bool_0(self.0)
  value
}

///|
let m_person__is_important : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"isImportant", b"()Z", false,
)

///|
/// Returns whether or not this `Person` is important to the user of this device with regards to how frequently they interact.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#isImportant()>
pub fn Person::is_important(self : Person) -> Bool {
  let value = m_person__is_important.invoke_bool_0(self.0)
  value
}

///|
let m_person__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// Returns the key for this `Person` or `null` if no key was provided.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#getKey()>
pub fn Person::key(self : Person) -> String? {
  let value = m_person__key.invoke_string_0(self.0)
  value
}

///|
let m_person__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"getName", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Returns the name for this `Person` or `null` if no name was provided.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#getName()>
pub fn Person::name(self : Person) -> @JavaLang.CharSequence? {
  let value = m_person__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_person__resolve_to_legacy_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"resolveToLegacyUri", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#resolveToLegacyUri()>
pub fn Person::resolve_to_legacy_uri(self : Person) -> String {
  let value = m_person__resolve_to_legacy_uri.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_person__to_android_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"toAndroidPerson", b"()Landroid/app/Person;", false,
)

///|
/// Converts this compat `Person` to the base Android framework `android.app.Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#toAndroidPerson()>
pub fn Person::to_android_person(self : Person) -> @AndroidApp.Person {
  let value = m_person__to_android_person.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Person::from_jobject(obj)
  }
}

///|
let m_person__to_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"toBuilder", b"()Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Creates and returns a new `Builder` initialized with this Person's data.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#toBuilder()>
pub fn Person::to_builder(self : Person) -> Person_Builder {
  let value = m_person__to_builder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"toBundle", b"()Landroid/os/Bundle;", false,
)

///|
/// Writes and returns a new `Bundle` that represents this `Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#toBundle()>
pub fn Person::to_bundle(self : Person) -> @AndroidOs.Bundle {
  let value = m_person__to_bundle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_person__to_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"toPersistableBundle", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Writes and returns a new `PersistableBundle` that represents this `Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#toPersistableBundle()>
pub fn Person::to_persistable_bundle(
  self : Person,
) -> @AndroidOs.PersistableBundle {
  let value = m_person__to_persistable_bundle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
let m_person__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person", b"getUri", b"()Ljava/lang/String;", false,
)

///|
/// Returns the raw URI for this `Person` or `null` if no URI was provided.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person#getUri()>
pub fn Person::uri(self : Person) -> String? {
  let value = m_person__uri.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Person::cast(obj : T) -> Person? {
  @JniRuntime.cast(obj.as_jobject())
}
