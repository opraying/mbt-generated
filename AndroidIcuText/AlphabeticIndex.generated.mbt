///|
/// signature: <V:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Iterable<Landroid/icu/text/AlphabeticIndex$Bucket<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex>
/// java: android.icu.text.AlphabeticIndex
pub struct AlphabeticIndex[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex[V] with fn from_jobject(
  obj,
) {
  AlphabeticIndex(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AlphabeticIndex[V] with fn static_class_name() {
  Some(b"android/icu/text/AlphabeticIndex")
}

///|
pub impl[V] Eq for AlphabeticIndex[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AlphabeticIndex[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AlphabeticIndex[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlphabeticIndex with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlphabeticIndex with Eq::{equal, not_equal}

///|
pub extend AlphabeticIndex with Hash::{hash_combine, hash}

///|
pub extend AlphabeticIndex with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AlphabeticIndex[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlphabeticIndex",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlphabeticIndex with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlphabeticIndex {
  fn as_alphabetic_index(Self) -> AlphabeticIndex[@JniRuntime.JObject]
}

///|
pub impl[V] IsAlphabeticIndex for AlphabeticIndex[V] with fn as_alphabetic_index(
  self,
) {
  AlphabeticIndex::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex with IsAlphabeticIndex::{as_alphabetic_index}

///|
pub impl[V] @JavaLang.IsIterable for AlphabeticIndex[V] with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[V] @JavaLang.IsObject for AlphabeticIndex[V] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlphabeticIndex with @JavaLang.IsObject::{as_object}

///|
let m_alphabetic_index__add_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"addLabels", b"(Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (Landroid/icu/text/UnicodeSet;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#addLabels(android.icu.text.UnicodeSet)>
pub fn[V, T : IsUnicodeSet] AlphabeticIndex::add_labels(
  self : AlphabeticIndex[V],
  additions : T,
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__add_labels.invoke_obj_obj(
    self.0,
    additions.as_unicode_set().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__add_labels_array_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"addLabels", b"([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: ([Ljava/util/Locale;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#addLabels(java.util.Locale[])>
pub fn[V] AlphabeticIndex::add_labels_array_locale(
  self : AlphabeticIndex[V],
  additions : @JniRuntime.JObjectArray[@JavaUtil.Locale],
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__add_labels_array_locale.invoke_obj_obj(
    self.0,
    additions.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__add_labels_array_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"addLabels", b"([Landroid/icu/util/ULocale;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: ([Landroid/icu/util/ULocale;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#addLabels(android.icu.util.ULocale[])>
pub fn[V] AlphabeticIndex::add_labels_array_u_locale(
  self : AlphabeticIndex[V],
  additions : @JniRuntime.JObjectArray[@AndroidIcuUtil.ULocale],
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__add_labels_array_u_locale.invoke_obj_obj(
    self.0,
    additions.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__add_record : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"addRecord", b"(Ljava/lang/CharSequence;Ljava/lang/Object;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (Ljava/lang/CharSequence;TV;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#addRecord(java.lang.CharSequence,%20java.lang.Object)>
pub fn[V : @JniRuntime.JavaObject, T : @JavaLang.ToCharSequence] AlphabeticIndex::add_record(
  self : AlphabeticIndex[V],
  name : T,
  data : V,
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__add_record.invoke_obj_obj_obj(
    self.0,
    name.to_char_sequence(),
    data.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__bucket_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getBucketCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getBucketCount()>
pub fn[V] AlphabeticIndex::bucket_count(self : AlphabeticIndex[V]) -> Int32 {
  let value = m_alphabetic_index__bucket_count.invoke_i32_0(self.0)
  value
}

///|
let m_alphabetic_index__bucket_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getBucketLabels", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getBucketLabels()>
pub fn[V] AlphabeticIndex::bucket_labels(
  self : AlphabeticIndex[V],
) -> @JavaUtil.List[@JavaLang.JString]? {
  let value = m_alphabetic_index__bucket_labels.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__build_immutable_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"buildImmutableIndex", b"()Landroid/icu/text/AlphabeticIndex$ImmutableIndex;",
  false,
)

///|
/// signature: ()Landroid/icu/text/AlphabeticIndex$ImmutableIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#buildImmutableIndex()>
pub fn[V] AlphabeticIndex::build_immutable_index(
  self : AlphabeticIndex[V],
) -> AlphabeticIndex_ImmutableIndex[V]? {
  let value = m_alphabetic_index__build_immutable_index.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex_ImmutableIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__clear_records : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"clearRecords", b"()Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: ()Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#clearRecords()>
pub fn[V] AlphabeticIndex::clear_records(
  self : AlphabeticIndex[V],
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__clear_records.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__collator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getCollator", b"()Landroid/icu/text/RuleBasedCollator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getCollator()>
pub fn[V] AlphabeticIndex::collator(
  self : AlphabeticIndex[V],
) -> RuleBasedCollator? {
  let value = m_alphabetic_index__collator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RuleBasedCollator::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__get_bucket_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getBucketIndex", b"(Ljava/lang/CharSequence;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getBucketIndex(java.lang.CharSequence)>
pub fn[V, T : @JavaLang.ToCharSequence] AlphabeticIndex::get_bucket_index(
  self : AlphabeticIndex[V],
  name : T,
) -> Int32 {
  let value = m_alphabetic_index__get_bucket_index.invoke_i32_obj(
    self.0,
    name.to_char_sequence(),
  )
  value
}

///|
let m_alphabetic_index__inflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getInflowLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getInflowLabel()>
pub fn[V] AlphabeticIndex::inflow_label(self : AlphabeticIndex[V]) -> String? {
  let value = m_alphabetic_index__inflow_label.invoke_string_0(self.0)
  value
}

///|
let m_alphabetic_index__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<Landroid/icu/text/AlphabeticIndex$Bucket<TV;>;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#iterator()>
pub fn[V] AlphabeticIndex::iterator(
  self : AlphabeticIndex[V],
) -> @JavaUtil.Iterator[AlphabeticIndex_Bucket[V]]? {
  let value = m_alphabetic_index__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__max_label_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getMaxLabelCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getMaxLabelCount()>
pub fn[V] AlphabeticIndex::max_label_count(self : AlphabeticIndex[V]) -> Int32 {
  let value = m_alphabetic_index__max_label_count.invoke_i32_0(self.0)
  value
}

///|
let m_alphabetic_index__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"<init>", b"(Landroid/icu/text/RuleBasedCollator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#AlphabeticIndex(android.icu.text.RuleBasedCollator)>
pub fn[V, T : IsRuleBasedCollator] AlphabeticIndex::new(
  collator : T,
) -> AlphabeticIndex[V] {
  let made = m_alphabetic_index__new.invoke_new_obj(
    collator.as_rule_based_collator().as_jobject(),
  )
  match made {
    Some(obj) => AlphabeticIndex::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alphabetic_index__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"<init>", b"(Ljava/util/Locale;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#AlphabeticIndex(java.util.Locale)>
pub fn[V, T : @JavaUtil.IsLocale] AlphabeticIndex::new_locale(
  locale : T,
) -> AlphabeticIndex[V] {
  let made = m_alphabetic_index__new_locale.invoke_new_obj(
    locale.as_locale().as_jobject(),
  )
  match made {
    Some(obj) => AlphabeticIndex::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alphabetic_index__new_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"<init>", b"(Landroid/icu/util/ULocale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#AlphabeticIndex(android.icu.util.ULocale)>
pub fn[V, T : @AndroidIcuUtil.IsULocale] AlphabeticIndex::new_u_locale(
  locale : T,
) -> AlphabeticIndex[V] {
  let made = m_alphabetic_index__new_u_locale.invoke_new_obj(
    locale.as_u_locale().as_jobject(),
  )
  match made {
    Some(obj) => AlphabeticIndex::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlphabeticIndex::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alphabetic_index__overflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getOverflowLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getOverflowLabel()>
pub fn[V] AlphabeticIndex::overflow_label(self : AlphabeticIndex[V]) -> String? {
  let value = m_alphabetic_index__overflow_label.invoke_string_0(self.0)
  value
}

///|
let m_alphabetic_index__record_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getRecordCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getRecordCount()>
pub fn[V] AlphabeticIndex::record_count(self : AlphabeticIndex[V]) -> Int32 {
  let value = m_alphabetic_index__record_count.invoke_i32_0(self.0)
  value
}

///|
let m_alphabetic_index__set_inflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"setInflowLabel", b"(Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#setInflowLabel(java.lang.String)>
pub fn[V] AlphabeticIndex::set_inflow_label(
  self : AlphabeticIndex[V],
  inflow_label : String,
) -> AlphabeticIndex[V]? {
  let args = m_alphabetic_index__set_inflow_label.borrow_args(1)
  args.set_string(0, inflow_label)
  let value = m_alphabetic_index__set_inflow_label.invoke_obj(self.0, args)
  args.drop_locals()
  m_alphabetic_index__set_inflow_label.release_args()
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__set_max_label_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"setMaxLabelCount", b"(I)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (I)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#setMaxLabelCount(int)>
pub fn[V] AlphabeticIndex::set_max_label_count(
  self : AlphabeticIndex[V],
  max_label_count : Int32,
) -> AlphabeticIndex[V]? {
  let value = m_alphabetic_index__set_max_label_count.invoke_obj_i32(
    self.0,
    max_label_count,
  )
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__set_overflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"setOverflowLabel", b"(Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#setOverflowLabel(java.lang.String)>
pub fn[V] AlphabeticIndex::set_overflow_label(
  self : AlphabeticIndex[V],
  overflow_label : String,
) -> AlphabeticIndex[V]? {
  let args = m_alphabetic_index__set_overflow_label.borrow_args(1)
  args.set_string(0, overflow_label)
  let value = m_alphabetic_index__set_overflow_label.invoke_obj(self.0, args)
  args.drop_locals()
  m_alphabetic_index__set_overflow_label.release_args()
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__set_underflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"setUnderflowLabel", b"(Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex;",
  false,
)

///|
/// signature: (Ljava/lang/String;)Landroid/icu/text/AlphabeticIndex<TV;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#setUnderflowLabel(java.lang.String)>
pub fn[V] AlphabeticIndex::set_underflow_label(
  self : AlphabeticIndex[V],
  underflow_label : String,
) -> AlphabeticIndex[V]? {
  let args = m_alphabetic_index__set_underflow_label.borrow_args(1)
  args.set_string(0, underflow_label)
  let value = m_alphabetic_index__set_underflow_label.invoke_obj(self.0, args)
  args.drop_locals()
  m_alphabetic_index__set_underflow_label.release_args()
  match value {
    None => None
    Some(obj) => Some(AlphabeticIndex::from_jobject(obj))
  }
}

///|
let m_alphabetic_index__underflow_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/AlphabeticIndex", b"getUnderflowLabel", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/AlphabeticIndex#getUnderflowLabel()>
pub fn[V] AlphabeticIndex::underflow_label(
  self : AlphabeticIndex[V],
) -> String? {
  let value = m_alphabetic_index__underflow_label.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, V] AlphabeticIndex::cast(
  obj : T,
) -> AlphabeticIndex[V]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[V, T : @JavaUtilFunction.IsConsumer] AlphabeticIndex::for_each(
  self : AlphabeticIndex[V],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[AlphabeticIndex_Bucket[V]] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `AlphabeticIndex_Bucket[V]?` (`None` for Java `null`).
pub fn[V] AlphabeticIndex::iter(
  self : AlphabeticIndex[V],
) -> Iter[AlphabeticIndex_Bucket[V]?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(AlphabeticIndex_Bucket::from_jobject(x))
    }
  })
}
