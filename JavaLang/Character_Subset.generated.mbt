///|
/// Instances of this class represent particular subsets of the Unicode character set.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset>
/// java: java.lang.Character$Subset
pub struct Character_Subset(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Character_Subset with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Character_Subset with fn from_jobject(obj) {
  Character_Subset(obj)
}

///|
pub impl @JniRuntime.JavaObject for Character_Subset with fn static_class_name() {
  Some(b"java/lang/Character$Subset")
}

///|
pub impl Eq for Character_Subset with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Character_Subset with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Character_Subset with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Character_Subset with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Character_Subset with Eq::{equal, not_equal}

///|
pub extend Character_Subset with Hash::{hash_combine, hash}

///|
pub extend Character_Subset with Show::{output, to_string}

///|
pub impl @debug.Debug for Character_Subset with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Character_Subset",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Character_Subset with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacter_Subset {
  fn as_character_subset(Self) -> Character_Subset
}

///|
pub impl IsCharacter_Subset for Character_Subset with fn as_character_subset(
  self,
) {
  self
}

///|
pub extend Character_Subset with IsCharacter_Subset::{as_character_subset}

///|
pub impl IsObject for Character_Subset with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Character_Subset with IsObject::{as_object}

///|
let m_character_subset__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$Subset", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares two `Subset` objects for equality.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#equals(java.lang.Object)>
pub fn[T : IsObject] Character_Subset::equals(
  self : Character_Subset,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_character_subset__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_character_subset__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$Subset", b"hashCode", b"()I", false,
)

///|
/// Returns the standard hash code as defined by the `Object#hashCode` method.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#hashCode()>
pub fn Character_Subset::hash_code(self : Character_Subset) -> Int32 {
  let value = m_character_subset__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_character_subset__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$Subset", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new `Subset` instance.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#Subset(java.lang.String)>
pub fn Character_Subset::new(name : String) -> Character_Subset {
  let args = m_character_subset__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_character_subset__new.invoke_new(args)
  args.drop_locals()
  m_character_subset__new.release_args()
  match made {
    Some(obj) => Character_Subset::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Character_Subset::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_character_subset__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$Subset", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this subset.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#toString()>
pub fn Character_Subset::to_string_(self : Character_Subset) -> String {
  let value = m_character_subset__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Character_Subset::cast(
  obj : T,
) -> Character_Subset? {
  @JniRuntime.cast(obj.as_jobject())
}
