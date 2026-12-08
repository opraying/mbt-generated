///|
/// Builder for the immutable `Person` class.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder>
/// java: androidx.core.app.Person$Builder
pub struct Person_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Person_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Person_Builder with fn from_jobject(obj) {
  Person_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Person_Builder with fn static_class_name() {
  Some(b"androidx/core/app/Person$Builder")
}

///|
pub impl Eq for Person_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Person_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Person_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Person_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Person_Builder with Eq::{equal, not_equal}

///|
pub extend Person_Builder with Hash::{hash_combine, hash}

///|
pub extend Person_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Person_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Person_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Person_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPerson_Builder {
  fn as_person_builder(Self) -> Person_Builder
}

///|
pub impl IsPerson_Builder for Person_Builder with fn as_person_builder(self) {
  self
}

///|
pub extend Person_Builder with IsPerson_Builder::{as_person_builder}

///|
pub impl @JavaLang.IsObject for Person_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Person_Builder with @JavaLang.IsObject::{as_object}

///|
let m_person_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"build", b"()Landroidx/core/app/Person;",
  false,
)

///|
/// Creates and returns the `Person` this builder represents.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#build()>
pub fn Person_Builder::build(self : Person_Builder) -> Person {
  let value = m_person_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Person::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person::from_jobject(obj)
  }
}

///|
let m_person_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"<init>", b"()V", false,
)

///|
/// Creates a new, empty `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#Builder()>
pub fn Person_Builder::new() -> Person_Builder {
  let made = m_person_builder__new.invoke_new_0()
  match made {
    Some(obj) => Person_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_person_builder__set_bot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setBot", b"(Z)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Sets whether or not this `Person` represents a machine rather than a human.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setBot(boolean)>
pub fn Person_Builder::set_bot(
  self : Person_Builder,
  bot : Bool,
) -> Person_Builder {
  let args = m_person_builder__set_bot.borrow_args(1)
  args.set_bool(0, bot)
  let value = m_person_builder__set_bot.invoke_obj(self.0, args)
  m_person_builder__set_bot.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setIcon", b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Set an icon for this `Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] Person_Builder::set_icon(
  self : Person_Builder,
  icon : T?,
) -> Person_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon_compat().as_jobject()
  }
  let value = m_person_builder__set_icon.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person_builder__set_important : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setImportant", b"(Z)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Sets whether this is an important person.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setImportant(boolean)>
pub fn Person_Builder::set_important(
  self : Person_Builder,
  important : Bool,
) -> Person_Builder {
  let args = m_person_builder__set_important.borrow_args(1)
  args.set_bool(0, important)
  let value = m_person_builder__set_important.invoke_obj(self.0, args)
  m_person_builder__set_important.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person_builder__set_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setKey", b"(Ljava/lang/String;)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Set a unique identifier for this `Person`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setKey(java.lang.String)>
pub fn Person_Builder::set_key(
  self : Person_Builder,
  key : String?,
) -> Person_Builder {
  let args = m_person_builder__set_key.borrow_args(1)
  args.set_string_opt(0, key)
  let value = m_person_builder__set_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_person_builder__set_key.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person_builder__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setName", b"(Ljava/lang/CharSequence;)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Give this `Person` a name to use for display.
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Person_Builder::set_name(
  self : Person_Builder,
  name : T,
) -> Person_Builder {
  let value = m_person_builder__set_name.invoke_obj_obj(
    self.0,
    name.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
let m_person_builder__set_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/Person$Builder", b"setUri", b"(Ljava/lang/String;)Landroidx/core/app/Person$Builder;",
  false,
)

///|
/// Set a URI for this `Person` which can be any of the following: The `String` representation of a `android.provider.ContactsContract.Contacts#CONTENT_LOOKUP_URI` A `mailto:` schema* A
/// Docs: <https://developer.android.com/reference/androidx/core/app/Person.Builder#setUri(java.lang.String)>
pub fn Person_Builder::set_uri(
  self : Person_Builder,
  uri : String?,
) -> Person_Builder {
  let args = m_person_builder__set_uri.borrow_args(1)
  args.set_string_opt(0, uri)
  let value = m_person_builder__set_uri.invoke_obj(self.0, args)
  args.drop_locals()
  m_person_builder__set_uri.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Person_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Person_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Person_Builder::cast(
  obj : T,
) -> Person_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
