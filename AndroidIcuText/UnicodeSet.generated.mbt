///|
/// signature: Landroid/icu/text/UnicodeFilter;Ljava/lang/Iterable<Ljava/lang/String;>;Ljava/lang/Comparable<Landroid/icu/text/UnicodeSet;>;Landroid/icu/util/Freezable<Landroid/icu/text/UnicodeSet;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet>
/// java: android.icu.text.UnicodeSet
pub struct UnicodeSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet with fn from_jobject(obj) {
  UnicodeSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSet")
}

///|
pub impl Eq for UnicodeSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSet with Eq::{equal, not_equal}

///|
pub extend UnicodeSet with Hash::{hash_combine, hash}

///|
pub extend UnicodeSet with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSet with fn to_repr(self) {
  @debug.Repr::opaque_("UnicodeSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UnicodeSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSet {
  fn as_unicode_set(Self) -> UnicodeSet
}

///|
pub impl IsUnicodeSet for UnicodeSet with fn as_unicode_set(self) {
  self
}

///|
pub extend UnicodeSet with IsUnicodeSet::{as_unicode_set}

///|
pub impl IsUnicodeFilter for UnicodeSet with fn as_unicode_filter(self) {
  UnicodeFilter::from_jobject(self.0)
}

///|
pub extend UnicodeSet with IsUnicodeFilter::{as_unicode_filter}

///|
pub impl IsUnicodeMatcher for UnicodeSet with fn as_unicode_matcher(self) {
  UnicodeMatcher::from_jobject(self.0)
}

///|
pub extend UnicodeSet with IsUnicodeMatcher::{as_unicode_matcher}

///|
pub impl @AndroidIcuUtil.IsFreezable for UnicodeSet with fn as_freezable(self) {
  @AndroidIcuUtil.Freezable::from_jobject(self.0)
}

///|
pub extend UnicodeSet with @AndroidIcuUtil.IsFreezable::{as_freezable}

///|
pub impl @JavaLang.IsCloneable for UnicodeSet with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend UnicodeSet with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsComparable for UnicodeSet with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UnicodeSet with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsIterable for UnicodeSet with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend UnicodeSet with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for UnicodeSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSet with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#ADD_CASE_MAPPINGS>
pub const UnicodeSet_ADD_CASE_MAPPINGS : Int32 = 4

///|
let f_unicode_set__all_code_points : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet", b"ALL_CODE_POINTS", b"Landroid/icu/text/UnicodeSet;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#ALL_CODE_POINTS>
pub fn UnicodeSet::get_all_code_points() -> UnicodeSet? {
  match f_unicode_set__all_code_points.get_static_obj() {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#CASE>
pub const UnicodeSet_CASE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#CASE_INSENSITIVE>
pub const UnicodeSet_CASE_INSENSITIVE : Int32 = 2

///|
let f_unicode_set__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet", b"EMPTY", b"Landroid/icu/text/UnicodeSet;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#EMPTY>
pub fn UnicodeSet::get_empty() -> UnicodeSet? {
  match f_unicode_set__empty.get_static_obj() {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#IGNORE_SPACE>
pub const UnicodeSet_IGNORE_SPACE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#MAX_VALUE>
pub const UnicodeSet_MAX_VALUE : Int32 = 1114111

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#MIN_VALUE>
pub const UnicodeSet_MIN_VALUE : Int32 = 0

///|
let m_unicode_set__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"add", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#add(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::add(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__add.invoke_obj_obj(self.0, s.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAll", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAll(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::add_all(
  self : UnicodeSet,
  c : T,
) -> UnicodeSet? {
  let value = m_unicode_set__add_all.invoke_obj_obj(
    self.0,
    c.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all_array_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAll", b"([Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>([TT;)Landroid/icu/text/UnicodeSet;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAll(java.lang.CharSequence[])>
pub fn UnicodeSet::add_all_array_char_sequence(
  self : UnicodeSet,
  collection : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> UnicodeSet? {
  let value = m_unicode_set__add_all_array_char_sequence.invoke_obj_obj(
    self.0,
    collection.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAll", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAll(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::add_all_char_sequence(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__add_all_char_sequence.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAll", b"(II)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAll(int,%20int)>
pub fn UnicodeSet::add_all_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__add_all_int_int.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAll", b"(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// signature: (Ljava/lang/Iterable<*>;)Landroid/icu/text/UnicodeSet;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAll(java.lang.Iterable)>
pub fn[T : @JavaLang.IsIterable] UnicodeSet::add_all_iterable(
  self : UnicodeSet,
  source : T,
) -> UnicodeSet? {
  let value = m_unicode_set__add_all_iterable.invoke_obj_obj(
    self.0,
    source.as_iterable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_all_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addAllTo", b"(Ljava/util/Collection;)Ljava/util/Collection;",
  false,
)

///|
/// signature: <T::Ljava/util/Collection<Ljava/lang/String;>;>(TT;)TT;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addAllTo(java.util.Collection)>
pub fn[T : @JniRuntime.JavaObject] UnicodeSet::add_all_to(
  self : UnicodeSet,
  target : T,
) -> T? {
  let value = m_unicode_set__add_all_to.invoke_obj_obj(
    self.0,
    target.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"add", b"(I)Landroid/icu/text/UnicodeSet;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#add(int)>
pub fn UnicodeSet::add_int(self : UnicodeSet, c : Int32) -> UnicodeSet? {
  let value = m_unicode_set__add_int.invoke_obj_i32(self.0, c)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"add", b"(II)Landroid/icu/text/UnicodeSet;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#add(int,%20int)>
pub fn UnicodeSet::add_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__add_int_int.invoke_obj_i32_i32(self.0, start, end)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"add", b"(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// signature: (Ljava/lang/Iterable<*>;)Landroid/icu/text/UnicodeSet;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#add(java.lang.Iterable)>
pub fn[T : @JavaLang.IsIterable] UnicodeSet::add_iterable(
  self : UnicodeSet,
  source : T,
) -> UnicodeSet? {
  let value = m_unicode_set__add_iterable.invoke_obj_obj(
    self.0,
    source.as_iterable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__add_match_set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"addMatchSetTo", b"(Landroid/icu/text/UnicodeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#addMatchSetTo(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::add_match_set_to(
  self : UnicodeSet,
  to_union_to : T,
) -> Unit {
  m_unicode_set__add_match_set_to.invoke_void_obj(
    self.0,
    to_union_to.as_unicode_set().as_jobject(),
  )
}

///|
let m_unicode_set__apply_int_property_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyIntPropertyValue", b"(II)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyIntPropertyValue(int,%20int)>
pub fn UnicodeSet::apply_int_property_value(
  self : UnicodeSet,
  prop : Int32,
  value : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__apply_int_property_value.invoke_obj_i32_i32(
    self.0,
    prop,
    value,
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyPattern", b"(Ljava/lang/String;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyPattern(java.lang.String)>
pub fn UnicodeSet::apply_pattern(
  self : UnicodeSet,
  pattern : String,
) -> UnicodeSet? {
  let args = m_unicode_set__apply_pattern.borrow_args(1)
  args.set_string(0, pattern)
  let value = m_unicode_set__apply_pattern.invoke_obj(self.0, args)
  args.drop_locals()
  m_unicode_set__apply_pattern.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__apply_pattern_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyPattern", b"(Ljava/lang/String;Z)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyPattern(java.lang.String,%20boolean)>
pub fn UnicodeSet::apply_pattern_bool(
  self : UnicodeSet,
  pattern : String,
  ignore_whitespace : Bool,
) -> UnicodeSet? {
  let args = m_unicode_set__apply_pattern_bool.borrow_args(2)
  args.set_string(0, pattern)
  args.set_bool(1, ignore_whitespace)
  let value = m_unicode_set__apply_pattern_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_unicode_set__apply_pattern_bool.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__apply_pattern_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyPattern", b"(Ljava/lang/String;I)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyPattern(java.lang.String,%20int)>
pub fn UnicodeSet::apply_pattern_int(
  self : UnicodeSet,
  pattern : String,
  options : Int32,
) -> UnicodeSet? {
  let args = m_unicode_set__apply_pattern_int.borrow_args(2)
  args.set_string(0, pattern)
  args.set_i32(1, options)
  let value = m_unicode_set__apply_pattern_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_unicode_set__apply_pattern_int.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__apply_property_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyPropertyAlias", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyPropertyAlias(java.lang.String,%20java.lang.String)>
pub fn UnicodeSet::apply_property_alias(
  self : UnicodeSet,
  property_alias : String,
  value_alias : String,
) -> UnicodeSet? {
  let args = m_unicode_set__apply_property_alias.borrow_args(2)
  args.set_string(0, property_alias)
  args.set_string(1, value_alias)
  let value = m_unicode_set__apply_property_alias.invoke_obj(self.0, args)
  args.drop_locals()
  m_unicode_set__apply_property_alias.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__apply_property_alias_symbol_table : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"applyPropertyAlias", b"(Ljava/lang/String;Ljava/lang/String;Landroid/icu/text/SymbolTable;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#applyPropertyAlias(java.lang.String,%20java.lang.String,%20android.icu.text.SymbolTable)>
pub fn[T : IsSymbolTable] UnicodeSet::apply_property_alias_symbol_table(
  self : UnicodeSet,
  property_alias : String,
  value_alias : String,
  symbols : T,
) -> UnicodeSet? {
  let args = m_unicode_set__apply_property_alias_symbol_table.borrow_args(3)
  args.set_string(0, property_alias)
  args.set_string(1, value_alias)
  let held2 = symbols.as_symbol_table().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set__apply_property_alias_symbol_table.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_unicode_set__apply_property_alias_symbol_table.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"charAt", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#charAt(int)>
pub fn UnicodeSet::char_at(self : UnicodeSet, index : Int32) -> Int32 {
  let value = m_unicode_set__char_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_unicode_set__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"clear", b"()Landroid/icu/text/UnicodeSet;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#clear()>
pub fn UnicodeSet::clear(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__clear.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#clone()>
pub fn UnicodeSet::clone(self : UnicodeSet) -> @JavaLang.Object? {
  let value = m_unicode_set__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_unicode_set__clone_as_thawed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"cloneAsThawed", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#cloneAsThawed()>
pub fn UnicodeSet::clone_as_thawed(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__clone_as_thawed.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__close_over : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"closeOver", b"(I)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#closeOver(int)>
pub fn UnicodeSet::close_over(
  self : UnicodeSet,
  attribute : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__close_over.invoke_obj_i32(self.0, attribute)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__compact : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"compact", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#compact()>
pub fn UnicodeSet::compact(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__compact.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"compareTo", b"(Landroid/icu/text/UnicodeSet;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#compareTo(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::compare_to(
  self : UnicodeSet,
  o : T,
) -> Int32 {
  let value = m_unicode_set__compare_to.invoke_i32_obj(
    self.0,
    o.as_unicode_set().as_jobject(),
  )
  value
}

///|
let m_unicode_set__compare_to_comparison_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"compareTo", b"(Landroid/icu/text/UnicodeSet;Landroid/icu/text/UnicodeSet$ComparisonStyle;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#compareTo(android.icu.text.UnicodeSet,%20android.icu.text.UnicodeSet.ComparisonStyle)>
pub fn[T0 : IsUnicodeSet, T1 : IsUnicodeSet_ComparisonStyle] UnicodeSet::compare_to_comparison_style(
  self : UnicodeSet,
  o : T0,
  style : T1,
) -> Int32 {
  let args = m_unicode_set__compare_to_comparison_style.borrow_args(2)
  let held0 = o.as_unicode_set().as_jobject()
  args.set_obj(0, held0)
  let held1 = style.as_unicode_set_comparison_style().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set__compare_to_comparison_style.invoke_i32(
    self.0,
    args,
  )
  m_unicode_set__compare_to_comparison_style.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_unicode_set__compare_to_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"compareTo", b"(Ljava/lang/Iterable;)I", false,
)

///|
/// signature: (Ljava/lang/Iterable<Ljava/lang/String;>;)I
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#compareTo(java.lang.Iterable)>
pub fn[T : @JavaLang.IsIterable] UnicodeSet::compare_to_iterable(
  self : UnicodeSet,
  other : T,
) -> Int32 {
  let value = m_unicode_set__compare_to_iterable.invoke_i32_obj(
    self.0,
    other.as_iterable().as_jobject(),
  )
  value
}

///|
let m_unicode_set__complement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complement", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complement()>
pub fn UnicodeSet::complement(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__complement.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__complement_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complementAll", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complementAll(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::complement_all(
  self : UnicodeSet,
  c : T,
) -> UnicodeSet? {
  let value = m_unicode_set__complement_all.invoke_obj_obj(
    self.0,
    c.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__complement_all_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complementAll", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complementAll(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::complement_all_char_sequence(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__complement_all_char_sequence.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__complement_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complement", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complement(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::complement_char_sequence(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__complement_char_sequence.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__complement_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complement", b"(I)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complement(int)>
pub fn UnicodeSet::complement_int(self : UnicodeSet, c : Int32) -> UnicodeSet? {
  let value = m_unicode_set__complement_int.invoke_obj_i32(self.0, c)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__complement_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"complement", b"(II)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#complement(int,%20int)>
pub fn UnicodeSet::complement_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__complement_int_int.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"contains", b"(Ljava/lang/CharSequence;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#contains(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::contains(
  self : UnicodeSet,
  s : T,
) -> Bool {
  let value = m_unicode_set__contains.invoke_bool_obj(
    self.0,
    s.to_char_sequence(),
  )
  value
}

///|
let m_unicode_set__contains_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsAll", b"(Landroid/icu/text/UnicodeSet;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsAll(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::contains_all(
  self : UnicodeSet,
  b : T,
) -> Bool {
  let value = m_unicode_set__contains_all.invoke_bool_obj(
    self.0,
    b.as_unicode_set().as_jobject(),
  )
  value
}

///|
let m_unicode_set__contains_all_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsAll", b"(Ljava/lang/Iterable;)Z", false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>(Ljava/lang/Iterable<TT;>;)Z
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsAll(java.lang.Iterable)>
pub fn[W : @JavaLang.IsIterable] UnicodeSet::contains_all_iterable(
  self : UnicodeSet,
  collection : W,
) -> Bool {
  let value = m_unicode_set__contains_all_iterable.invoke_bool_obj(
    self.0,
    collection.as_iterable().as_jobject(),
  )
  value
}

///|
let m_unicode_set__contains_all_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsAll", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsAll(java.lang.String)>
pub fn UnicodeSet::contains_all_string(self : UnicodeSet, s : String) -> Bool {
  let args = m_unicode_set__contains_all_string.borrow_args(1)
  args.set_string(0, s)
  let value = m_unicode_set__contains_all_string.invoke_bool(self.0, args)
  args.drop_locals()
  m_unicode_set__contains_all_string.release_args()
  value
}

///|
let m_unicode_set__contains_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"contains", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#contains(int)>
pub fn UnicodeSet::contains_int(self : UnicodeSet, c : Int32) -> Bool {
  let value = m_unicode_set__contains_int.invoke_bool_i32(self.0, c)
  value
}

///|
let m_unicode_set__contains_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"contains", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#contains(int,%20int)>
pub fn UnicodeSet::contains_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_unicode_set__contains_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_unicode_set__contains_int_int.invoke_bool(self.0, args)
  m_unicode_set__contains_int_int.release_args()
  value
}

///|
let m_unicode_set__contains_none : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsNone", b"(Landroid/icu/text/UnicodeSet;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsNone(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::contains_none(
  self : UnicodeSet,
  b : T,
) -> Bool {
  let value = m_unicode_set__contains_none.invoke_bool_obj(
    self.0,
    b.as_unicode_set().as_jobject(),
  )
  value
}

///|
let m_unicode_set__contains_none_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsNone", b"(Ljava/lang/CharSequence;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsNone(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::contains_none_char_sequence(
  self : UnicodeSet,
  s : T,
) -> Bool {
  let value = m_unicode_set__contains_none_char_sequence.invoke_bool_obj(
    self.0,
    s.to_char_sequence(),
  )
  value
}

///|
let m_unicode_set__contains_none_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsNone", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsNone(int,%20int)>
pub fn UnicodeSet::contains_none_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_unicode_set__contains_none_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_unicode_set__contains_none_int_int.invoke_bool(self.0, args)
  m_unicode_set__contains_none_int_int.release_args()
  value
}

///|
let m_unicode_set__contains_none_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsNone", b"(Ljava/lang/Iterable;)Z", false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>(Ljava/lang/Iterable<TT;>;)Z
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsNone(java.lang.Iterable)>
pub fn[W : @JavaLang.IsIterable] UnicodeSet::contains_none_iterable(
  self : UnicodeSet,
  collection : W,
) -> Bool {
  let value = m_unicode_set__contains_none_iterable.invoke_bool_obj(
    self.0,
    collection.as_iterable().as_jobject(),
  )
  value
}

///|
let m_unicode_set__contains_some : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsSome", b"(Landroid/icu/text/UnicodeSet;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsSome(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::contains_some(
  self : UnicodeSet,
  s : T,
) -> Bool {
  let value = m_unicode_set__contains_some.invoke_bool_obj(
    self.0,
    s.as_unicode_set().as_jobject(),
  )
  value
}

///|
let m_unicode_set__contains_some_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsSome", b"(Ljava/lang/CharSequence;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsSome(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::contains_some_char_sequence(
  self : UnicodeSet,
  s : T,
) -> Bool {
  let value = m_unicode_set__contains_some_char_sequence.invoke_bool_obj(
    self.0,
    s.to_char_sequence(),
  )
  value
}

///|
let m_unicode_set__contains_some_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsSome", b"(II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsSome(int,%20int)>
pub fn UnicodeSet::contains_some_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> Bool {
  let args = m_unicode_set__contains_some_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_unicode_set__contains_some_int_int.invoke_bool(self.0, args)
  m_unicode_set__contains_some_int_int.release_args()
  value
}

///|
let m_unicode_set__contains_some_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"containsSome", b"(Ljava/lang/Iterable;)Z", false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>(Ljava/lang/Iterable<TT;>;)Z
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#containsSome(java.lang.Iterable)>
pub fn[W : @JavaLang.IsIterable] UnicodeSet::contains_some_iterable(
  self : UnicodeSet,
  collection : W,
) -> Bool {
  let value = m_unicode_set__contains_some_iterable.invoke_bool_obj(
    self.0,
    collection.as_iterable().as_jobject(),
  )
  value
}

///|
let m_unicode_set__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSet::equals(
  self : UnicodeSet,
  o : T,
) -> Bool {
  let value = m_unicode_set__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_unicode_set__freeze : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"freeze", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#freeze()>
pub fn UnicodeSet::freeze(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__freeze.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"from", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#from(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::from(s : T) -> UnicodeSet? {
  let value = m_unicode_set__from.invoke_static_obj_obj(s.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__from_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"fromAll", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#fromAll(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::from_all(s : T) -> UnicodeSet? {
  let value = m_unicode_set__from_all.invoke_static_obj_obj(
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__generate_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"_generatePattern", b"(Ljava/lang/StringBuffer;Z)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#_generatePattern(java.lang.StringBuffer,%20boolean)>
pub fn[T : @JavaLang.IsStringBuffer] UnicodeSet::generate_pattern(
  self : UnicodeSet,
  result : T,
  escape_unprintable : Bool,
) -> @JavaLang.StringBuffer? {
  let args = m_unicode_set__generate_pattern.borrow_args(2)
  let held0 = result.as_string_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, escape_unprintable)
  let value = m_unicode_set__generate_pattern.invoke_obj(self.0, args)
  m_unicode_set__generate_pattern.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_unicode_set__generate_pattern_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"_generatePattern", b"(Ljava/lang/StringBuffer;ZZ)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#_generatePattern(java.lang.StringBuffer,%20boolean,%20boolean)>
pub fn[T : @JavaLang.IsStringBuffer] UnicodeSet::generate_pattern_bool(
  self : UnicodeSet,
  result : T,
  escape_unprintable : Bool,
  include_strings : Bool,
) -> @JavaLang.StringBuffer? {
  let args = m_unicode_set__generate_pattern_bool.borrow_args(3)
  let held0 = result.as_string_buffer().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, escape_unprintable)
  args.set_bool(2, include_strings)
  let value = m_unicode_set__generate_pattern_bool.invoke_obj(self.0, args)
  m_unicode_set__generate_pattern_bool.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_unicode_set__get_range_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"getRangeEnd", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#getRangeEnd(int)>
pub fn UnicodeSet::get_range_end(self : UnicodeSet, index : Int32) -> Int32 {
  let value = m_unicode_set__get_range_end.invoke_i32_i32(self.0, index)
  value
}

///|
let m_unicode_set__get_range_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"getRangeStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#getRangeStart(int)>
pub fn UnicodeSet::get_range_start(self : UnicodeSet, index : Int32) -> Int32 {
  let value = m_unicode_set__get_range_start.invoke_i32_i32(self.0, index)
  value
}

///|
let m_unicode_set__has_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"hasStrings", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#hasStrings()>
pub fn UnicodeSet::has_strings(
  self : UnicodeSet,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_unicode_set__has_strings.invoke_bool_0(self.0)
  value
}

///|
pub fn UnicodeSet::has_strings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_unicode_set__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#hashCode()>
pub fn UnicodeSet::hash_code(self : UnicodeSet) -> Int32 {
  let value = m_unicode_set__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_unicode_set__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"indexOf", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#indexOf(int)>
pub fn UnicodeSet::index_of(self : UnicodeSet, c : Int32) -> Int32 {
  let value = m_unicode_set__index_of.invoke_i32_i32(self.0, c)
  value
}

///|
let m_unicode_set__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#isEmpty()>
pub fn UnicodeSet::is_empty(self : UnicodeSet) -> Bool {
  let value = m_unicode_set__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_unicode_set__is_frozen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"isFrozen", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#isFrozen()>
pub fn UnicodeSet::is_frozen(self : UnicodeSet) -> Bool {
  let value = m_unicode_set__is_frozen.invoke_bool_0(self.0)
  value
}

///|
let m_unicode_set__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#iterator()>
pub fn UnicodeSet::iterator(
  self : UnicodeSet,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_unicode_set__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_unicode_set__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"matches", b"(Landroid/icu/text/Replaceable;[IIZ)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#matches(android.icu.text.Replaceable,%20int[],%20int,%20boolean)>
pub fn[T : IsReplaceable] UnicodeSet::matches(
  self : UnicodeSet,
  text : T,
  offset : @JniRuntime.JIntArray,
  limit : Int32,
  incremental : Bool,
) -> Int32 {
  let args = m_unicode_set__matches.borrow_args(4)
  let held0 = text.as_replaceable().as_jobject()
  args.set_obj(0, held0)
  let held1 = offset.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, limit)
  args.set_bool(3, incremental)
  let value = m_unicode_set__matches.invoke_i32(self.0, args)
  m_unicode_set__matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_unicode_set__matches_index_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"matchesIndexValue", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#matchesIndexValue(int)>
pub fn UnicodeSet::matches_index_value(self : UnicodeSet, v : Int32) -> Bool {
  let value = m_unicode_set__matches_index_value.invoke_bool_i32(self.0, v)
  value
}

///|
let m_unicode_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet()>
pub fn UnicodeSet::new() -> UnicodeSet {
  let made = m_unicode_set__new.invoke_new_0()
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(int[])>
pub fn UnicodeSet::new_array_int(pairs : @JniRuntime.JIntArray) -> UnicodeSet {
  let made = m_unicode_set__new_array_int.invoke_new_obj(pairs.as_jobject())
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(int,%20int)>
pub fn UnicodeSet::new_int_int(start : Int32, end : Int32) -> UnicodeSet {
  let args = m_unicode_set__new_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let made = m_unicode_set__new_int_int.invoke_new(args)
  m_unicode_set__new_int_int.release_args()
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(java.lang.String)>
pub fn UnicodeSet::new_string(pattern : String) -> UnicodeSet {
  let args = m_unicode_set__new_string.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_unicode_set__new_string.invoke_new(args)
  args.drop_locals()
  m_unicode_set__new_string.release_args()
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Ljava/lang/String;Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(java.lang.String,%20boolean)>
pub fn UnicodeSet::new_string_bool(
  pattern : String,
  ignore_whitespace : Bool,
) -> UnicodeSet {
  let args = m_unicode_set__new_string_bool.borrow_args(2)
  args.set_string(0, pattern)
  args.set_bool(1, ignore_whitespace)
  let made = m_unicode_set__new_string_bool.invoke_new(args)
  args.drop_locals()
  m_unicode_set__new_string_bool.release_args()
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(java.lang.String,%20int)>
pub fn UnicodeSet::new_string_int(
  pattern : String,
  options : Int32,
) -> UnicodeSet {
  let args = m_unicode_set__new_string_int.borrow_args(2)
  args.set_string(0, pattern)
  args.set_i32(1, options)
  let made = m_unicode_set__new_string_int.invoke_new(args)
  args.drop_locals()
  m_unicode_set__new_string_int.release_args()
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_string_parse_position_symbol_table : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(java.lang.String,%20java.text.ParsePosition,%20android.icu.text.SymbolTable)>
pub fn[T1 : @JavaText.IsParsePosition, T2 : IsSymbolTable] UnicodeSet::new_string_parse_position_symbol_table(
  pattern : String,
  pos : T1,
  symbols : T2,
) -> UnicodeSet {
  let args = m_unicode_set__new_string_parse_position_symbol_table.borrow_args(
    3,
  )
  args.set_string(0, pattern)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let held2 = symbols.as_symbol_table().as_jobject()
  args.set_obj(2, held2)
  let made = m_unicode_set__new_string_parse_position_symbol_table.invoke_new(
    args,
  )
  args.drop_locals()
  m_unicode_set__new_string_parse_position_symbol_table.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_string_parse_position_symbol_table_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Ljava/lang/String;Ljava/text/ParsePosition;Landroid/icu/text/SymbolTable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(java.lang.String,%20java.text.ParsePosition,%20android.icu.text.SymbolTable,%20int)>
pub fn[T1 : @JavaText.IsParsePosition, T2 : IsSymbolTable] UnicodeSet::new_string_parse_position_symbol_table_int(
  pattern : String,
  pos : T1,
  symbols : T2,
  options : Int32,
) -> UnicodeSet {
  let args = m_unicode_set__new_string_parse_position_symbol_table_int.borrow_args(
    4,
  )
  args.set_string(0, pattern)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let held2 = symbols.as_symbol_table().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, options)
  let made = m_unicode_set__new_string_parse_position_symbol_table_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_unicode_set__new_string_parse_position_symbol_table_int.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__new_unicode_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"<init>", b"(Landroid/icu/text/UnicodeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#UnicodeSet(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::new_unicode_set(other : T) -> UnicodeSet {
  let made = m_unicode_set__new_unicode_set.invoke_new_obj(
    other.as_unicode_set().as_jobject(),
  )
  match made {
    Some(obj) => UnicodeSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set__range_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"getRangeCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#getRangeCount()>
pub fn UnicodeSet::range_count(self : UnicodeSet) -> Int32 {
  let value = m_unicode_set__range_count.invoke_i32_0(self.0)
  value
}

///|
let m_unicode_set__ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"ranges", b"()Ljava/lang/Iterable;", false,
)

///|
/// signature: ()Ljava/lang/Iterable<Landroid/icu/text/UnicodeSet$EntryRange;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#ranges()>
pub fn UnicodeSet::ranges(
  self : UnicodeSet,
) -> @JavaLang.Iterable[UnicodeSet_EntryRange]? {
  let value = m_unicode_set__ranges.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Iterable::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"remove", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#remove(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::remove(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__remove.invoke_obj_obj(self.0, s.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"removeAll", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#removeAll(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::remove_all(
  self : UnicodeSet,
  c : T,
) -> UnicodeSet? {
  let value = m_unicode_set__remove_all.invoke_obj_obj(
    self.0,
    c.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_all_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"removeAll", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#removeAll(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::remove_all_char_sequence(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__remove_all_char_sequence.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_all_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"removeAll", b"(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>(Ljava/lang/Iterable<TT;>;)Landroid/icu/text/UnicodeSet;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#removeAll(java.lang.Iterable)>
pub fn[W : @JavaLang.IsIterable] UnicodeSet::remove_all_iterable(
  self : UnicodeSet,
  collection : W,
) -> UnicodeSet? {
  let value = m_unicode_set__remove_all_iterable.invoke_obj_obj(
    self.0,
    collection.as_iterable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_all_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"removeAllStrings", b"()Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#removeAllStrings()>
pub fn UnicodeSet::remove_all_strings(self : UnicodeSet) -> UnicodeSet? {
  let value = m_unicode_set__remove_all_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"remove", b"(I)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#remove(int)>
pub fn UnicodeSet::remove_int(self : UnicodeSet, c : Int32) -> UnicodeSet? {
  let value = m_unicode_set__remove_int.invoke_obj_i32(self.0, c)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__remove_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"remove", b"(II)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#remove(int,%20int)>
pub fn UnicodeSet::remove_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__remove_int_int.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retain", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retain(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::retain(
  self : UnicodeSet,
  cs : T,
) -> UnicodeSet? {
  let value = m_unicode_set__retain.invoke_obj_obj(
    self.0,
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retainAll", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retainAll(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::retain_all(
  self : UnicodeSet,
  c : T,
) -> UnicodeSet? {
  let value = m_unicode_set__retain_all.invoke_obj_obj(
    self.0,
    c.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain_all_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retainAll", b"(Ljava/lang/CharSequence;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retainAll(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] UnicodeSet::retain_all_char_sequence(
  self : UnicodeSet,
  s : T,
) -> UnicodeSet? {
  let value = m_unicode_set__retain_all_char_sequence.invoke_obj_obj(
    self.0,
    s.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain_all_iterable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retainAll", b"(Ljava/lang/Iterable;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// signature: <T::Ljava/lang/CharSequence;>(Ljava/lang/Iterable<TT;>;)Landroid/icu/text/UnicodeSet;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retainAll(java.lang.Iterable)>
pub fn[W : @JavaLang.IsIterable] UnicodeSet::retain_all_iterable(
  self : UnicodeSet,
  collection : W,
) -> UnicodeSet? {
  let value = m_unicode_set__retain_all_iterable.invoke_obj_obj(
    self.0,
    collection.as_iterable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retain", b"(I)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retain(int)>
pub fn UnicodeSet::retain_int(self : UnicodeSet, c : Int32) -> UnicodeSet? {
  let value = m_unicode_set__retain_int.invoke_obj_i32(self.0, c)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__retain_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"retain", b"(II)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#retain(int,%20int)>
pub fn UnicodeSet::retain_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__retain_int_int.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"set", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/UnicodeSet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#set(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSet::set(
  self : UnicodeSet,
  other : T,
) -> UnicodeSet? {
  let value = m_unicode_set__set.invoke_obj_obj(
    self.0,
    other.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"set", b"(II)Landroid/icu/text/UnicodeSet;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#set(int,%20int)>
pub fn UnicodeSet::set_int_int(
  self : UnicodeSet,
  start : Int32,
  end : Int32,
) -> UnicodeSet? {
  let value = m_unicode_set__set_int_int.invoke_obj_i32_i32(self.0, start, end)
  match value {
    None => None
    Some(obj) => Some(UnicodeSet::from_jobject(obj))
  }
}

///|
let m_unicode_set__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#size()>
pub fn UnicodeSet::size(self : UnicodeSet) -> Int32 {
  let value = m_unicode_set__size.invoke_i32_0(self.0)
  value
}

///|
let m_unicode_set__span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"span", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#span(java.lang.CharSequence,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSet_SpanCondition] UnicodeSet::span(
  self : UnicodeSet,
  s : T0,
  span_condition : T1,
) -> Int32 {
  let args = m_unicode_set__span.borrow_args(2)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set__span.invoke_i32(self.0, args)
  m_unicode_set__span.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_unicode_set__span_back : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"spanBack", b"(Ljava/lang/CharSequence;Landroid/icu/text/UnicodeSet$SpanCondition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#spanBack(java.lang.CharSequence,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsUnicodeSet_SpanCondition] UnicodeSet::span_back(
  self : UnicodeSet,
  s : T0,
  span_condition : T1,
) -> Int32 {
  let args = m_unicode_set__span_back.borrow_args(2)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(1, held1)
  let value = m_unicode_set__span_back.invoke_i32(self.0, args)
  m_unicode_set__span_back.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_unicode_set__span_back_int_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"spanBack", b"(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#spanBack(java.lang.CharSequence,%20int,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsUnicodeSet_SpanCondition] UnicodeSet::span_back_int_span_condition(
  self : UnicodeSet,
  s : T0,
  from_index : Int32,
  span_condition : T2,
) -> Int32 {
  let args = m_unicode_set__span_back_int_span_condition.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  let held2 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set__span_back_int_span_condition.invoke_i32(
    self.0,
    args,
  )
  m_unicode_set__span_back_int_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_unicode_set__span_int_span_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"span", b"(Ljava/lang/CharSequence;ILandroid/icu/text/UnicodeSet$SpanCondition;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#span(java.lang.CharSequence,%20int,%20android.icu.text.UnicodeSet.SpanCondition)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : IsUnicodeSet_SpanCondition] UnicodeSet::span_int_span_condition(
  self : UnicodeSet,
  s : T0,
  start : Int32,
  span_condition : T2,
) -> Int32 {
  let args = m_unicode_set__span_int_span_condition.borrow_args(3)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  let held2 = span_condition.as_unicode_set_span_condition().as_jobject()
  args.set_obj(2, held2)
  let value = m_unicode_set__span_int_span_condition.invoke_i32(self.0, args)
  m_unicode_set__span_int_span_condition.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_unicode_set__strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"strings", b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#strings()>
pub fn UnicodeSet::strings(
  self : UnicodeSet,
) -> @JavaUtil.Collection[@JavaLang.JString]? {
  let value = m_unicode_set__strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Collection::from_jobject(obj))
  }
}

///|
let m_unicode_set__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"toPattern", b"(Z)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#toPattern(boolean)>
pub fn UnicodeSet::to_pattern(
  self : UnicodeSet,
  escape_unprintable : Bool,
) -> String? {
  let args = m_unicode_set__to_pattern.borrow_args(1)
  args.set_bool(0, escape_unprintable)
  let value = m_unicode_set__to_pattern.invoke_string(self.0, args)
  m_unicode_set__to_pattern.release_args()
  value
}

///|
let m_unicode_set__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet#toString()>
pub fn UnicodeSet::to_string_(self : UnicodeSet) -> String? {
  let value = m_unicode_set__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSet::cast(obj : T) -> UnicodeSet? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] UnicodeSet::for_each(
  self : UnicodeSet,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[@JavaLang.JString] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `@JavaLang.JString?` (`None` for Java `null`).
pub fn UnicodeSet::iter(self : UnicodeSet) -> Iter[@JavaLang.JString?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaLang.JString::from_jobject(x))
    }
  })
}
