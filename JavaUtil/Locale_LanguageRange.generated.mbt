///|
/// This class expresses a Language Range defined in RFC 4647 Matching of Language Tags.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange>
/// java: java.util.Locale$LanguageRange
pub struct Locale_LanguageRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale_LanguageRange with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale_LanguageRange with fn from_jobject(
  obj,
) {
  Locale_LanguageRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale_LanguageRange with fn static_class_name() {
  Some(b"java/util/Locale$LanguageRange")
}

///|
pub impl Eq for Locale_LanguageRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale_LanguageRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale_LanguageRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale_LanguageRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale_LanguageRange with Eq::{equal, not_equal}

///|
pub extend Locale_LanguageRange with Hash::{hash_combine, hash}

///|
pub extend Locale_LanguageRange with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale_LanguageRange with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Locale_LanguageRange",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Locale_LanguageRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale_LanguageRange {
  fn as_locale_language_range(Self) -> Locale_LanguageRange
}

///|
pub impl IsLocale_LanguageRange for Locale_LanguageRange with fn as_locale_language_range(
  self,
) {
  self
}

///|
pub extend Locale_LanguageRange with IsLocale_LanguageRange::{
  as_locale_language_range,
}

///|
pub impl @JavaLang.IsObject for Locale_LanguageRange with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale_LanguageRange with @JavaLang.IsObject::{as_object}

///|
let f_locale_language_range__max_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$LanguageRange", b"MAX_WEIGHT", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#MAX_WEIGHT>
pub fn Locale_LanguageRange::get_max_weight() -> Double {
  f_locale_language_range__max_weight.get_static_f64()
}

///|
let f_locale_language_range__min_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$LanguageRange", b"MIN_WEIGHT", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#MIN_WEIGHT>
pub fn Locale_LanguageRange::get_min_weight() -> Double {
  f_locale_language_range__min_weight.get_static_f64()
}

///|
let m_locale_language_range__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Locale_LanguageRange::equals(
  self : Locale_LanguageRange,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_locale_language_range__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_locale_language_range__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for the object.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#hashCode()>
pub fn Locale_LanguageRange::hash_code(self : Locale_LanguageRange) -> Int32 {
  let value = m_locale_language_range__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_locale_language_range__map_equivalents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"mapEquivalents", b"(Ljava/util/List;Ljava/util/Map;)Ljava/util/List;",
  true,
)

///|
/// Generates a new customized Language Priority List using the given `priorityList` and `map`.
/// signature: (Ljava/util/List<Ljava/util/Locale$LanguageRange;>;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/util/List<Ljava/util/Locale$LanguageRange;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#mapEquivalents(java.util.List,%20java.util.Map)>
pub fn[T0 : IsList, T1 : IsMap] Locale_LanguageRange::map_equivalents(
  priority_list : T0,
  map : T1,
) -> List[Locale_LanguageRange] {
  let args = m_locale_language_range__map_equivalents.borrow_args(2)
  let held0 = priority_list.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = map.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_language_range__map_equivalents.invoke_static_obj(args)
  m_locale_language_range__map_equivalents.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale_language_range__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `LanguageRange` using the given `range`.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#LanguageRange(java.lang.String)>
pub fn Locale_LanguageRange::new(range : String) -> Locale_LanguageRange {
  let args = m_locale_language_range__new.borrow_args(1)
  args.set_string(0, range)
  let made = m_locale_language_range__new.invoke_new(args)
  args.drop_locals()
  m_locale_language_range__new.release_args()
  match made {
    Some(obj) => Locale_LanguageRange::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale_LanguageRange::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_language_range__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"<init>", b"(Ljava/lang/String;D)V", false,
)

///|
/// Constructs a `LanguageRange` using the given `range` and `weight`.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#LanguageRange(java.lang.String,%20double)>
pub fn Locale_LanguageRange::new_double(
  range : String,
  weight : Double,
) -> Locale_LanguageRange {
  let args = m_locale_language_range__new_double.borrow_args(2)
  args.set_string(0, range)
  args.set_f64(1, weight)
  let made = m_locale_language_range__new_double.invoke_new(args)
  args.drop_locals()
  m_locale_language_range__new_double.release_args()
  match made {
    Some(obj) => Locale_LanguageRange::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Locale_LanguageRange::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_language_range__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"parse", b"(Ljava/lang/String;)Ljava/util/List;",
  true,
)

///|
/// Parses the given `ranges` to generate a Language Priority List.
/// signature: (Ljava/lang/String;)Ljava/util/List<Ljava/util/Locale$LanguageRange;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#parse(java.lang.String)>
pub fn Locale_LanguageRange::parse(
  ranges : String,
) -> List[Locale_LanguageRange] {
  let args = m_locale_language_range__parse.borrow_args(1)
  args.set_string(0, ranges)
  let value = m_locale_language_range__parse.invoke_static_obj(args)
  args.drop_locals()
  m_locale_language_range__parse.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale_language_range__parse_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"parse", b"(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;",
  true,
)

///|
/// Parses the given `ranges` to generate a Language Priority List, and then customizes the list using the given `map`.
/// signature: (Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/util/List<Ljava/util/Locale$LanguageRange;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#parse(java.lang.String,%20java.util.Map)>
pub fn[T : IsMap] Locale_LanguageRange::parse_map(
  ranges : String,
  map : T,
) -> List[Locale_LanguageRange] {
  let args = m_locale_language_range__parse_map.borrow_args(2)
  args.set_string(0, ranges)
  let held1 = map.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_language_range__parse_map.invoke_static_obj(args)
  args.drop_locals()
  m_locale_language_range__parse_map.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => List::from_jobject(obj)
  }
}

///|
let m_locale_language_range__range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"getRange", b"()Ljava/lang/String;", false,
)

///|
/// Returns the language range of this `LanguageRange`.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#getRange()>
pub fn Locale_LanguageRange::range(self : Locale_LanguageRange) -> String {
  let value = m_locale_language_range__range.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale_language_range__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns an informative string representation of this `LanguageRange` object, consisting of language range and weight if the range is weighted and the weight is less than the max weight.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#toString()>
pub fn Locale_LanguageRange::to_string_(self : Locale_LanguageRange) -> String {
  let value = m_locale_language_range__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_locale_language_range__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$LanguageRange", b"getWeight", b"()D", false,
)

///|
/// Returns the weight of this `LanguageRange`.
/// Docs: <https://developer.android.com/reference/java/util/Locale.LanguageRange#getWeight()>
pub fn Locale_LanguageRange::weight(self : Locale_LanguageRange) -> Double {
  let value = m_locale_language_range__weight.invoke_f64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale_LanguageRange::cast(
  obj : T,
) -> Locale_LanguageRange? {
  @JniRuntime.cast(obj.as_jobject())
}
