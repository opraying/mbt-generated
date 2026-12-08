///|
/// A family of character subsets representing the character blocks in the Unicode specification.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock>
/// java: java.lang.Character$UnicodeBlock
pub struct Character_UnicodeBlock(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeBlock with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeBlock with fn from_jobject(
  obj,
) {
  Character_UnicodeBlock(obj)
}

///|
pub impl @JniRuntime.JavaObject for Character_UnicodeBlock with fn static_class_name() {
  Some(b"java/lang/Character$UnicodeBlock")
}

///|
pub impl Eq for Character_UnicodeBlock with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Character_UnicodeBlock with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Character_UnicodeBlock with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Character_UnicodeBlock with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Character_UnicodeBlock with Eq::{equal, not_equal}

///|
pub extend Character_UnicodeBlock with Hash::{hash_combine, hash}

///|
pub extend Character_UnicodeBlock with Show::{output, to_string}

///|
pub impl @debug.Debug for Character_UnicodeBlock with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Character_UnicodeBlock",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Character_UnicodeBlock with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacter_UnicodeBlock {
  fn as_character_unicode_block(Self) -> Character_UnicodeBlock
}

///|
pub impl IsCharacter_UnicodeBlock for Character_UnicodeBlock with fn as_character_unicode_block(
  self,
) {
  self
}

///|
pub extend Character_UnicodeBlock with IsCharacter_UnicodeBlock::{
  as_character_unicode_block,
}

///|
pub impl IsCharacter_Subset for Character_UnicodeBlock with fn as_character_subset(
  self,
) {
  Character_Subset::from_jobject(self.0)
}

///|
pub extend Character_UnicodeBlock with IsCharacter_Subset::{as_character_subset}

///|
pub impl IsObject for Character_UnicodeBlock with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Character_UnicodeBlock with IsObject::{as_object}

///|
let f_character_unicode_block__adlam : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ADLAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ADLAM>
pub fn Character_UnicodeBlock::get_adlam() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__adlam.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::adlam_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__aegean_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"AEGEAN_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#AEGEAN_NUMBERS>
pub fn Character_UnicodeBlock::get_aegean_numbers() -> Character_UnicodeBlock? {
  match f_character_unicode_block__aegean_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ahom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"AHOM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#AHOM>
pub fn Character_UnicodeBlock::get_ahom() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__ahom.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::ahom_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__alchemical_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ALCHEMICAL_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ALCHEMICAL_SYMBOLS>
pub fn Character_UnicodeBlock::get_alchemical_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__alchemical_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__alphabetic_presentation_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ALPHABETIC_PRESENTATION_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ALPHABETIC_PRESENTATION_FORMS>
pub fn Character_UnicodeBlock::get_alphabetic_presentation_forms() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__alphabetic_presentation_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__anatolian_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ANATOLIAN_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ANATOLIAN_HIEROGLYPHS>
pub fn Character_UnicodeBlock::get_anatolian_hieroglyphs() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__anatolian_hieroglyphs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::anatolian_hieroglyphs_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__ancient_greek_musical_notation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ANCIENT_GREEK_MUSICAL_NOTATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ANCIENT_GREEK_MUSICAL_NOTATION>
pub fn Character_UnicodeBlock::get_ancient_greek_musical_notation() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__ancient_greek_musical_notation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ancient_greek_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ANCIENT_GREEK_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ANCIENT_GREEK_NUMBERS>
pub fn Character_UnicodeBlock::get_ancient_greek_numbers() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ancient_greek_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ancient_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ANCIENT_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ANCIENT_SYMBOLS>
pub fn Character_UnicodeBlock::get_ancient_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ancient_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC>
pub fn Character_UnicodeBlock::get_arabic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__arabic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC_EXTENDED_A>
pub fn Character_UnicodeBlock::get_arabic_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__arabic_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic_mathematical_alphabetic_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC_MATHEMATICAL_ALPHABETIC_SYMBOLS",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC_MATHEMATICAL_ALPHABETIC_SYMBOLS>
pub fn Character_UnicodeBlock::get_arabic_mathematical_alphabetic_symbols() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__arabic_mathematical_alphabetic_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic_presentation_forms_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC_PRESENTATION_FORMS_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC_PRESENTATION_FORMS_A>
pub fn Character_UnicodeBlock::get_arabic_presentation_forms_a() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__arabic_presentation_forms_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic_presentation_forms_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC_PRESENTATION_FORMS_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC_PRESENTATION_FORMS_B>
pub fn Character_UnicodeBlock::get_arabic_presentation_forms_b() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__arabic_presentation_forms_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arabic_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARABIC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARABIC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_arabic_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__arabic_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__armenian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARMENIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARMENIAN>
pub fn Character_UnicodeBlock::get_armenian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__armenian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__arrows : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ARROWS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ARROWS>
pub fn Character_UnicodeBlock::get_arrows() -> Character_UnicodeBlock? {
  match f_character_unicode_block__arrows.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__avestan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"AVESTAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#AVESTAN>
pub fn Character_UnicodeBlock::get_avestan() -> Character_UnicodeBlock? {
  match f_character_unicode_block__avestan.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__balinese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BALINESE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BALINESE>
pub fn Character_UnicodeBlock::get_balinese() -> Character_UnicodeBlock? {
  match f_character_unicode_block__balinese.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bamum : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BAMUM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BAMUM>
pub fn Character_UnicodeBlock::get_bamum() -> Character_UnicodeBlock? {
  match f_character_unicode_block__bamum.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bamum_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BAMUM_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BAMUM_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_bamum_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__bamum_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__basic_latin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BASIC_LATIN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BASIC_LATIN>
pub fn Character_UnicodeBlock::get_basic_latin() -> Character_UnicodeBlock? {
  match f_character_unicode_block__basic_latin.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bassa_vah : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BASSA_VAH", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BASSA_VAH>
pub fn Character_UnicodeBlock::get_bassa_vah() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__bassa_vah.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::bassa_vah_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__batak : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BATAK", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BATAK>
pub fn Character_UnicodeBlock::get_batak() -> Character_UnicodeBlock? {
  match f_character_unicode_block__batak.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bengali : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BENGALI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BENGALI>
pub fn Character_UnicodeBlock::get_bengali() -> Character_UnicodeBlock? {
  match f_character_unicode_block__bengali.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bhaiksuki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BHAIKSUKI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BHAIKSUKI>
pub fn Character_UnicodeBlock::get_bhaiksuki() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__bhaiksuki.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::bhaiksuki_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__block_elements : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BLOCK_ELEMENTS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BLOCK_ELEMENTS>
pub fn Character_UnicodeBlock::get_block_elements() -> Character_UnicodeBlock? {
  match f_character_unicode_block__block_elements.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bopomofo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BOPOMOFO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BOPOMOFO>
pub fn Character_UnicodeBlock::get_bopomofo() -> Character_UnicodeBlock? {
  match f_character_unicode_block__bopomofo.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__bopomofo_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BOPOMOFO_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BOPOMOFO_EXTENDED>
pub fn Character_UnicodeBlock::get_bopomofo_extended() -> Character_UnicodeBlock? {
  match f_character_unicode_block__bopomofo_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__box_drawing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BOX_DRAWING", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BOX_DRAWING>
pub fn Character_UnicodeBlock::get_box_drawing() -> Character_UnicodeBlock? {
  match f_character_unicode_block__box_drawing.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__brahmi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BRAHMI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BRAHMI>
pub fn Character_UnicodeBlock::get_brahmi() -> Character_UnicodeBlock? {
  match f_character_unicode_block__brahmi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__braille_patterns : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BRAILLE_PATTERNS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BRAILLE_PATTERNS>
pub fn Character_UnicodeBlock::get_braille_patterns() -> Character_UnicodeBlock? {
  match f_character_unicode_block__braille_patterns.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__buginese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BUGINESE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BUGINESE>
pub fn Character_UnicodeBlock::get_buginese() -> Character_UnicodeBlock? {
  match f_character_unicode_block__buginese.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__buhid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BUHID", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BUHID>
pub fn Character_UnicodeBlock::get_buhid() -> Character_UnicodeBlock? {
  match f_character_unicode_block__buhid.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__byzantine_musical_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"BYZANTINE_MUSICAL_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#BYZANTINE_MUSICAL_SYMBOLS>
pub fn Character_UnicodeBlock::get_byzantine_musical_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__byzantine_musical_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__carian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CARIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CARIAN>
pub fn Character_UnicodeBlock::get_carian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__carian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__caucasian_albanian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CAUCASIAN_ALBANIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CAUCASIAN_ALBANIAN>
pub fn Character_UnicodeBlock::get_caucasian_albanian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__caucasian_albanian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::caucasian_albanian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__chakma : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHAKMA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHAKMA>
pub fn Character_UnicodeBlock::get_chakma() -> Character_UnicodeBlock? {
  match f_character_unicode_block__chakma.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHAM>
pub fn Character_UnicodeBlock::get_cham() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cham.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cherokee : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHEROKEE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHEROKEE>
pub fn Character_UnicodeBlock::get_cherokee() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cherokee.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cherokee_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHEROKEE_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHEROKEE_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_cherokee_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__cherokee_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::cherokee_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__chess_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHESS_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHESS_SYMBOLS>
pub fn Character_UnicodeBlock::get_chess_symbols() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__chess_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::chess_symbols_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__chorasmian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CHORASMIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CHORASMIAN>
pub fn Character_UnicodeBlock::get_chorasmian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__chorasmian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::chorasmian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__cjk_compatibility : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_COMPATIBILITY", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_COMPATIBILITY>
pub fn Character_UnicodeBlock::get_cjk_compatibility() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cjk_compatibility.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_compatibility_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_COMPATIBILITY_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_COMPATIBILITY_FORMS>
pub fn Character_UnicodeBlock::get_cjk_compatibility_forms() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cjk_compatibility_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_compatibility_ideographs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_COMPATIBILITY_IDEOGRAPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_COMPATIBILITY_IDEOGRAPHS>
pub fn Character_UnicodeBlock::get_cjk_compatibility_ideographs() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_compatibility_ideographs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_compatibility_ideographs_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_COMPATIBILITY_IDEOGRAPHS_SUPPLEMENT",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_COMPATIBILITY_IDEOGRAPHS_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_cjk_compatibility_ideographs_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_compatibility_ideographs_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_radicals_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_RADICALS_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_RADICALS_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_cjk_radicals_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cjk_radicals_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_strokes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_STROKES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_STROKES>
pub fn Character_UnicodeBlock::get_cjk_strokes() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cjk_strokes.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_symbols_and_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_SYMBOLS_AND_PUNCTUATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_SYMBOLS_AND_PUNCTUATION>
pub fn Character_UnicodeBlock::get_cjk_symbols_and_punctuation() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_symbols_and_punctuation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cjk_unified_ideographs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_a() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_B>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_b() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_C", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_C>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_c() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_c.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_d : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_D", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_D>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_d() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_d.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_e : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_E", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_E>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_e() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_e.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::cjk_unified_ideographs_extension_e_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_f : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_F", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_F>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_f() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_f.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::cjk_unified_ideographs_extension_f_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__cjk_unified_ideographs_extension_g : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CJK_UNIFIED_IDEOGRAPHS_EXTENSION_G", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CJK_UNIFIED_IDEOGRAPHS_EXTENSION_G>
pub fn Character_UnicodeBlock::get_cjk_unified_ideographs_extension_g() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__cjk_unified_ideographs_extension_g.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::cjk_unified_ideographs_extension_g_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__combining_diacritical_marks : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMBINING_DIACRITICAL_MARKS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMBINING_DIACRITICAL_MARKS>
pub fn Character_UnicodeBlock::get_combining_diacritical_marks() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__combining_diacritical_marks.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__combining_diacritical_marks_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMBINING_DIACRITICAL_MARKS_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMBINING_DIACRITICAL_MARKS_EXTENDED>
pub fn Character_UnicodeBlock::get_combining_diacritical_marks_extended() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__combining_diacritical_marks_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::combining_diacritical_marks_extended_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__combining_diacritical_marks_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMBINING_DIACRITICAL_MARKS_SUPPLEMENT",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMBINING_DIACRITICAL_MARKS_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_combining_diacritical_marks_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__combining_diacritical_marks_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__combining_half_marks : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMBINING_HALF_MARKS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMBINING_HALF_MARKS>
pub fn Character_UnicodeBlock::get_combining_half_marks() -> Character_UnicodeBlock? {
  match f_character_unicode_block__combining_half_marks.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__combining_marks_for_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMBINING_MARKS_FOR_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMBINING_MARKS_FOR_SYMBOLS>
pub fn Character_UnicodeBlock::get_combining_marks_for_symbols() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__combining_marks_for_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__common_indic_number_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COMMON_INDIC_NUMBER_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COMMON_INDIC_NUMBER_FORMS>
pub fn Character_UnicodeBlock::get_common_indic_number_forms() -> Character_UnicodeBlock? {
  match f_character_unicode_block__common_indic_number_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__control_pictures : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CONTROL_PICTURES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CONTROL_PICTURES>
pub fn Character_UnicodeBlock::get_control_pictures() -> Character_UnicodeBlock? {
  match f_character_unicode_block__control_pictures.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__coptic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COPTIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COPTIC>
pub fn Character_UnicodeBlock::get_coptic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__coptic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__coptic_epact_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COPTIC_EPACT_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COPTIC_EPACT_NUMBERS>
pub fn Character_UnicodeBlock::get_coptic_epact_numbers() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__coptic_epact_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::coptic_epact_numbers_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__counting_rod_numerals : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"COUNTING_ROD_NUMERALS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#COUNTING_ROD_NUMERALS>
pub fn Character_UnicodeBlock::get_counting_rod_numerals() -> Character_UnicodeBlock? {
  match f_character_unicode_block__counting_rod_numerals.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cuneiform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CUNEIFORM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CUNEIFORM>
pub fn Character_UnicodeBlock::get_cuneiform() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cuneiform.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cuneiform_numbers_and_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CUNEIFORM_NUMBERS_AND_PUNCTUATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CUNEIFORM_NUMBERS_AND_PUNCTUATION>
pub fn Character_UnicodeBlock::get_cuneiform_numbers_and_punctuation() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__cuneiform_numbers_and_punctuation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__currency_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CURRENCY_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CURRENCY_SYMBOLS>
pub fn Character_UnicodeBlock::get_currency_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__currency_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cypriot_syllabary : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYPRIOT_SYLLABARY", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYPRIOT_SYLLABARY>
pub fn Character_UnicodeBlock::get_cypriot_syllabary() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cypriot_syllabary.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cyrillic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYRILLIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYRILLIC>
pub fn Character_UnicodeBlock::get_cyrillic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cyrillic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cyrillic_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYRILLIC_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYRILLIC_EXTENDED_A>
pub fn Character_UnicodeBlock::get_cyrillic_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cyrillic_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cyrillic_extended_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYRILLIC_EXTENDED_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYRILLIC_EXTENDED_B>
pub fn Character_UnicodeBlock::get_cyrillic_extended_b() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cyrillic_extended_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__cyrillic_extended_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYRILLIC_EXTENDED_C", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYRILLIC_EXTENDED_C>
pub fn Character_UnicodeBlock::get_cyrillic_extended_c() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__cyrillic_extended_c.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::cyrillic_extended_c_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__cyrillic_supplementary : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"CYRILLIC_SUPPLEMENTARY", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#CYRILLIC_SUPPLEMENTARY>
pub fn Character_UnicodeBlock::get_cyrillic_supplementary() -> Character_UnicodeBlock? {
  match f_character_unicode_block__cyrillic_supplementary.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__deseret : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DESERET", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DESERET>
pub fn Character_UnicodeBlock::get_deseret() -> Character_UnicodeBlock? {
  match f_character_unicode_block__deseret.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__devanagari : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DEVANAGARI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DEVANAGARI>
pub fn Character_UnicodeBlock::get_devanagari() -> Character_UnicodeBlock? {
  match f_character_unicode_block__devanagari.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__devanagari_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DEVANAGARI_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DEVANAGARI_EXTENDED>
pub fn Character_UnicodeBlock::get_devanagari_extended() -> Character_UnicodeBlock? {
  match f_character_unicode_block__devanagari_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__dingbats : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DINGBATS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DINGBATS>
pub fn Character_UnicodeBlock::get_dingbats() -> Character_UnicodeBlock? {
  match f_character_unicode_block__dingbats.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__dives_akuru : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DIVES_AKURU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DIVES_AKURU>
pub fn Character_UnicodeBlock::get_dives_akuru() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__dives_akuru.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::dives_akuru_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__dogra : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DOGRA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DOGRA>
pub fn Character_UnicodeBlock::get_dogra() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__dogra.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::dogra_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__domino_tiles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DOMINO_TILES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DOMINO_TILES>
pub fn Character_UnicodeBlock::get_domino_tiles() -> Character_UnicodeBlock? {
  match f_character_unicode_block__domino_tiles.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__duployan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"DUPLOYAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#DUPLOYAN>
pub fn Character_UnicodeBlock::get_duployan() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__duployan.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::duployan_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__early_dynastic_cuneiform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"EARLY_DYNASTIC_CUNEIFORM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#EARLY_DYNASTIC_CUNEIFORM>
pub fn Character_UnicodeBlock::get_early_dynastic_cuneiform() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__early_dynastic_cuneiform.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::early_dynastic_cuneiform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__egyptian_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"EGYPTIAN_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#EGYPTIAN_HIEROGLYPHS>
pub fn Character_UnicodeBlock::get_egyptian_hieroglyphs() -> Character_UnicodeBlock? {
  match f_character_unicode_block__egyptian_hieroglyphs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__egyptian_hieroglyph_format_controls : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"EGYPTIAN_HIEROGLYPH_FORMAT_CONTROLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#EGYPTIAN_HIEROGLYPH_FORMAT_CONTROLS>
pub fn Character_UnicodeBlock::get_egyptian_hieroglyph_format_controls() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__egyptian_hieroglyph_format_controls.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::egyptian_hieroglyph_format_controls_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__elbasan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ELBASAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ELBASAN>
pub fn Character_UnicodeBlock::get_elbasan() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__elbasan.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::elbasan_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__elymaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ELYMAIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ELYMAIC>
pub fn Character_UnicodeBlock::get_elymaic() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__elymaic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::elymaic_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__emoticons : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"EMOTICONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#EMOTICONS>
pub fn Character_UnicodeBlock::get_emoticons() -> Character_UnicodeBlock? {
  match f_character_unicode_block__emoticons.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__enclosed_alphanumerics : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ENCLOSED_ALPHANUMERICS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ENCLOSED_ALPHANUMERICS>
pub fn Character_UnicodeBlock::get_enclosed_alphanumerics() -> Character_UnicodeBlock? {
  match f_character_unicode_block__enclosed_alphanumerics.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__enclosed_alphanumeric_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ENCLOSED_ALPHANUMERIC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ENCLOSED_ALPHANUMERIC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_enclosed_alphanumeric_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__enclosed_alphanumeric_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__enclosed_cjk_letters_and_months : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ENCLOSED_CJK_LETTERS_AND_MONTHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ENCLOSED_CJK_LETTERS_AND_MONTHS>
pub fn Character_UnicodeBlock::get_enclosed_cjk_letters_and_months() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__enclosed_cjk_letters_and_months.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__enclosed_ideographic_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ENCLOSED_IDEOGRAPHIC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ENCLOSED_IDEOGRAPHIC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_enclosed_ideographic_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__enclosed_ideographic_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ethiopic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ETHIOPIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ETHIOPIC>
pub fn Character_UnicodeBlock::get_ethiopic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ethiopic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ethiopic_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ETHIOPIC_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ETHIOPIC_EXTENDED>
pub fn Character_UnicodeBlock::get_ethiopic_extended() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ethiopic_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ethiopic_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ETHIOPIC_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ETHIOPIC_EXTENDED_A>
pub fn Character_UnicodeBlock::get_ethiopic_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ethiopic_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ethiopic_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ETHIOPIC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ETHIOPIC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_ethiopic_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ethiopic_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__general_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GENERAL_PUNCTUATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GENERAL_PUNCTUATION>
pub fn Character_UnicodeBlock::get_general_punctuation() -> Character_UnicodeBlock? {
  match f_character_unicode_block__general_punctuation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__geometric_shapes : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GEOMETRIC_SHAPES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GEOMETRIC_SHAPES>
pub fn Character_UnicodeBlock::get_geometric_shapes() -> Character_UnicodeBlock? {
  match f_character_unicode_block__geometric_shapes.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__geometric_shapes_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GEOMETRIC_SHAPES_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GEOMETRIC_SHAPES_EXTENDED>
pub fn Character_UnicodeBlock::get_geometric_shapes_extended() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__geometric_shapes_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::geometric_shapes_extended_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__georgian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GEORGIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GEORGIAN>
pub fn Character_UnicodeBlock::get_georgian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__georgian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__georgian_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GEORGIAN_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GEORGIAN_EXTENDED>
pub fn Character_UnicodeBlock::get_georgian_extended() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__georgian_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::georgian_extended_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__georgian_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GEORGIAN_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GEORGIAN_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_georgian_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__georgian_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__glagolitic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GLAGOLITIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GLAGOLITIC>
pub fn Character_UnicodeBlock::get_glagolitic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__glagolitic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__glagolitic_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GLAGOLITIC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GLAGOLITIC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_glagolitic_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__glagolitic_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::glagolitic_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__gothic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GOTHIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GOTHIC>
pub fn Character_UnicodeBlock::get_gothic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__gothic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__grantha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GRANTHA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GRANTHA>
pub fn Character_UnicodeBlock::get_grantha() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__grantha.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::grantha_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__greek : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GREEK", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GREEK>
pub fn Character_UnicodeBlock::get_greek() -> Character_UnicodeBlock? {
  match f_character_unicode_block__greek.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__greek_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GREEK_EXTENDED", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GREEK_EXTENDED>
pub fn Character_UnicodeBlock::get_greek_extended() -> Character_UnicodeBlock? {
  match f_character_unicode_block__greek_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__gujarati : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GUJARATI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GUJARATI>
pub fn Character_UnicodeBlock::get_gujarati() -> Character_UnicodeBlock? {
  match f_character_unicode_block__gujarati.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__gunjala_gondi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GUNJALA_GONDI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GUNJALA_GONDI>
pub fn Character_UnicodeBlock::get_gunjala_gondi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__gunjala_gondi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::gunjala_gondi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__gurmukhi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"GURMUKHI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#GURMUKHI>
pub fn Character_UnicodeBlock::get_gurmukhi() -> Character_UnicodeBlock? {
  match f_character_unicode_block__gurmukhi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__halfwidth_and_fullwidth_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HALFWIDTH_AND_FULLWIDTH_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HALFWIDTH_AND_FULLWIDTH_FORMS>
pub fn Character_UnicodeBlock::get_halfwidth_and_fullwidth_forms() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__halfwidth_and_fullwidth_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hangul_compatibility_jamo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANGUL_COMPATIBILITY_JAMO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANGUL_COMPATIBILITY_JAMO>
pub fn Character_UnicodeBlock::get_hangul_compatibility_jamo() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hangul_compatibility_jamo.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hangul_jamo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANGUL_JAMO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANGUL_JAMO>
pub fn Character_UnicodeBlock::get_hangul_jamo() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hangul_jamo.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hangul_jamo_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANGUL_JAMO_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANGUL_JAMO_EXTENDED_A>
pub fn Character_UnicodeBlock::get_hangul_jamo_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hangul_jamo_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hangul_jamo_extended_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANGUL_JAMO_EXTENDED_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANGUL_JAMO_EXTENDED_B>
pub fn Character_UnicodeBlock::get_hangul_jamo_extended_b() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hangul_jamo_extended_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hangul_syllables : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANGUL_SYLLABLES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANGUL_SYLLABLES>
pub fn Character_UnicodeBlock::get_hangul_syllables() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hangul_syllables.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hanifi_rohingya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANIFI_ROHINGYA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANIFI_ROHINGYA>
pub fn Character_UnicodeBlock::get_hanifi_rohingya() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__hanifi_rohingya.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::hanifi_rohingya_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__hanunoo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HANUNOO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HANUNOO>
pub fn Character_UnicodeBlock::get_hanunoo() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hanunoo.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hatran : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HATRAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HATRAN>
pub fn Character_UnicodeBlock::get_hatran() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__hatran.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::hatran_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__hebrew : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HEBREW", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HEBREW>
pub fn Character_UnicodeBlock::get_hebrew() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hebrew.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__high_private_use_surrogates : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HIGH_PRIVATE_USE_SURROGATES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HIGH_PRIVATE_USE_SURROGATES>
pub fn Character_UnicodeBlock::get_high_private_use_surrogates() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__high_private_use_surrogates.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__high_surrogates : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HIGH_SURROGATES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HIGH_SURROGATES>
pub fn Character_UnicodeBlock::get_high_surrogates() -> Character_UnicodeBlock? {
  match f_character_unicode_block__high_surrogates.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__hiragana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"HIRAGANA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#HIRAGANA>
pub fn Character_UnicodeBlock::get_hiragana() -> Character_UnicodeBlock? {
  match f_character_unicode_block__hiragana.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ideographic_description_characters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"IDEOGRAPHIC_DESCRIPTION_CHARACTERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#IDEOGRAPHIC_DESCRIPTION_CHARACTERS>
pub fn Character_UnicodeBlock::get_ideographic_description_characters() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__ideographic_description_characters.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ideographic_symbols_and_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"IDEOGRAPHIC_SYMBOLS_AND_PUNCTUATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#IDEOGRAPHIC_SYMBOLS_AND_PUNCTUATION>
pub fn Character_UnicodeBlock::get_ideographic_symbols_and_punctuation() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__ideographic_symbols_and_punctuation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::ideographic_symbols_and_punctuation_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__imperial_aramaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"IMPERIAL_ARAMAIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#IMPERIAL_ARAMAIC>
pub fn Character_UnicodeBlock::get_imperial_aramaic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__imperial_aramaic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__indic_siyaq_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"INDIC_SIYAQ_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#INDIC_SIYAQ_NUMBERS>
pub fn Character_UnicodeBlock::get_indic_siyaq_numbers() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__indic_siyaq_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::indic_siyaq_numbers_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__inscriptional_pahlavi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"INSCRIPTIONAL_PAHLAVI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#INSCRIPTIONAL_PAHLAVI>
pub fn Character_UnicodeBlock::get_inscriptional_pahlavi() -> Character_UnicodeBlock? {
  match f_character_unicode_block__inscriptional_pahlavi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__inscriptional_parthian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"INSCRIPTIONAL_PARTHIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#INSCRIPTIONAL_PARTHIAN>
pub fn Character_UnicodeBlock::get_inscriptional_parthian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__inscriptional_parthian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ipa_extensions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"IPA_EXTENSIONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#IPA_EXTENSIONS>
pub fn Character_UnicodeBlock::get_ipa_extensions() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ipa_extensions.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__javanese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"JAVANESE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#JAVANESE>
pub fn Character_UnicodeBlock::get_javanese() -> Character_UnicodeBlock? {
  match f_character_unicode_block__javanese.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kaithi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KAITHI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KAITHI>
pub fn Character_UnicodeBlock::get_kaithi() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kaithi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kana_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KANA_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KANA_EXTENDED_A>
pub fn Character_UnicodeBlock::get_kana_extended_a() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__kana_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::kana_extended_a_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__kana_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KANA_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KANA_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_kana_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kana_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kanbun : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KANBUN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KANBUN>
pub fn Character_UnicodeBlock::get_kanbun() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kanbun.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kangxi_radicals : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KANGXI_RADICALS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KANGXI_RADICALS>
pub fn Character_UnicodeBlock::get_kangxi_radicals() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kangxi_radicals.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kannada : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KANNADA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KANNADA>
pub fn Character_UnicodeBlock::get_kannada() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kannada.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__katakana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KATAKANA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KATAKANA>
pub fn Character_UnicodeBlock::get_katakana() -> Character_UnicodeBlock? {
  match f_character_unicode_block__katakana.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__katakana_phonetic_extensions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KATAKANA_PHONETIC_EXTENSIONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KATAKANA_PHONETIC_EXTENSIONS>
pub fn Character_UnicodeBlock::get_katakana_phonetic_extensions() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__katakana_phonetic_extensions.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kayah_li : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KAYAH_LI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KAYAH_LI>
pub fn Character_UnicodeBlock::get_kayah_li() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kayah_li.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__kharoshthi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHAROSHTHI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHAROSHTHI>
pub fn Character_UnicodeBlock::get_kharoshthi() -> Character_UnicodeBlock? {
  match f_character_unicode_block__kharoshthi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__khitan_small_script : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHITAN_SMALL_SCRIPT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHITAN_SMALL_SCRIPT>
pub fn Character_UnicodeBlock::get_khitan_small_script() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__khitan_small_script.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::khitan_small_script_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__khmer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHMER", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHMER>
pub fn Character_UnicodeBlock::get_khmer() -> Character_UnicodeBlock? {
  match f_character_unicode_block__khmer.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__khmer_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHMER_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHMER_SYMBOLS>
pub fn Character_UnicodeBlock::get_khmer_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__khmer_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__khojki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHOJKI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHOJKI>
pub fn Character_UnicodeBlock::get_khojki() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__khojki.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::khojki_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__khudawadi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"KHUDAWADI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#KHUDAWADI>
pub fn Character_UnicodeBlock::get_khudawadi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__khudawadi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::khudawadi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__lao : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LAO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LAO>
pub fn Character_UnicodeBlock::get_lao() -> Character_UnicodeBlock? {
  match f_character_unicode_block__lao.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_1_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_1_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_1_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_latin_1_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_1_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_A>
pub fn Character_UnicodeBlock::get_latin_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_additional : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_ADDITIONAL", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_ADDITIONAL>
pub fn Character_UnicodeBlock::get_latin_extended_additional() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_extended_additional.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_B>
pub fn Character_UnicodeBlock::get_latin_extended_b() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_extended_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_C", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_C>
pub fn Character_UnicodeBlock::get_latin_extended_c() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_extended_c.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_d : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_D", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_D>
pub fn Character_UnicodeBlock::get_latin_extended_d() -> Character_UnicodeBlock? {
  match f_character_unicode_block__latin_extended_d.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__latin_extended_e : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LATIN_EXTENDED_E", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LATIN_EXTENDED_E>
pub fn Character_UnicodeBlock::get_latin_extended_e() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__latin_extended_e.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::latin_extended_e_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__lepcha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LEPCHA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LEPCHA>
pub fn Character_UnicodeBlock::get_lepcha() -> Character_UnicodeBlock? {
  match f_character_unicode_block__lepcha.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__letterlike_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LETTERLIKE_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LETTERLIKE_SYMBOLS>
pub fn Character_UnicodeBlock::get_letterlike_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__letterlike_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__limbu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LIMBU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LIMBU>
pub fn Character_UnicodeBlock::get_limbu() -> Character_UnicodeBlock? {
  match f_character_unicode_block__limbu.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__linear_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LINEAR_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LINEAR_A>
pub fn Character_UnicodeBlock::get_linear_a() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__linear_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::linear_a_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__linear_b_ideograms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LINEAR_B_IDEOGRAMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LINEAR_B_IDEOGRAMS>
pub fn Character_UnicodeBlock::get_linear_b_ideograms() -> Character_UnicodeBlock? {
  match f_character_unicode_block__linear_b_ideograms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__linear_b_syllabary : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LINEAR_B_SYLLABARY", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LINEAR_B_SYLLABARY>
pub fn Character_UnicodeBlock::get_linear_b_syllabary() -> Character_UnicodeBlock? {
  match f_character_unicode_block__linear_b_syllabary.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__lisu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LISU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LISU>
pub fn Character_UnicodeBlock::get_lisu() -> Character_UnicodeBlock? {
  match f_character_unicode_block__lisu.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__lisu_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LISU_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LISU_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_lisu_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__lisu_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::lisu_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__low_surrogates : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LOW_SURROGATES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LOW_SURROGATES>
pub fn Character_UnicodeBlock::get_low_surrogates() -> Character_UnicodeBlock? {
  match f_character_unicode_block__low_surrogates.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__lycian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LYCIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LYCIAN>
pub fn Character_UnicodeBlock::get_lycian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__lycian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__lydian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"LYDIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#LYDIAN>
pub fn Character_UnicodeBlock::get_lydian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__lydian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mahajani : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MAHAJANI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MAHAJANI>
pub fn Character_UnicodeBlock::get_mahajani() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__mahajani.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::mahajani_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__mahjong_tiles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MAHJONG_TILES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MAHJONG_TILES>
pub fn Character_UnicodeBlock::get_mahjong_tiles() -> Character_UnicodeBlock? {
  match f_character_unicode_block__mahjong_tiles.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__makasar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MAKASAR", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MAKASAR>
pub fn Character_UnicodeBlock::get_makasar() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__makasar.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::makasar_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__malayalam : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MALAYALAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MALAYALAM>
pub fn Character_UnicodeBlock::get_malayalam() -> Character_UnicodeBlock? {
  match f_character_unicode_block__malayalam.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mandaic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MANDAIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MANDAIC>
pub fn Character_UnicodeBlock::get_mandaic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__mandaic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__manichaean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MANICHAEAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MANICHAEAN>
pub fn Character_UnicodeBlock::get_manichaean() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__manichaean.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::manichaean_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__marchen : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MARCHEN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MARCHEN>
pub fn Character_UnicodeBlock::get_marchen() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__marchen.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::marchen_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__masaram_gondi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MASARAM_GONDI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MASARAM_GONDI>
pub fn Character_UnicodeBlock::get_masaram_gondi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__masaram_gondi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::masaram_gondi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__mathematical_alphanumeric_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MATHEMATICAL_ALPHANUMERIC_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MATHEMATICAL_ALPHANUMERIC_SYMBOLS>
pub fn Character_UnicodeBlock::get_mathematical_alphanumeric_symbols() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__mathematical_alphanumeric_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mathematical_operators : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MATHEMATICAL_OPERATORS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MATHEMATICAL_OPERATORS>
pub fn Character_UnicodeBlock::get_mathematical_operators() -> Character_UnicodeBlock? {
  match f_character_unicode_block__mathematical_operators.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mayan_numerals : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MAYAN_NUMERALS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MAYAN_NUMERALS>
pub fn Character_UnicodeBlock::get_mayan_numerals() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__mayan_numerals.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::mayan_numerals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__medefaidrin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MEDEFAIDRIN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MEDEFAIDRIN>
pub fn Character_UnicodeBlock::get_medefaidrin() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__medefaidrin.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::medefaidrin_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__meetei_mayek : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MEETEI_MAYEK", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MEETEI_MAYEK>
pub fn Character_UnicodeBlock::get_meetei_mayek() -> Character_UnicodeBlock? {
  match f_character_unicode_block__meetei_mayek.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__meetei_mayek_extensions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MEETEI_MAYEK_EXTENSIONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MEETEI_MAYEK_EXTENSIONS>
pub fn Character_UnicodeBlock::get_meetei_mayek_extensions() -> Character_UnicodeBlock? {
  match f_character_unicode_block__meetei_mayek_extensions.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mende_kikakui : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MENDE_KIKAKUI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MENDE_KIKAKUI>
pub fn Character_UnicodeBlock::get_mende_kikakui() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__mende_kikakui.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::mende_kikakui_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__meroitic_cursive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MEROITIC_CURSIVE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MEROITIC_CURSIVE>
pub fn Character_UnicodeBlock::get_meroitic_cursive() -> Character_UnicodeBlock? {
  match f_character_unicode_block__meroitic_cursive.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__meroitic_hieroglyphs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MEROITIC_HIEROGLYPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MEROITIC_HIEROGLYPHS>
pub fn Character_UnicodeBlock::get_meroitic_hieroglyphs() -> Character_UnicodeBlock? {
  match f_character_unicode_block__meroitic_hieroglyphs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miao : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MIAO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MIAO>
pub fn Character_UnicodeBlock::get_miao() -> Character_UnicodeBlock? {
  match f_character_unicode_block__miao.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_mathematical_symbols_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_MATHEMATICAL_SYMBOLS_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_MATHEMATICAL_SYMBOLS_A>
pub fn Character_UnicodeBlock::get_miscellaneous_mathematical_symbols_a() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__miscellaneous_mathematical_symbols_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_mathematical_symbols_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_MATHEMATICAL_SYMBOLS_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_MATHEMATICAL_SYMBOLS_B>
pub fn Character_UnicodeBlock::get_miscellaneous_mathematical_symbols_b() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__miscellaneous_mathematical_symbols_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_SYMBOLS>
pub fn Character_UnicodeBlock::get_miscellaneous_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__miscellaneous_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_symbols_and_arrows : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_SYMBOLS_AND_ARROWS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_SYMBOLS_AND_ARROWS>
pub fn Character_UnicodeBlock::get_miscellaneous_symbols_and_arrows() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__miscellaneous_symbols_and_arrows.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_symbols_and_pictographs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_SYMBOLS_AND_PICTOGRAPHS",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_SYMBOLS_AND_PICTOGRAPHS>
pub fn Character_UnicodeBlock::get_miscellaneous_symbols_and_pictographs() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__miscellaneous_symbols_and_pictographs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__miscellaneous_technical : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MISCELLANEOUS_TECHNICAL", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MISCELLANEOUS_TECHNICAL>
pub fn Character_UnicodeBlock::get_miscellaneous_technical() -> Character_UnicodeBlock? {
  match f_character_unicode_block__miscellaneous_technical.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__modi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MODI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MODI>
pub fn Character_UnicodeBlock::get_modi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__modi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::modi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__modifier_tone_letters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MODIFIER_TONE_LETTERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MODIFIER_TONE_LETTERS>
pub fn Character_UnicodeBlock::get_modifier_tone_letters() -> Character_UnicodeBlock? {
  match f_character_unicode_block__modifier_tone_letters.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mongolian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MONGOLIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MONGOLIAN>
pub fn Character_UnicodeBlock::get_mongolian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__mongolian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__mongolian_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MONGOLIAN_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MONGOLIAN_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_mongolian_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__mongolian_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::mongolian_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__mro : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MRO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MRO>
pub fn Character_UnicodeBlock::get_mro() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__mro.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::mro_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__multani : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MULTANI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MULTANI>
pub fn Character_UnicodeBlock::get_multani() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__multani.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::multani_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__musical_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MUSICAL_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MUSICAL_SYMBOLS>
pub fn Character_UnicodeBlock::get_musical_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__musical_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__myanmar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MYANMAR", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MYANMAR>
pub fn Character_UnicodeBlock::get_myanmar() -> Character_UnicodeBlock? {
  match f_character_unicode_block__myanmar.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__myanmar_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MYANMAR_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MYANMAR_EXTENDED_A>
pub fn Character_UnicodeBlock::get_myanmar_extended_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__myanmar_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__myanmar_extended_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"MYANMAR_EXTENDED_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#MYANMAR_EXTENDED_B>
pub fn Character_UnicodeBlock::get_myanmar_extended_b() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__myanmar_extended_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::myanmar_extended_b_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__nabataean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NABATAEAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NABATAEAN>
pub fn Character_UnicodeBlock::get_nabataean() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__nabataean.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::nabataean_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__nandinagari : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NANDINAGARI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NANDINAGARI>
pub fn Character_UnicodeBlock::get_nandinagari() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__nandinagari.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::nandinagari_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__newa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NEWA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NEWA>
pub fn Character_UnicodeBlock::get_newa() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__newa.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::newa_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__new_tai_lue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NEW_TAI_LUE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NEW_TAI_LUE>
pub fn Character_UnicodeBlock::get_new_tai_lue() -> Character_UnicodeBlock? {
  match f_character_unicode_block__new_tai_lue.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__nko : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NKO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NKO>
pub fn Character_UnicodeBlock::get_nko() -> Character_UnicodeBlock? {
  match f_character_unicode_block__nko.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__number_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NUMBER_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NUMBER_FORMS>
pub fn Character_UnicodeBlock::get_number_forms() -> Character_UnicodeBlock? {
  match f_character_unicode_block__number_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__nushu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NUSHU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NUSHU>
pub fn Character_UnicodeBlock::get_nushu() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__nushu.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::nushu_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__nyiakeng_puachue_hmong : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"NYIAKENG_PUACHUE_HMONG", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#NYIAKENG_PUACHUE_HMONG>
pub fn Character_UnicodeBlock::get_nyiakeng_puachue_hmong() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__nyiakeng_puachue_hmong.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::nyiakeng_puachue_hmong_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__ogham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OGHAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OGHAM>
pub fn Character_UnicodeBlock::get_ogham() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ogham.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__old_hungarian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_HUNGARIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_HUNGARIAN>
pub fn Character_UnicodeBlock::get_old_hungarian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__old_hungarian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::old_hungarian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__old_italic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_ITALIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_ITALIC>
pub fn Character_UnicodeBlock::get_old_italic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__old_italic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__old_north_arabian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_NORTH_ARABIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_NORTH_ARABIAN>
pub fn Character_UnicodeBlock::get_old_north_arabian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__old_north_arabian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::old_north_arabian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__old_permic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_PERMIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_PERMIC>
pub fn Character_UnicodeBlock::get_old_permic() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__old_permic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::old_permic_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__old_persian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_PERSIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_PERSIAN>
pub fn Character_UnicodeBlock::get_old_persian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__old_persian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__old_sogdian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_SOGDIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_SOGDIAN>
pub fn Character_UnicodeBlock::get_old_sogdian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__old_sogdian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::old_sogdian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__old_south_arabian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_SOUTH_ARABIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_SOUTH_ARABIAN>
pub fn Character_UnicodeBlock::get_old_south_arabian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__old_south_arabian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__old_turkic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OLD_TURKIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OLD_TURKIC>
pub fn Character_UnicodeBlock::get_old_turkic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__old_turkic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ol_chiki : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OL_CHIKI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OL_CHIKI>
pub fn Character_UnicodeBlock::get_ol_chiki() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ol_chiki.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__optical_character_recognition : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OPTICAL_CHARACTER_RECOGNITION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OPTICAL_CHARACTER_RECOGNITION>
pub fn Character_UnicodeBlock::get_optical_character_recognition() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__optical_character_recognition.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__oriya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ORIYA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ORIYA>
pub fn Character_UnicodeBlock::get_oriya() -> Character_UnicodeBlock? {
  match f_character_unicode_block__oriya.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ornamental_dingbats : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ORNAMENTAL_DINGBATS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ORNAMENTAL_DINGBATS>
pub fn Character_UnicodeBlock::get_ornamental_dingbats() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__ornamental_dingbats.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::ornamental_dingbats_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__osage : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OSAGE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OSAGE>
pub fn Character_UnicodeBlock::get_osage() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__osage.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::osage_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__osmanya : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OSMANYA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OSMANYA>
pub fn Character_UnicodeBlock::get_osmanya() -> Character_UnicodeBlock? {
  match f_character_unicode_block__osmanya.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ottoman_siyaq_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"OTTOMAN_SIYAQ_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#OTTOMAN_SIYAQ_NUMBERS>
pub fn Character_UnicodeBlock::get_ottoman_siyaq_numbers() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__ottoman_siyaq_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::ottoman_siyaq_numbers_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__pahawh_hmong : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PAHAWH_HMONG", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PAHAWH_HMONG>
pub fn Character_UnicodeBlock::get_pahawh_hmong() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__pahawh_hmong.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::pahawh_hmong_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__palmyrene : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PALMYRENE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PALMYRENE>
pub fn Character_UnicodeBlock::get_palmyrene() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__palmyrene.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::palmyrene_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__pau_cin_hau : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PAU_CIN_HAU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PAU_CIN_HAU>
pub fn Character_UnicodeBlock::get_pau_cin_hau() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__pau_cin_hau.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::pau_cin_hau_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__phags_pa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PHAGS_PA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PHAGS_PA>
pub fn Character_UnicodeBlock::get_phags_pa() -> Character_UnicodeBlock? {
  match f_character_unicode_block__phags_pa.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__phaistos_disc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PHAISTOS_DISC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PHAISTOS_DISC>
pub fn Character_UnicodeBlock::get_phaistos_disc() -> Character_UnicodeBlock? {
  match f_character_unicode_block__phaistos_disc.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__phoenician : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PHOENICIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PHOENICIAN>
pub fn Character_UnicodeBlock::get_phoenician() -> Character_UnicodeBlock? {
  match f_character_unicode_block__phoenician.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__phonetic_extensions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PHONETIC_EXTENSIONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PHONETIC_EXTENSIONS>
pub fn Character_UnicodeBlock::get_phonetic_extensions() -> Character_UnicodeBlock? {
  match f_character_unicode_block__phonetic_extensions.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__phonetic_extensions_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PHONETIC_EXTENSIONS_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PHONETIC_EXTENSIONS_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_phonetic_extensions_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__phonetic_extensions_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__playing_cards : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PLAYING_CARDS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PLAYING_CARDS>
pub fn Character_UnicodeBlock::get_playing_cards() -> Character_UnicodeBlock? {
  match f_character_unicode_block__playing_cards.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__private_use_area : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PRIVATE_USE_AREA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PRIVATE_USE_AREA>
pub fn Character_UnicodeBlock::get_private_use_area() -> Character_UnicodeBlock? {
  match f_character_unicode_block__private_use_area.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__psalter_pahlavi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"PSALTER_PAHLAVI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#PSALTER_PAHLAVI>
pub fn Character_UnicodeBlock::get_psalter_pahlavi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__psalter_pahlavi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::psalter_pahlavi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__rejang : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"REJANG", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#REJANG>
pub fn Character_UnicodeBlock::get_rejang() -> Character_UnicodeBlock? {
  match f_character_unicode_block__rejang.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__rumi_numeral_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"RUMI_NUMERAL_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#RUMI_NUMERAL_SYMBOLS>
pub fn Character_UnicodeBlock::get_rumi_numeral_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__rumi_numeral_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__runic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"RUNIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#RUNIC>
pub fn Character_UnicodeBlock::get_runic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__runic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__samaritan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SAMARITAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SAMARITAN>
pub fn Character_UnicodeBlock::get_samaritan() -> Character_UnicodeBlock? {
  match f_character_unicode_block__samaritan.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__saurashtra : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SAURASHTRA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SAURASHTRA>
pub fn Character_UnicodeBlock::get_saurashtra() -> Character_UnicodeBlock? {
  match f_character_unicode_block__saurashtra.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__sharada : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SHARADA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SHARADA>
pub fn Character_UnicodeBlock::get_sharada() -> Character_UnicodeBlock? {
  match f_character_unicode_block__sharada.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__shavian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SHAVIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SHAVIAN>
pub fn Character_UnicodeBlock::get_shavian() -> Character_UnicodeBlock? {
  match f_character_unicode_block__shavian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__shorthand_format_controls : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SHORTHAND_FORMAT_CONTROLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SHORTHAND_FORMAT_CONTROLS>
pub fn Character_UnicodeBlock::get_shorthand_format_controls() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__shorthand_format_controls.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::shorthand_format_controls_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__siddham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SIDDHAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SIDDHAM>
pub fn Character_UnicodeBlock::get_siddham() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__siddham.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::siddham_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__sinhala : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SINHALA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SINHALA>
pub fn Character_UnicodeBlock::get_sinhala() -> Character_UnicodeBlock? {
  match f_character_unicode_block__sinhala.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__sinhala_archaic_numbers : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SINHALA_ARCHAIC_NUMBERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SINHALA_ARCHAIC_NUMBERS>
pub fn Character_UnicodeBlock::get_sinhala_archaic_numbers() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__sinhala_archaic_numbers.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::sinhala_archaic_numbers_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__small_form_variants : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SMALL_FORM_VARIANTS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SMALL_FORM_VARIANTS>
pub fn Character_UnicodeBlock::get_small_form_variants() -> Character_UnicodeBlock? {
  match f_character_unicode_block__small_form_variants.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__small_kana_extension : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SMALL_KANA_EXTENSION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SMALL_KANA_EXTENSION>
pub fn Character_UnicodeBlock::get_small_kana_extension() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__small_kana_extension.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::small_kana_extension_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__sogdian : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SOGDIAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SOGDIAN>
pub fn Character_UnicodeBlock::get_sogdian() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__sogdian.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::sogdian_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__sora_sompeng : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SORA_SOMPENG", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SORA_SOMPENG>
pub fn Character_UnicodeBlock::get_sora_sompeng() -> Character_UnicodeBlock? {
  match f_character_unicode_block__sora_sompeng.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__soyombo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SOYOMBO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SOYOMBO>
pub fn Character_UnicodeBlock::get_soyombo() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__soyombo.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::soyombo_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__spacing_modifier_letters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SPACING_MODIFIER_LETTERS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SPACING_MODIFIER_LETTERS>
pub fn Character_UnicodeBlock::get_spacing_modifier_letters() -> Character_UnicodeBlock? {
  match f_character_unicode_block__spacing_modifier_letters.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__specials : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SPECIALS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SPECIALS>
pub fn Character_UnicodeBlock::get_specials() -> Character_UnicodeBlock? {
  match f_character_unicode_block__specials.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__sundanese : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUNDANESE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUNDANESE>
pub fn Character_UnicodeBlock::get_sundanese() -> Character_UnicodeBlock? {
  match f_character_unicode_block__sundanese.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__sundanese_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUNDANESE_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUNDANESE_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_sundanese_supplement() -> Character_UnicodeBlock? {
  match f_character_unicode_block__sundanese_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__superscripts_and_subscripts : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPERSCRIPTS_AND_SUBSCRIPTS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPERSCRIPTS_AND_SUBSCRIPTS>
pub fn Character_UnicodeBlock::get_superscripts_and_subscripts() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__superscripts_and_subscripts.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplemental_arrows_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_ARROWS_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_ARROWS_A>
pub fn Character_UnicodeBlock::get_supplemental_arrows_a() -> Character_UnicodeBlock? {
  match f_character_unicode_block__supplemental_arrows_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplemental_arrows_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_ARROWS_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_ARROWS_B>
pub fn Character_UnicodeBlock::get_supplemental_arrows_b() -> Character_UnicodeBlock? {
  match f_character_unicode_block__supplemental_arrows_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplemental_arrows_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_ARROWS_C", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_ARROWS_C>
pub fn Character_UnicodeBlock::get_supplemental_arrows_c() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__supplemental_arrows_c.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::supplemental_arrows_c_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__supplemental_mathematical_operators : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_MATHEMATICAL_OPERATORS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_MATHEMATICAL_OPERATORS>
pub fn Character_UnicodeBlock::get_supplemental_mathematical_operators() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__supplemental_mathematical_operators.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplemental_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_PUNCTUATION", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_PUNCTUATION>
pub fn Character_UnicodeBlock::get_supplemental_punctuation() -> Character_UnicodeBlock? {
  match f_character_unicode_block__supplemental_punctuation.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplemental_symbols_and_pictographs : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTAL_SYMBOLS_AND_PICTOGRAPHS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTAL_SYMBOLS_AND_PICTOGRAPHS>
pub fn Character_UnicodeBlock::get_supplemental_symbols_and_pictographs() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__supplemental_symbols_and_pictographs.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::supplemental_symbols_and_pictographs_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__supplementary_private_use_area_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTARY_PRIVATE_USE_AREA_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTARY_PRIVATE_USE_AREA_A>
pub fn Character_UnicodeBlock::get_supplementary_private_use_area_a() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__supplementary_private_use_area_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__supplementary_private_use_area_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUPPLEMENTARY_PRIVATE_USE_AREA_B", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUPPLEMENTARY_PRIVATE_USE_AREA_B>
pub fn Character_UnicodeBlock::get_supplementary_private_use_area_b() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__supplementary_private_use_area_b.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__surrogates_area : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SURROGATES_AREA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SURROGATES_AREA>
pub fn Character_UnicodeBlock::get_surrogates_area() -> Character_UnicodeBlock? {
  match f_character_unicode_block__surrogates_area.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__sutton_signwriting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SUTTON_SIGNWRITING", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SUTTON_SIGNWRITING>
pub fn Character_UnicodeBlock::get_sutton_signwriting() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__sutton_signwriting.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::sutton_signwriting_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__syloti_nagri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SYLOTI_NAGRI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SYLOTI_NAGRI>
pub fn Character_UnicodeBlock::get_syloti_nagri() -> Character_UnicodeBlock? {
  match f_character_unicode_block__syloti_nagri.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__symbols_and_pictographs_extended_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SYMBOLS_AND_PICTOGRAPHS_EXTENDED_A", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SYMBOLS_AND_PICTOGRAPHS_EXTENDED_A>
pub fn Character_UnicodeBlock::get_symbols_and_pictographs_extended_a() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__symbols_and_pictographs_extended_a.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::symbols_and_pictographs_extended_a_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__symbols_for_legacy_computing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SYMBOLS_FOR_LEGACY_COMPUTING", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SYMBOLS_FOR_LEGACY_COMPUTING>
pub fn Character_UnicodeBlock::get_symbols_for_legacy_computing() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match
    f_character_unicode_block__symbols_for_legacy_computing.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::symbols_for_legacy_computing_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__syriac : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SYRIAC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SYRIAC>
pub fn Character_UnicodeBlock::get_syriac() -> Character_UnicodeBlock? {
  match f_character_unicode_block__syriac.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__syriac_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"SYRIAC_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#SYRIAC_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_syriac_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__syriac_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::syriac_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__tagalog : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAGALOG", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAGALOG>
pub fn Character_UnicodeBlock::get_tagalog() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tagalog.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tagbanwa : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAGBANWA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAGBANWA>
pub fn Character_UnicodeBlock::get_tagbanwa() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tagbanwa.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tags : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAGS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAGS>
pub fn Character_UnicodeBlock::get_tags() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tags.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tai_le : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAI_LE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAI_LE>
pub fn Character_UnicodeBlock::get_tai_le() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tai_le.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tai_tham : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAI_THAM", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAI_THAM>
pub fn Character_UnicodeBlock::get_tai_tham() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tai_tham.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tai_viet : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAI_VIET", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAI_VIET>
pub fn Character_UnicodeBlock::get_tai_viet() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tai_viet.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tai_xuan_jing_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAI_XUAN_JING_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAI_XUAN_JING_SYMBOLS>
pub fn Character_UnicodeBlock::get_tai_xuan_jing_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tai_xuan_jing_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__takri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAKRI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAKRI>
pub fn Character_UnicodeBlock::get_takri() -> Character_UnicodeBlock? {
  match f_character_unicode_block__takri.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tamil : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAMIL", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAMIL>
pub fn Character_UnicodeBlock::get_tamil() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tamil.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tamil_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TAMIL_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TAMIL_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_tamil_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__tamil_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::tamil_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__tangut : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TANGUT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TANGUT>
pub fn Character_UnicodeBlock::get_tangut() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__tangut.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::tangut_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__tangut_components : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TANGUT_COMPONENTS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TANGUT_COMPONENTS>
pub fn Character_UnicodeBlock::get_tangut_components() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__tangut_components.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::tangut_components_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__tangut_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TANGUT_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TANGUT_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_tangut_supplement() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__tangut_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::tangut_supplement_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__telugu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TELUGU", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TELUGU>
pub fn Character_UnicodeBlock::get_telugu() -> Character_UnicodeBlock? {
  match f_character_unicode_block__telugu.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__thaana : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"THAANA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#THAANA>
pub fn Character_UnicodeBlock::get_thaana() -> Character_UnicodeBlock? {
  match f_character_unicode_block__thaana.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__thai : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"THAI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#THAI>
pub fn Character_UnicodeBlock::get_thai() -> Character_UnicodeBlock? {
  match f_character_unicode_block__thai.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tibetan : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TIBETAN", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TIBETAN>
pub fn Character_UnicodeBlock::get_tibetan() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tibetan.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tifinagh : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TIFINAGH", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TIFINAGH>
pub fn Character_UnicodeBlock::get_tifinagh() -> Character_UnicodeBlock? {
  match f_character_unicode_block__tifinagh.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__tirhuta : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TIRHUTA", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TIRHUTA>
pub fn Character_UnicodeBlock::get_tirhuta() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__tirhuta.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::tirhuta_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__transport_and_map_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"TRANSPORT_AND_MAP_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#TRANSPORT_AND_MAP_SYMBOLS>
pub fn Character_UnicodeBlock::get_transport_and_map_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__transport_and_map_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__ugaritic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"UGARITIC", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#UGARITIC>
pub fn Character_UnicodeBlock::get_ugaritic() -> Character_UnicodeBlock? {
  match f_character_unicode_block__ugaritic.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__unified_canadian_aboriginal_syllabics : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"UNIFIED_CANADIAN_ABORIGINAL_SYLLABICS",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#UNIFIED_CANADIAN_ABORIGINAL_SYLLABICS>
pub fn Character_UnicodeBlock::get_unified_canadian_aboriginal_syllabics() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__unified_canadian_aboriginal_syllabics.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__unified_canadian_aboriginal_syllabics_extended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"UNIFIED_CANADIAN_ABORIGINAL_SYLLABICS_EXTENDED",
  b"Ljava/lang/Character$UnicodeBlock;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#UNIFIED_CANADIAN_ABORIGINAL_SYLLABICS_EXTENDED>
pub fn Character_UnicodeBlock::get_unified_canadian_aboriginal_syllabics_extended() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__unified_canadian_aboriginal_syllabics_extended.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__vai : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"VAI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#VAI>
pub fn Character_UnicodeBlock::get_vai() -> Character_UnicodeBlock? {
  match f_character_unicode_block__vai.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__variation_selectors : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"VARIATION_SELECTORS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#VARIATION_SELECTORS>
pub fn Character_UnicodeBlock::get_variation_selectors() -> Character_UnicodeBlock? {
  match f_character_unicode_block__variation_selectors.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__variation_selectors_supplement : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"VARIATION_SELECTORS_SUPPLEMENT", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#VARIATION_SELECTORS_SUPPLEMENT>
pub fn Character_UnicodeBlock::get_variation_selectors_supplement() -> Character_UnicodeBlock? {
  match
    f_character_unicode_block__variation_selectors_supplement.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__vedic_extensions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"VEDIC_EXTENSIONS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#VEDIC_EXTENSIONS>
pub fn Character_UnicodeBlock::get_vedic_extensions() -> Character_UnicodeBlock? {
  match f_character_unicode_block__vedic_extensions.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__vertical_forms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"VERTICAL_FORMS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#VERTICAL_FORMS>
pub fn Character_UnicodeBlock::get_vertical_forms() -> Character_UnicodeBlock? {
  match f_character_unicode_block__vertical_forms.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__wancho : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"WANCHO", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#WANCHO>
pub fn Character_UnicodeBlock::get_wancho() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__wancho.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::wancho_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__warang_citi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"WARANG_CITI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#WARANG_CITI>
pub fn Character_UnicodeBlock::get_warang_citi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__warang_citi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::warang_citi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__yezidi : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"YEZIDI", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#YEZIDI>
pub fn Character_UnicodeBlock::get_yezidi() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__yezidi.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::yezidi_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character_unicode_block__yijing_hexagram_symbols : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"YIJING_HEXAGRAM_SYMBOLS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#YIJING_HEXAGRAM_SYMBOLS>
pub fn Character_UnicodeBlock::get_yijing_hexagram_symbols() -> Character_UnicodeBlock? {
  match f_character_unicode_block__yijing_hexagram_symbols.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__yi_radicals : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"YI_RADICALS", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#YI_RADICALS>
pub fn Character_UnicodeBlock::get_yi_radicals() -> Character_UnicodeBlock? {
  match f_character_unicode_block__yi_radicals.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__yi_syllables : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"YI_SYLLABLES", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#YI_SYLLABLES>
pub fn Character_UnicodeBlock::get_yi_syllables() -> Character_UnicodeBlock? {
  match f_character_unicode_block__yi_syllables.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let f_character_unicode_block__zanabazar_square : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character$UnicodeBlock", b"ZANABAZAR_SQUARE", b"Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#ZANABAZAR_SQUARE>
pub fn Character_UnicodeBlock::get_zanabazar_square() -> Character_UnicodeBlock? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_character_unicode_block__zanabazar_square.get_static_obj() {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn Character_UnicodeBlock::zanabazar_square_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_character_unicode_block__for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeBlock", b"forName", b"(Ljava/lang/String;)Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Returns the UnicodeBlock with the given name.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#forName(java.lang.String)>
pub fn Character_UnicodeBlock::for_name(
  block_name : String,
) -> Character_UnicodeBlock {
  let args = m_character_unicode_block__for_name.borrow_args(1)
  args.set_string(0, block_name)
  let value = m_character_unicode_block__for_name.invoke_static_obj(args)
  args.drop_locals()
  m_character_unicode_block__for_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Character_UnicodeBlock::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character_UnicodeBlock::from_jobject(obj)
  }
}

///|
let m_character_unicode_block__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeBlock", b"of", b"(C)Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Returns the object representing the Unicode block containing the given character, or `null` if the character is not a member of a defined block.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#of(char)>
pub fn Character_UnicodeBlock::of(c : UInt16) -> Character_UnicodeBlock? {
  let args = m_character_unicode_block__of.borrow_args(1)
  args.set_u16(0, c)
  let value = m_character_unicode_block__of.invoke_static_obj(args)
  m_character_unicode_block__of.release_args()
  match value {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
let m_character_unicode_block__of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character$UnicodeBlock", b"of", b"(I)Ljava/lang/Character$UnicodeBlock;",
  true,
)

///|
/// Returns the object representing the Unicode block containing the given character (Unicode code point), or `null` if the character is not a member of a defined block.
/// Docs: <https://developer.android.com/reference/java/lang/Character.UnicodeBlock#of(int)>
pub fn Character_UnicodeBlock::of_int(
  code_point : Int32,
) -> Character_UnicodeBlock? {
  let value = m_character_unicode_block__of_int.invoke_static_obj_i32(
    code_point,
  )
  match value {
    None => None
    Some(obj) => Some(Character_UnicodeBlock::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Character_UnicodeBlock::cast(
  obj : T,
) -> Character_UnicodeBlock? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Compares two `Subset` objects for equality.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#equals(java.lang.Object)>
pub fn[T : IsObject] Character_UnicodeBlock::equals(
  self : Character_UnicodeBlock,
  obj : T?,
) -> Bool {
  self.as_character_subset().equals(obj)
}

///|
/// Returns the standard hash code as defined by the `Object#hashCode` method.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#hashCode()>
pub fn Character_UnicodeBlock::hash_code(
  self : Character_UnicodeBlock,
) -> Int32 {
  self.as_character_subset().hash_code()
}

///|
/// Returns the name of this subset.
/// Docs: <https://developer.android.com/reference/java/lang/Character.Subset#toString()>
pub fn Character_UnicodeBlock::to_string_(
  self : Character_UnicodeBlock,
) -> String {
  self.as_character_subset().to_string_()
}
