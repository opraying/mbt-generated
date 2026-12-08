///|
/// A family of character subsets representing the character scripts defined in the Unicode Standard Annex #24: Script Names.
/// signature: Ljava/lang/Enum<Ljava/lang/Character$UnicodeScript;>;
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript>
/// java: java.lang.Character$UnicodeScript
pub struct Character_UnicodeScript(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeScript with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeScript with fn from_jobject(
  obj,
) {
  Character_UnicodeScript(obj)
}

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeScript with fn static_class_name() {
  Some(b"java/lang/Character$UnicodeScript")
}

///|
pub impl Eq for Character_UnicodeScript with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Character_UnicodeScript with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Character_UnicodeScript with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Character_UnicodeScript with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Character_UnicodeScript with Eq::{equal, not_equal}

///|
pub extend Character_UnicodeScript with Hash::{hash_combine, hash}

///|
pub extend Character_UnicodeScript with Show::{output, to_string}

///|
pub impl @debug.Debug for Character_UnicodeScript with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Character_UnicodeScript",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Character_UnicodeScript with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacter_UnicodeScript {
  fn as_character_unicode_script(Self) -> Character_UnicodeScript
}

///|
pub impl IsCharacter_UnicodeScript for Character_UnicodeScript with fn as_character_unicode_script(
  self,
) {
  self
}

///|
pub extend Character_UnicodeScript with IsCharacter_UnicodeScript::{
  as_character_unicode_script,
}

///|
pub fn Character_UnicodeScript::as_serializable(
  self : Character_UnicodeScript,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Character_UnicodeScript with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Character_UnicodeScript with IsComparable::{as_comparable}

///|
pub impl IsEnum for Character_UnicodeScript with fn as_enum(self) {
  Enum::from_jobject(self.0)
}

///|
pub extend Character_UnicodeScript with IsEnum::{as_enum}

///|
pub impl IsObject for Character_UnicodeScript with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Character_UnicodeScript with IsObject::{as_object}

///|
let f_character_unicode_script__adlam : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ADLAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ADLAM>
pub fn Character_UnicodeScript::get_adlam() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__adlam.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::adlam_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__ahom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"AHOM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#AHOM>
pub fn Character_UnicodeScript::get_ahom() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__ahom.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::ahom_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__anatolian_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ANATOLIAN_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ANATOLIAN_HIEROGLYPHS>
pub fn Character_UnicodeScript::get_anatolian_hieroglyphs() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__anatolian_hieroglyphs.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::anatolian_hieroglyphs_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__arabic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ARABIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ARABIC>
pub fn Character_UnicodeScript::get_arabic() -> Character_UnicodeScript {
  match f_character_unicode_script__arabic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__armenian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ARMENIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ARMENIAN>
pub fn Character_UnicodeScript::get_armenian() -> Character_UnicodeScript {
  match f_character_unicode_script__armenian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__avestan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"AVESTAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#AVESTAN>
pub fn Character_UnicodeScript::get_avestan() -> Character_UnicodeScript {
  match f_character_unicode_script__avestan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__balinese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BALINESE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BALINESE>
pub fn Character_UnicodeScript::get_balinese() -> Character_UnicodeScript {
  match f_character_unicode_script__balinese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__bamum : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BAMUM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BAMUM>
pub fn Character_UnicodeScript::get_bamum() -> Character_UnicodeScript {
  match f_character_unicode_script__bamum.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__bassa_vah : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BASSA_VAH", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BASSA_VAH>
pub fn Character_UnicodeScript::get_bassa_vah() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__bassa_vah.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::bassa_vah_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__batak : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BATAK", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BATAK>
pub fn Character_UnicodeScript::get_batak() -> Character_UnicodeScript {
  match f_character_unicode_script__batak.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__bengali : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BENGALI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BENGALI>
pub fn Character_UnicodeScript::get_bengali() -> Character_UnicodeScript {
  match f_character_unicode_script__bengali.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__bhaiksuki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BHAIKSUKI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BHAIKSUKI>
pub fn Character_UnicodeScript::get_bhaiksuki() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__bhaiksuki.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::bhaiksuki_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__bopomofo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BOPOMOFO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BOPOMOFO>
pub fn Character_UnicodeScript::get_bopomofo() -> Character_UnicodeScript {
  match f_character_unicode_script__bopomofo.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__brahmi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BRAHMI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BRAHMI>
pub fn Character_UnicodeScript::get_brahmi() -> Character_UnicodeScript {
  match f_character_unicode_script__brahmi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__braille : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BRAILLE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BRAILLE>
pub fn Character_UnicodeScript::get_braille() -> Character_UnicodeScript {
  match f_character_unicode_script__braille.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__buginese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BUGINESE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BUGINESE>
pub fn Character_UnicodeScript::get_buginese() -> Character_UnicodeScript {
  match f_character_unicode_script__buginese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__buhid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"BUHID", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#BUHID>
pub fn Character_UnicodeScript::get_buhid() -> Character_UnicodeScript {
  match f_character_unicode_script__buhid.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__canadian_aboriginal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CANADIAN_ABORIGINAL", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CANADIAN_ABORIGINAL>
pub fn Character_UnicodeScript::get_canadian_aboriginal() -> Character_UnicodeScript {
  match f_character_unicode_script__canadian_aboriginal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__carian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CARIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CARIAN>
pub fn Character_UnicodeScript::get_carian() -> Character_UnicodeScript {
  match f_character_unicode_script__carian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__caucasian_albanian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CAUCASIAN_ALBANIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CAUCASIAN_ALBANIAN>
pub fn Character_UnicodeScript::get_caucasian_albanian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__caucasian_albanian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::caucasian_albanian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__chakma : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CHAKMA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CHAKMA>
pub fn Character_UnicodeScript::get_chakma() -> Character_UnicodeScript {
  match f_character_unicode_script__chakma.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__cham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CHAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CHAM>
pub fn Character_UnicodeScript::get_cham() -> Character_UnicodeScript {
  match f_character_unicode_script__cham.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__cherokee : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CHEROKEE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CHEROKEE>
pub fn Character_UnicodeScript::get_cherokee() -> Character_UnicodeScript {
  match f_character_unicode_script__cherokee.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__chorasmian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CHORASMIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CHORASMIAN>
pub fn Character_UnicodeScript::get_chorasmian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__chorasmian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::chorasmian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__common : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"COMMON", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#COMMON>
pub fn Character_UnicodeScript::get_common() -> Character_UnicodeScript {
  match f_character_unicode_script__common.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__coptic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"COPTIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#COPTIC>
pub fn Character_UnicodeScript::get_coptic() -> Character_UnicodeScript {
  match f_character_unicode_script__coptic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__cuneiform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CUNEIFORM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CUNEIFORM>
pub fn Character_UnicodeScript::get_cuneiform() -> Character_UnicodeScript {
  match f_character_unicode_script__cuneiform.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__cypriot : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CYPRIOT", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CYPRIOT>
pub fn Character_UnicodeScript::get_cypriot() -> Character_UnicodeScript {
  match f_character_unicode_script__cypriot.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__cyrillic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"CYRILLIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#CYRILLIC>
pub fn Character_UnicodeScript::get_cyrillic() -> Character_UnicodeScript {
  match f_character_unicode_script__cyrillic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__deseret : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"DESERET", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#DESERET>
pub fn Character_UnicodeScript::get_deseret() -> Character_UnicodeScript {
  match f_character_unicode_script__deseret.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__devanagari : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"DEVANAGARI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#DEVANAGARI>
pub fn Character_UnicodeScript::get_devanagari() -> Character_UnicodeScript {
  match f_character_unicode_script__devanagari.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__dives_akuru : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"DIVES_AKURU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#DIVES_AKURU>
pub fn Character_UnicodeScript::get_dives_akuru() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__dives_akuru.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::dives_akuru_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__dogra : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"DOGRA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#DOGRA>
pub fn Character_UnicodeScript::get_dogra() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__dogra.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::dogra_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__duployan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"DUPLOYAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#DUPLOYAN>
pub fn Character_UnicodeScript::get_duployan() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__duployan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::duployan_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__egyptian_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"EGYPTIAN_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#EGYPTIAN_HIEROGLYPHS>
pub fn Character_UnicodeScript::get_egyptian_hieroglyphs() -> Character_UnicodeScript {
  match f_character_unicode_script__egyptian_hieroglyphs.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__elbasan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ELBASAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ELBASAN>
pub fn Character_UnicodeScript::get_elbasan() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__elbasan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::elbasan_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__elymaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ELYMAIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ELYMAIC>
pub fn Character_UnicodeScript::get_elymaic() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__elymaic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::elymaic_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__ethiopic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ETHIOPIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ETHIOPIC>
pub fn Character_UnicodeScript::get_ethiopic() -> Character_UnicodeScript {
  match f_character_unicode_script__ethiopic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__georgian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GEORGIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GEORGIAN>
pub fn Character_UnicodeScript::get_georgian() -> Character_UnicodeScript {
  match f_character_unicode_script__georgian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__glagolitic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GLAGOLITIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GLAGOLITIC>
pub fn Character_UnicodeScript::get_glagolitic() -> Character_UnicodeScript {
  match f_character_unicode_script__glagolitic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__gothic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GOTHIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GOTHIC>
pub fn Character_UnicodeScript::get_gothic() -> Character_UnicodeScript {
  match f_character_unicode_script__gothic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__grantha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GRANTHA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GRANTHA>
pub fn Character_UnicodeScript::get_grantha() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__grantha.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::grantha_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__greek : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GREEK", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GREEK>
pub fn Character_UnicodeScript::get_greek() -> Character_UnicodeScript {
  match f_character_unicode_script__greek.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__gujarati : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GUJARATI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GUJARATI>
pub fn Character_UnicodeScript::get_gujarati() -> Character_UnicodeScript {
  match f_character_unicode_script__gujarati.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__gunjala_gondi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GUNJALA_GONDI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GUNJALA_GONDI>
pub fn Character_UnicodeScript::get_gunjala_gondi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__gunjala_gondi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::gunjala_gondi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__gurmukhi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"GURMUKHI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#GURMUKHI>
pub fn Character_UnicodeScript::get_gurmukhi() -> Character_UnicodeScript {
  match f_character_unicode_script__gurmukhi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__han : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HAN>
pub fn Character_UnicodeScript::get_han() -> Character_UnicodeScript {
  match f_character_unicode_script__han.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__hangul : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HANGUL", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HANGUL>
pub fn Character_UnicodeScript::get_hangul() -> Character_UnicodeScript {
  match f_character_unicode_script__hangul.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__hanifi_rohingya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HANIFI_ROHINGYA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HANIFI_ROHINGYA>
pub fn Character_UnicodeScript::get_hanifi_rohingya() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__hanifi_rohingya.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::hanifi_rohingya_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__hanunoo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HANUNOO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HANUNOO>
pub fn Character_UnicodeScript::get_hanunoo() -> Character_UnicodeScript {
  match f_character_unicode_script__hanunoo.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__hatran : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HATRAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HATRAN>
pub fn Character_UnicodeScript::get_hatran() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__hatran.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::hatran_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__hebrew : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HEBREW", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HEBREW>
pub fn Character_UnicodeScript::get_hebrew() -> Character_UnicodeScript {
  match f_character_unicode_script__hebrew.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__hiragana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"HIRAGANA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#HIRAGANA>
pub fn Character_UnicodeScript::get_hiragana() -> Character_UnicodeScript {
  match f_character_unicode_script__hiragana.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__imperial_aramaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"IMPERIAL_ARAMAIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#IMPERIAL_ARAMAIC>
pub fn Character_UnicodeScript::get_imperial_aramaic() -> Character_UnicodeScript {
  match f_character_unicode_script__imperial_aramaic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__inherited : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"INHERITED", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#INHERITED>
pub fn Character_UnicodeScript::get_inherited() -> Character_UnicodeScript {
  match f_character_unicode_script__inherited.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__inscriptional_pahlavi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"INSCRIPTIONAL_PAHLAVI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#INSCRIPTIONAL_PAHLAVI>
pub fn Character_UnicodeScript::get_inscriptional_pahlavi() -> Character_UnicodeScript {
  match f_character_unicode_script__inscriptional_pahlavi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__inscriptional_parthian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"INSCRIPTIONAL_PARTHIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#INSCRIPTIONAL_PARTHIAN>
pub fn Character_UnicodeScript::get_inscriptional_parthian() -> Character_UnicodeScript {
  match f_character_unicode_script__inscriptional_parthian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__javanese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"JAVANESE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#JAVANESE>
pub fn Character_UnicodeScript::get_javanese() -> Character_UnicodeScript {
  match f_character_unicode_script__javanese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__kaithi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KAITHI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KAITHI>
pub fn Character_UnicodeScript::get_kaithi() -> Character_UnicodeScript {
  match f_character_unicode_script__kaithi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__kannada : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KANNADA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KANNADA>
pub fn Character_UnicodeScript::get_kannada() -> Character_UnicodeScript {
  match f_character_unicode_script__kannada.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__katakana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KATAKANA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KATAKANA>
pub fn Character_UnicodeScript::get_katakana() -> Character_UnicodeScript {
  match f_character_unicode_script__katakana.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__kayah_li : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KAYAH_LI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KAYAH_LI>
pub fn Character_UnicodeScript::get_kayah_li() -> Character_UnicodeScript {
  match f_character_unicode_script__kayah_li.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__kharoshthi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KHAROSHTHI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KHAROSHTHI>
pub fn Character_UnicodeScript::get_kharoshthi() -> Character_UnicodeScript {
  match f_character_unicode_script__kharoshthi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__khitan_small_script : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KHITAN_SMALL_SCRIPT", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KHITAN_SMALL_SCRIPT>
pub fn Character_UnicodeScript::get_khitan_small_script() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__khitan_small_script.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::khitan_small_script_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__khmer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KHMER", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KHMER>
pub fn Character_UnicodeScript::get_khmer() -> Character_UnicodeScript {
  match f_character_unicode_script__khmer.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__khojki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KHOJKI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KHOJKI>
pub fn Character_UnicodeScript::get_khojki() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__khojki.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::khojki_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__khudawadi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"KHUDAWADI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#KHUDAWADI>
pub fn Character_UnicodeScript::get_khudawadi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__khudawadi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::khudawadi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__lao : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LAO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LAO>
pub fn Character_UnicodeScript::get_lao() -> Character_UnicodeScript {
  match f_character_unicode_script__lao.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__latin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LATIN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LATIN>
pub fn Character_UnicodeScript::get_latin() -> Character_UnicodeScript {
  match f_character_unicode_script__latin.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__lepcha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LEPCHA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LEPCHA>
pub fn Character_UnicodeScript::get_lepcha() -> Character_UnicodeScript {
  match f_character_unicode_script__lepcha.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__limbu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LIMBU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LIMBU>
pub fn Character_UnicodeScript::get_limbu() -> Character_UnicodeScript {
  match f_character_unicode_script__limbu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__linear_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LINEAR_A", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LINEAR_A>
pub fn Character_UnicodeScript::get_linear_a() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__linear_a.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::linear_a_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__linear_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LINEAR_B", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LINEAR_B>
pub fn Character_UnicodeScript::get_linear_b() -> Character_UnicodeScript {
  match f_character_unicode_script__linear_b.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__lisu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LISU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LISU>
pub fn Character_UnicodeScript::get_lisu() -> Character_UnicodeScript {
  match f_character_unicode_script__lisu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__lycian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LYCIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LYCIAN>
pub fn Character_UnicodeScript::get_lycian() -> Character_UnicodeScript {
  match f_character_unicode_script__lycian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__lydian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"LYDIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#LYDIAN>
pub fn Character_UnicodeScript::get_lydian() -> Character_UnicodeScript {
  match f_character_unicode_script__lydian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__mahajani : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MAHAJANI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MAHAJANI>
pub fn Character_UnicodeScript::get_mahajani() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__mahajani.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::mahajani_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__makasar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MAKASAR", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MAKASAR>
pub fn Character_UnicodeScript::get_makasar() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__makasar.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::makasar_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__malayalam : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MALAYALAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MALAYALAM>
pub fn Character_UnicodeScript::get_malayalam() -> Character_UnicodeScript {
  match f_character_unicode_script__malayalam.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__mandaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MANDAIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MANDAIC>
pub fn Character_UnicodeScript::get_mandaic() -> Character_UnicodeScript {
  match f_character_unicode_script__mandaic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__manichaean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MANICHAEAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MANICHAEAN>
pub fn Character_UnicodeScript::get_manichaean() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__manichaean.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::manichaean_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__marchen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MARCHEN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MARCHEN>
pub fn Character_UnicodeScript::get_marchen() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__marchen.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::marchen_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__masaram_gondi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MASARAM_GONDI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MASARAM_GONDI>
pub fn Character_UnicodeScript::get_masaram_gondi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__masaram_gondi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::masaram_gondi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__medefaidrin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MEDEFAIDRIN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MEDEFAIDRIN>
pub fn Character_UnicodeScript::get_medefaidrin() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__medefaidrin.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::medefaidrin_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__meetei_mayek : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MEETEI_MAYEK", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MEETEI_MAYEK>
pub fn Character_UnicodeScript::get_meetei_mayek() -> Character_UnicodeScript {
  match f_character_unicode_script__meetei_mayek.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__mende_kikakui : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MENDE_KIKAKUI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MENDE_KIKAKUI>
pub fn Character_UnicodeScript::get_mende_kikakui() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__mende_kikakui.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::mende_kikakui_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__meroitic_cursive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MEROITIC_CURSIVE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MEROITIC_CURSIVE>
pub fn Character_UnicodeScript::get_meroitic_cursive() -> Character_UnicodeScript {
  match f_character_unicode_script__meroitic_cursive.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__meroitic_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MEROITIC_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MEROITIC_HIEROGLYPHS>
pub fn Character_UnicodeScript::get_meroitic_hieroglyphs() -> Character_UnicodeScript {
  match f_character_unicode_script__meroitic_hieroglyphs.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__miao : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MIAO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MIAO>
pub fn Character_UnicodeScript::get_miao() -> Character_UnicodeScript {
  match f_character_unicode_script__miao.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__modi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MODI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MODI>
pub fn Character_UnicodeScript::get_modi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__modi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::modi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__mongolian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MONGOLIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MONGOLIAN>
pub fn Character_UnicodeScript::get_mongolian() -> Character_UnicodeScript {
  match f_character_unicode_script__mongolian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__mro : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MRO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MRO>
pub fn Character_UnicodeScript::get_mro() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__mro.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::mro_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__multani : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MULTANI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MULTANI>
pub fn Character_UnicodeScript::get_multani() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__multani.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::multani_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__myanmar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"MYANMAR", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#MYANMAR>
pub fn Character_UnicodeScript::get_myanmar() -> Character_UnicodeScript {
  match f_character_unicode_script__myanmar.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__nabataean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NABATAEAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NABATAEAN>
pub fn Character_UnicodeScript::get_nabataean() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__nabataean.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::nabataean_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__nandinagari : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NANDINAGARI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NANDINAGARI>
pub fn Character_UnicodeScript::get_nandinagari() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__nandinagari.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::nandinagari_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__newa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NEWA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NEWA>
pub fn Character_UnicodeScript::get_newa() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__newa.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::newa_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__new_tai_lue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NEW_TAI_LUE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NEW_TAI_LUE>
pub fn Character_UnicodeScript::get_new_tai_lue() -> Character_UnicodeScript {
  match f_character_unicode_script__new_tai_lue.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__nko : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NKO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NKO>
pub fn Character_UnicodeScript::get_nko() -> Character_UnicodeScript {
  match f_character_unicode_script__nko.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__nushu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NUSHU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NUSHU>
pub fn Character_UnicodeScript::get_nushu() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__nushu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::nushu_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__nyiakeng_puachue_hmong : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"NYIAKENG_PUACHUE_HMONG", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#NYIAKENG_PUACHUE_HMONG>
pub fn Character_UnicodeScript::get_nyiakeng_puachue_hmong() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__nyiakeng_puachue_hmong.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::nyiakeng_puachue_hmong_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__ogham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OGHAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OGHAM>
pub fn Character_UnicodeScript::get_ogham() -> Character_UnicodeScript {
  match f_character_unicode_script__ogham.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__old_hungarian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_HUNGARIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_HUNGARIAN>
pub fn Character_UnicodeScript::get_old_hungarian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__old_hungarian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::old_hungarian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__old_italic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_ITALIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_ITALIC>
pub fn Character_UnicodeScript::get_old_italic() -> Character_UnicodeScript {
  match f_character_unicode_script__old_italic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__old_north_arabian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_NORTH_ARABIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_NORTH_ARABIAN>
pub fn Character_UnicodeScript::get_old_north_arabian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__old_north_arabian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::old_north_arabian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__old_permic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_PERMIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_PERMIC>
pub fn Character_UnicodeScript::get_old_permic() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__old_permic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::old_permic_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__old_persian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_PERSIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_PERSIAN>
pub fn Character_UnicodeScript::get_old_persian() -> Character_UnicodeScript {
  match f_character_unicode_script__old_persian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__old_sogdian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_SOGDIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_SOGDIAN>
pub fn Character_UnicodeScript::get_old_sogdian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__old_sogdian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::old_sogdian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__old_south_arabian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_SOUTH_ARABIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_SOUTH_ARABIAN>
pub fn Character_UnicodeScript::get_old_south_arabian() -> Character_UnicodeScript {
  match f_character_unicode_script__old_south_arabian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__old_turkic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OLD_TURKIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OLD_TURKIC>
pub fn Character_UnicodeScript::get_old_turkic() -> Character_UnicodeScript {
  match f_character_unicode_script__old_turkic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__ol_chiki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OL_CHIKI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OL_CHIKI>
pub fn Character_UnicodeScript::get_ol_chiki() -> Character_UnicodeScript {
  match f_character_unicode_script__ol_chiki.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__oriya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ORIYA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ORIYA>
pub fn Character_UnicodeScript::get_oriya() -> Character_UnicodeScript {
  match f_character_unicode_script__oriya.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__osage : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OSAGE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OSAGE>
pub fn Character_UnicodeScript::get_osage() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__osage.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::osage_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__osmanya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"OSMANYA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#OSMANYA>
pub fn Character_UnicodeScript::get_osmanya() -> Character_UnicodeScript {
  match f_character_unicode_script__osmanya.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__pahawh_hmong : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PAHAWH_HMONG", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PAHAWH_HMONG>
pub fn Character_UnicodeScript::get_pahawh_hmong() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__pahawh_hmong.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::pahawh_hmong_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__palmyrene : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PALMYRENE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PALMYRENE>
pub fn Character_UnicodeScript::get_palmyrene() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__palmyrene.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::palmyrene_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__pau_cin_hau : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PAU_CIN_HAU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PAU_CIN_HAU>
pub fn Character_UnicodeScript::get_pau_cin_hau() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__pau_cin_hau.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::pau_cin_hau_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__phags_pa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PHAGS_PA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PHAGS_PA>
pub fn Character_UnicodeScript::get_phags_pa() -> Character_UnicodeScript {
  match f_character_unicode_script__phags_pa.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__phoenician : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PHOENICIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PHOENICIAN>
pub fn Character_UnicodeScript::get_phoenician() -> Character_UnicodeScript {
  match f_character_unicode_script__phoenician.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__psalter_pahlavi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"PSALTER_PAHLAVI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#PSALTER_PAHLAVI>
pub fn Character_UnicodeScript::get_psalter_pahlavi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__psalter_pahlavi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::psalter_pahlavi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__rejang : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"REJANG", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#REJANG>
pub fn Character_UnicodeScript::get_rejang() -> Character_UnicodeScript {
  match f_character_unicode_script__rejang.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__runic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"RUNIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#RUNIC>
pub fn Character_UnicodeScript::get_runic() -> Character_UnicodeScript {
  match f_character_unicode_script__runic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__samaritan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SAMARITAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SAMARITAN>
pub fn Character_UnicodeScript::get_samaritan() -> Character_UnicodeScript {
  match f_character_unicode_script__samaritan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__saurashtra : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SAURASHTRA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SAURASHTRA>
pub fn Character_UnicodeScript::get_saurashtra() -> Character_UnicodeScript {
  match f_character_unicode_script__saurashtra.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__sharada : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SHARADA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SHARADA>
pub fn Character_UnicodeScript::get_sharada() -> Character_UnicodeScript {
  match f_character_unicode_script__sharada.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__shavian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SHAVIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SHAVIAN>
pub fn Character_UnicodeScript::get_shavian() -> Character_UnicodeScript {
  match f_character_unicode_script__shavian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__siddham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SIDDHAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SIDDHAM>
pub fn Character_UnicodeScript::get_siddham() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__siddham.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::siddham_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__signwriting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SIGNWRITING", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SIGNWRITING>
pub fn Character_UnicodeScript::get_signwriting() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__signwriting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::signwriting_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__sinhala : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SINHALA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SINHALA>
pub fn Character_UnicodeScript::get_sinhala() -> Character_UnicodeScript {
  match f_character_unicode_script__sinhala.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__sogdian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SOGDIAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SOGDIAN>
pub fn Character_UnicodeScript::get_sogdian() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__sogdian.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::sogdian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__sora_sompeng : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SORA_SOMPENG", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SORA_SOMPENG>
pub fn Character_UnicodeScript::get_sora_sompeng() -> Character_UnicodeScript {
  match f_character_unicode_script__sora_sompeng.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__soyombo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SOYOMBO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SOYOMBO>
pub fn Character_UnicodeScript::get_soyombo() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__soyombo.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::soyombo_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__sundanese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SUNDANESE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SUNDANESE>
pub fn Character_UnicodeScript::get_sundanese() -> Character_UnicodeScript {
  match f_character_unicode_script__sundanese.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__syloti_nagri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SYLOTI_NAGRI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SYLOTI_NAGRI>
pub fn Character_UnicodeScript::get_syloti_nagri() -> Character_UnicodeScript {
  match f_character_unicode_script__syloti_nagri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__syriac : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"SYRIAC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#SYRIAC>
pub fn Character_UnicodeScript::get_syriac() -> Character_UnicodeScript {
  match f_character_unicode_script__syriac.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tagalog : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAGALOG", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAGALOG>
pub fn Character_UnicodeScript::get_tagalog() -> Character_UnicodeScript {
  match f_character_unicode_script__tagalog.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tagbanwa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAGBANWA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAGBANWA>
pub fn Character_UnicodeScript::get_tagbanwa() -> Character_UnicodeScript {
  match f_character_unicode_script__tagbanwa.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tai_le : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAI_LE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAI_LE>
pub fn Character_UnicodeScript::get_tai_le() -> Character_UnicodeScript {
  match f_character_unicode_script__tai_le.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tai_tham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAI_THAM", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAI_THAM>
pub fn Character_UnicodeScript::get_tai_tham() -> Character_UnicodeScript {
  match f_character_unicode_script__tai_tham.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tai_viet : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAI_VIET", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAI_VIET>
pub fn Character_UnicodeScript::get_tai_viet() -> Character_UnicodeScript {
  match f_character_unicode_script__tai_viet.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__takri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAKRI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAKRI>
pub fn Character_UnicodeScript::get_takri() -> Character_UnicodeScript {
  match f_character_unicode_script__takri.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tamil : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TAMIL", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TAMIL>
pub fn Character_UnicodeScript::get_tamil() -> Character_UnicodeScript {
  match f_character_unicode_script__tamil.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tangut : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TANGUT", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TANGUT>
pub fn Character_UnicodeScript::get_tangut() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__tangut.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::tangut_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__telugu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TELUGU", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TELUGU>
pub fn Character_UnicodeScript::get_telugu() -> Character_UnicodeScript {
  match f_character_unicode_script__telugu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__thaana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"THAANA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#THAANA>
pub fn Character_UnicodeScript::get_thaana() -> Character_UnicodeScript {
  match f_character_unicode_script__thaana.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__thai : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"THAI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#THAI>
pub fn Character_UnicodeScript::get_thai() -> Character_UnicodeScript {
  match f_character_unicode_script__thai.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tibetan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TIBETAN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TIBETAN>
pub fn Character_UnicodeScript::get_tibetan() -> Character_UnicodeScript {
  match f_character_unicode_script__tibetan.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tifinagh : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TIFINAGH", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TIFINAGH>
pub fn Character_UnicodeScript::get_tifinagh() -> Character_UnicodeScript {
  match f_character_unicode_script__tifinagh.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__tirhuta : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"TIRHUTA", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#TIRHUTA>
pub fn Character_UnicodeScript::get_tirhuta() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__tirhuta.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::tirhuta_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__ugaritic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"UGARITIC", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#UGARITIC>
pub fn Character_UnicodeScript::get_ugaritic() -> Character_UnicodeScript {
  match f_character_unicode_script__ugaritic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"UNKNOWN", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#UNKNOWN>
pub fn Character_UnicodeScript::get_unknown() -> Character_UnicodeScript {
  match f_character_unicode_script__unknown.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__vai : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"VAI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#VAI>
pub fn Character_UnicodeScript::get_vai() -> Character_UnicodeScript {
  match f_character_unicode_script__vai.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__wancho : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"WANCHO", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#WANCHO>
pub fn Character_UnicodeScript::get_wancho() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__wancho.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::wancho_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__warang_citi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"WARANG_CITI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#WARANG_CITI>
pub fn Character_UnicodeScript::get_warang_citi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__warang_citi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::warang_citi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__yezidi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"YEZIDI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#YEZIDI>
pub fn Character_UnicodeScript::get_yezidi() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__yezidi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::yezidi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_script__yi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"YI", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#YI>
pub fn Character_UnicodeScript::get_yi() -> Character_UnicodeScript {
  match f_character_unicode_script__yi.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let f_character_unicode_script__zanabazar_square : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeScript", b"ZANABAZAR_SQUARE", b"Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#ZANABAZAR_SQUARE>
pub fn Character_UnicodeScript::get_zanabazar_square() -> Character_UnicodeScript raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_script__zanabazar_square.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
pub fn Character_UnicodeScript::zanabazar_square_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_character_unicode_script__for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeScript", b"forName", b"(Ljava/lang/String;)Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Returns the UnicodeScript constant with the given Unicode script name or the script name alias.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#forName(java.lang.String)>
pub fn Character_UnicodeScript::for_name(
  script_name : String,
) -> Character_UnicodeScript {
  let args = m_character_unicode_script__for_name.borrow_args(1)
  args.set_string(0, script_name)
  let value = m_character_unicode_script__for_name.invoke_static_obj(args)
  args.drop_locals()
  m_character_unicode_script__for_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let m_character_unicode_script__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeScript", b"of", b"(I)Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Returns the enum constant representing the Unicode script of which the given character (Unicode code point) is assigned to.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#of(int)>
pub fn Character_UnicodeScript::of(
  code_point : Int32,
) -> Character_UnicodeScript {
  let value = m_character_unicode_script__of.invoke_static_obj_i32(code_point)
  match value {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeScript::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeScript::from_jobject(obj)
  }
}

///|
let m_character_unicode_script__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeScript", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#valueOf(java.lang.String)>
pub fn Character_UnicodeScript::value_of(
  name : String,
) -> Character_UnicodeScript? {
  let args = m_character_unicode_script__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_character_unicode_script__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_character_unicode_script__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Character_UnicodeScript::from_jobject(obj))
  }
}

///|
let m_character_unicode_script__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeScript", b"values", b"()[Ljava/lang/Character$UnicodeScript;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeScript#values()>
pub fn Character_UnicodeScript::values() -> @JniRuntime.JObjectArray[
  Character_UnicodeScript,
]? {
  let value = m_character_unicode_script__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Character_UnicodeScript::cast(
  obj : T,
) -> Character_UnicodeScript? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Character_UnicodeScript::name(self : Character_UnicodeScript) -> String {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Character_UnicodeScript::ordinal(
  self : Character_UnicodeScript,
) -> Int32 {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Character_UnicodeScript::to_string_(
  self : Character_UnicodeScript,
) -> String {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : IsObject] Character_UnicodeScript::equals(
  self : Character_UnicodeScript,
  other : T?,
) -> Bool {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Character_UnicodeScript::hash_code(
  self : Character_UnicodeScript,
) -> Int32 {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Character_UnicodeScript::clone(
  self : Character_UnicodeScript,
) -> Object raise @JniRuntime.JniError {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsCharacter_UnicodeScript] Character_UnicodeScript::compare_to(
  self : Character_UnicodeScript,
  o : T,
) -> Int32 {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.compare_to(o.as_character_unicode_script())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Character_UnicodeScript::declaring_class(
  self : Character_UnicodeScript,
) -> Class[Character_UnicodeScript] {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Character_UnicodeScript::finalize(
  self : Character_UnicodeScript,
) -> Unit {
  let super_ : Enum[Character_UnicodeScript] = Enum::from_jobject(self.0)
  super_.finalize()
}
