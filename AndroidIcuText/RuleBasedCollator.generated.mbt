///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator>
/// java: android.icu.text.RuleBasedCollator
pub struct RuleBasedCollator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RuleBasedCollator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RuleBasedCollator with fn from_jobject(obj) {
  RuleBasedCollator(obj)
}

///|
pub impl @JniRuntime.JavaObject for RuleBasedCollator with fn static_class_name() {
  Some(b"android/icu/text/RuleBasedCollator")
}

///|
pub impl Eq for RuleBasedCollator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RuleBasedCollator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RuleBasedCollator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RuleBasedCollator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RuleBasedCollator with Eq::{equal, not_equal}

///|
pub extend RuleBasedCollator with Hash::{hash_combine, hash}

///|
pub extend RuleBasedCollator with Show::{output, to_string}

///|
pub impl @debug.Debug for RuleBasedCollator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RuleBasedCollator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RuleBasedCollator with @debug.Debug::{to_repr}

///|
pub(open) trait IsRuleBasedCollator {
  fn as_rule_based_collator(Self) -> RuleBasedCollator
}

///|
pub impl IsRuleBasedCollator for RuleBasedCollator with fn as_rule_based_collator(
  self,
) {
  self
}

///|
pub extend RuleBasedCollator with IsRuleBasedCollator::{as_rule_based_collator}

///|
pub impl IsCollator for RuleBasedCollator with fn as_collator(self) {
  Collator::from_jobject(self.0)
}

///|
pub extend RuleBasedCollator with IsCollator::{as_collator}

///|
pub impl @AndroidIcuUtil.IsFreezable for RuleBasedCollator with fn as_freezable(
  self,
) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend RuleBasedCollator with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaLang.IsCloneable for RuleBasedCollator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend RuleBasedCollator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for RuleBasedCollator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RuleBasedCollator with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsComparator for RuleBasedCollator with fn as_comparator(
  self,
) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend RuleBasedCollator with @JavaUtil.IsComparator::{as_comparator}

///|
let m_rule_based_collator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#clone()>
pub fn RuleBasedCollator::clone(
  self : RuleBasedCollator,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_rule_based_collator__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"cloneAsThawed", b"()Landroid/icu/text/RuleBasedCollator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#cloneAsThawed()>
pub fn RuleBasedCollator::clone_as_thawed(
  self : RuleBasedCollator,
) -> RuleBasedCollator? {
  let value = m_rule_based_collator__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RuleBasedCollator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__compare_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"compare", b"(Ljava/lang/String;Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#compare(java.lang.String,%20java.lang.String)>
pub fn RuleBasedCollator::compare_string_string(
  self : RuleBasedCollator,
  source : String,
  target : String,
) -> Int32 {
  let args = m_rule_based_collator__compare_string_string.borrow_args(2)
  args.set_string(0, source)
  args.set_string(1, target)
  let value = m_rule_based_collator__compare_string_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_rule_based_collator__compare_string_string.release_args()
  value
}

///|
let m_rule_based_collator__decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getDecomposition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getDecomposition()>
pub fn RuleBasedCollator::decomposition(self : RuleBasedCollator) -> Int32 {
  let value = m_rule_based_collator__decomposition.invoke_i32_0(self.0)
  value
}

///|
let m_rule_based_collator__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RuleBasedCollator::equals(
  self : RuleBasedCollator,
  obj : T,
) -> Bool {
  let value = m_rule_based_collator__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_rule_based_collator__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"freeze", b"()Landroid/icu/text/Collator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#freeze()>
pub fn RuleBasedCollator::freeze(self : RuleBasedCollator) -> Collator? {
  let value = m_rule_based_collator__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__get_collation_element_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getCollationElementIterator", b"(Landroid/icu/text/UCharacterIterator;)Landroid/icu/text/CollationElementIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getCollationElementIterator(android.icu.text.UCharacterIterator)>
pub fn[T : IsUCharacterIterator] RuleBasedCollator::get_collation_element_iterator(
  self : RuleBasedCollator,
  source : T,
) -> CollationElementIterator? {
  let value = m_rule_based_collator__get_collation_element_iterator.invoke_obj_obj(
    self.0,
    source.as_u_character_iterator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CollationElementIterator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__get_collation_element_iterator_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getCollationElementIterator", b"(Ljava/text/CharacterIterator;)Landroid/icu/text/CollationElementIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getCollationElementIterator(java.text.CharacterIterator)>
pub fn[T : @JavaText.IsCharacterIterator] RuleBasedCollator::get_collation_element_iterator_character_iterator(
  self : RuleBasedCollator,
  source : T,
) -> CollationElementIterator? {
  let value = m_rule_based_collator__get_collation_element_iterator_character_iterator.invoke_obj_obj(
    self.0,
    source.as_character_iterator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CollationElementIterator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__get_collation_element_iterator_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getCollationElementIterator", b"(Ljava/lang/String;)Landroid/icu/text/CollationElementIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getCollationElementIterator(java.lang.String)>
pub fn RuleBasedCollator::get_collation_element_iterator_string(
  self : RuleBasedCollator,
  source : String,
) -> CollationElementIterator? {
  let args = m_rule_based_collator__get_collation_element_iterator_string.borrow_args(
    1,
  )
  args.set_string(0, source)
  let value = m_rule_based_collator__get_collation_element_iterator_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_rule_based_collator__get_collation_element_iterator_string.release_args()
  match value {
    None => None
    Some(obj) => Some(CollationElementIterator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__get_collation_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getCollationKey", b"(Ljava/lang/String;)Landroid/icu/text/CollationKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getCollationKey(java.lang.String)>
pub fn RuleBasedCollator::get_collation_key(
  self : RuleBasedCollator,
  source : String,
) -> CollationKey? {
  let args = m_rule_based_collator__get_collation_key.borrow_args(1)
  args.set_string(0, source)
  let value = m_rule_based_collator__get_collation_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_rule_based_collator__get_collation_key.release_args()
  match value {
    None => None
    Some(obj) => Some(CollationKey::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__get_contractions_and_expansions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getContractionsAndExpansions", b"(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getContractionsAndExpansions(android.icu.text.UnicodeSet,%20android.icu.text.UnicodeSet,%20boolean)>
pub fn[T0 : IsUnicodeSet, T1 : IsUnicodeSet] RuleBasedCollator::get_contractions_and_expansions(
  self : RuleBasedCollator,
  contractions : T0,
  expansions : T1,
  add_prefixes : Bool,
) -> Unit raise @JniRuntime.JniError {
  let args = m_rule_based_collator__get_contractions_and_expansions.borrow_args(
    3,
  )
  let held0 = contractions.as_unicode_set().as_jobject()
  args.set_obj(0, held0)
  let held1 = expansions.as_unicode_set().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, add_prefixes)
  m_rule_based_collator__get_contractions_and_expansions.invoke_void(
    self.0,
    args,
  )
  m_rule_based_collator__get_contractions_and_expansions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_rule_based_collator__get_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getRules", b"(Z)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getRules(boolean)>
pub fn RuleBasedCollator::get_rules(
  self : RuleBasedCollator,
  fullrules : Bool,
) -> String? {
  let args = m_rule_based_collator__get_rules.borrow_args(1)
  args.set_bool(0, fullrules)
  let value = m_rule_based_collator__get_rules.invoke_string(self.0, args)
  m_rule_based_collator__get_rules.release_args()
  value
}

///|
let m_rule_based_collator__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#hashCode()>
pub fn RuleBasedCollator::hash_code(self : RuleBasedCollator) -> Int32 {
  let value = m_rule_based_collator__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_rule_based_collator__is_alternate_handling_shifted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isAlternateHandlingShifted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isAlternateHandlingShifted()>
pub fn RuleBasedCollator::is_alternate_handling_shifted(
  self : RuleBasedCollator,
) -> Bool {
  let value = m_rule_based_collator__is_alternate_handling_shifted.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_rule_based_collator__is_case_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isCaseLevel", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isCaseLevel()>
pub fn RuleBasedCollator::is_case_level(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__is_case_level.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__is_french_collation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isFrenchCollation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isFrenchCollation()>
pub fn RuleBasedCollator::is_french_collation(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__is_french_collation.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isFrozen()>
pub fn RuleBasedCollator::is_frozen(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__is_lower_case_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isLowerCaseFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isLowerCaseFirst()>
pub fn RuleBasedCollator::is_lower_case_first(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__is_lower_case_first.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__is_upper_case_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"isUpperCaseFirst", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#isUpperCaseFirst()>
pub fn RuleBasedCollator::is_upper_case_first(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__is_upper_case_first.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__max_variable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getMaxVariable", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getMaxVariable()>
pub fn RuleBasedCollator::max_variable(self : RuleBasedCollator) -> Int32 {
  let value = m_rule_based_collator__max_variable.invoke_i32_0(self.0)
  value
}

///|
let m_rule_based_collator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#RuleBasedCollator(java.lang.String)>
pub fn RuleBasedCollator::new(
  rules : String,
) -> RuleBasedCollator raise @JniRuntime.JniError {
  let args = m_rule_based_collator__new.borrow_args(1)
  args.set_string(0, rules)
  let made = m_rule_based_collator__new.invoke_new(args)
  args.drop_locals()
  m_rule_based_collator__new.release_args()
  match made {
    Some(obj) => RuleBasedCollator::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_rule_based_collator__numeric_collation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getNumericCollation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getNumericCollation()>
pub fn RuleBasedCollator::numeric_collation(self : RuleBasedCollator) -> Bool {
  let value = m_rule_based_collator__numeric_collation.invoke_bool_0(self.0)
  value
}

///|
let m_rule_based_collator__reorder_codes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getReorderCodes", b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getReorderCodes()>
pub fn RuleBasedCollator::reorder_codes(
  self : RuleBasedCollator,
) -> @JniRuntime.JIntArray? {
  let value = m_rule_based_collator__reorder_codes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getRules", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getRules()>
pub fn RuleBasedCollator::rules(self : RuleBasedCollator) -> String? {
  let value = m_rule_based_collator__rules.invoke_string_0(self.0)
  value
}

///|
let m_rule_based_collator__set_alternate_handling_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setAlternateHandlingDefault", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setAlternateHandlingDefault()>
pub fn RuleBasedCollator::set_alternate_handling_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_alternate_handling_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_alternate_handling_shifted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setAlternateHandlingShifted", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setAlternateHandlingShifted(boolean)>
pub fn RuleBasedCollator::set_alternate_handling_shifted(
  self : RuleBasedCollator,
  shifted : Bool,
) -> Unit {
  m_rule_based_collator__set_alternate_handling_shifted.invoke_void_bool(
    self.0,
    shifted,
  )
}

///|
let m_rule_based_collator__set_case_first_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setCaseFirstDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setCaseFirstDefault()>
pub fn RuleBasedCollator::set_case_first_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_case_first_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_case_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setCaseLevel", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setCaseLevel(boolean)>
pub fn RuleBasedCollator::set_case_level(
  self : RuleBasedCollator,
  flag : Bool,
) -> Unit {
  m_rule_based_collator__set_case_level.invoke_void_bool(self.0, flag)
}

///|
let m_rule_based_collator__set_case_level_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setCaseLevelDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setCaseLevelDefault()>
pub fn RuleBasedCollator::set_case_level_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_case_level_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_decomposition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setDecomposition", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setDecomposition(int)>
pub fn RuleBasedCollator::set_decomposition(
  self : RuleBasedCollator,
  decomposition : Int32,
) -> Unit {
  m_rule_based_collator__set_decomposition.invoke_void_i32(
    self.0,
    decomposition,
  )
}

///|
let m_rule_based_collator__set_decomposition_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setDecompositionDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setDecompositionDefault()>
pub fn RuleBasedCollator::set_decomposition_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_decomposition_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_french_collation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setFrenchCollation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setFrenchCollation(boolean)>
pub fn RuleBasedCollator::set_french_collation(
  self : RuleBasedCollator,
  flag : Bool,
) -> Unit {
  m_rule_based_collator__set_french_collation.invoke_void_bool(self.0, flag)
}

///|
let m_rule_based_collator__set_french_collation_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setFrenchCollationDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setFrenchCollationDefault()>
pub fn RuleBasedCollator::set_french_collation_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_french_collation_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_lower_case_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setLowerCaseFirst", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setLowerCaseFirst(boolean)>
pub fn RuleBasedCollator::set_lower_case_first(
  self : RuleBasedCollator,
  lowerfirst : Bool,
) -> Unit {
  m_rule_based_collator__set_lower_case_first.invoke_void_bool(
    self.0,
    lowerfirst,
  )
}

///|
let m_rule_based_collator__set_max_variable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setMaxVariable", b"(I)Landroid/icu/text/RuleBasedCollator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setMaxVariable(int)>
pub fn RuleBasedCollator::set_max_variable(
  self : RuleBasedCollator,
  group : Int32,
) -> RuleBasedCollator? {
  let value = m_rule_based_collator__set_max_variable.invoke_obj_i32(
    self.0,
    group,
  )
  match value {
    None => None
    Some(obj) => Some(RuleBasedCollator::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__set_numeric_collation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setNumericCollation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setNumericCollation(boolean)>
pub fn RuleBasedCollator::set_numeric_collation(
  self : RuleBasedCollator,
  flag : Bool,
) -> Unit {
  m_rule_based_collator__set_numeric_collation.invoke_void_bool(self.0, flag)
}

///|
let m_rule_based_collator__set_numeric_collation_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setNumericCollationDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setNumericCollationDefault()>
pub fn RuleBasedCollator::set_numeric_collation_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_numeric_collation_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_reorder_codes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setReorderCodes", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setReorderCodes(int[])>
pub fn RuleBasedCollator::set_reorder_codes(
  self : RuleBasedCollator,
  order : @JniRuntime.JIntArray,
) -> Unit {
  m_rule_based_collator__set_reorder_codes.invoke_void_obj(
    self.0,
    order.as_jobject(),
  )
}

///|
let m_rule_based_collator__set_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setStrength", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setStrength(int)>
pub fn RuleBasedCollator::set_strength(
  self : RuleBasedCollator,
  new_strength : Int32,
) -> Unit {
  m_rule_based_collator__set_strength.invoke_void_i32(self.0, new_strength)
}

///|
let m_rule_based_collator__set_strength_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setStrengthDefault", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setStrengthDefault()>
pub fn RuleBasedCollator::set_strength_default(
  self : RuleBasedCollator,
) -> Unit {
  m_rule_based_collator__set_strength_default.invoke_void_0(self.0)
}

///|
let m_rule_based_collator__set_upper_case_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"setUpperCaseFirst", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#setUpperCaseFirst(boolean)>
pub fn RuleBasedCollator::set_upper_case_first(
  self : RuleBasedCollator,
  upperfirst : Bool,
) -> Unit {
  m_rule_based_collator__set_upper_case_first.invoke_void_bool(
    self.0,
    upperfirst,
  )
}

///|
let m_rule_based_collator__strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getStrength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getStrength()>
pub fn RuleBasedCollator::strength(self : RuleBasedCollator) -> Int32 {
  let value = m_rule_based_collator__strength.invoke_i32_0(self.0)
  value
}

///|
let m_rule_based_collator__tailored_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getTailoredSet", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getTailoredSet()>
pub fn RuleBasedCollator::tailored_set(self : RuleBasedCollator) -> UnicodeSet? {
  let value = m_rule_based_collator__tailored_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__uca_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getUCAVersion", b"()Landroid/icu/util/VersionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getUCAVersion()>
pub fn RuleBasedCollator::uca_version(
  self : RuleBasedCollator,
) -> @AndroidIcuUtil.VersionInfo? {
  let value = m_rule_based_collator__uca_version.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.VersionInfo::from_jobject(obj))
  }
}

///|
let m_rule_based_collator__variable_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getVariableTop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getVariableTop()>
pub fn RuleBasedCollator::variable_top(self : RuleBasedCollator) -> Int32 {
  let value = m_rule_based_collator__variable_top.invoke_i32_0(self.0)
  value
}

///|
let m_rule_based_collator__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RuleBasedCollator", b"getVersion", b"()Landroid/icu/util/VersionInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RuleBasedCollator#getVersion()>
pub fn RuleBasedCollator::version(
  self : RuleBasedCollator,
) -> @AndroidIcuUtil.VersionInfo? {
  let value = m_rule_based_collator__version.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.VersionInfo::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RuleBasedCollator::cast(
  obj : T,
) -> RuleBasedCollator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#equals(java.lang.String,%20java.lang.String)>
pub fn RuleBasedCollator::equals_string_string(
  self : RuleBasedCollator,
  source : String,
  target : String,
) -> Bool {
  self.as_collator().equals_string_string(source, target)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/Collator#compare(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] RuleBasedCollator::compare(
  self : RuleBasedCollator,
  source : T0,
  target : T1,
) -> Int32 {
  self.as_collator().compare(source, target)
}

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn RuleBasedCollator::reversed(
  self : RuleBasedCollator,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.reversed()
}

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T : @JavaUtil.IsComparator] RuleBasedCollator::then_comparing(
  self : RuleBasedCollator,
  other : T,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing(other)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] RuleBasedCollator::then_comparing_function_comparator(
  self : RuleBasedCollator,
  key_extractor : T0,
  key_comparator : T1,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] RuleBasedCollator::then_comparing_function(
  self : RuleBasedCollator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T : @JavaUtilFunction.IsToIntFunction] RuleBasedCollator::then_comparing_int(
  self : RuleBasedCollator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_int(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T : @JavaUtilFunction.IsToLongFunction] RuleBasedCollator::then_comparing_long(
  self : RuleBasedCollator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_long(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsToDoubleFunction] RuleBasedCollator::then_comparing_double(
  self : RuleBasedCollator,
  key_extractor : T,
) -> @JavaUtil.Comparator[@JniRuntime.JObject]? {
  let super_ : @JavaUtil.Comparator[@JniRuntime.JObject] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}
