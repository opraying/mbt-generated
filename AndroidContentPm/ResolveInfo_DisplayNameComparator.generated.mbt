///|
/// signature: Ljava/lang/Object;Ljava/util/Comparator<Landroid/content/pm/ResolveInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo.DisplayNameComparator>
/// java: android.content.pm.ResolveInfo$DisplayNameComparator
pub struct ResolveInfo_DisplayNameComparator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResolveInfo_DisplayNameComparator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResolveInfo_DisplayNameComparator with fn from_jobject(
  obj,
) {
  ResolveInfo_DisplayNameComparator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResolveInfo_DisplayNameComparator with fn static_class_name() {
  Some(b"android/content/pm/ResolveInfo$DisplayNameComparator")
}

///|
pub impl Eq for ResolveInfo_DisplayNameComparator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResolveInfo_DisplayNameComparator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResolveInfo_DisplayNameComparator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResolveInfo_DisplayNameComparator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResolveInfo_DisplayNameComparator with Eq::{equal, not_equal}

///|
pub extend ResolveInfo_DisplayNameComparator with Hash::{hash_combine, hash}

///|
pub extend ResolveInfo_DisplayNameComparator with Show::{output, to_string}

///|
pub impl @debug.Debug for ResolveInfo_DisplayNameComparator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ResolveInfo_DisplayNameComparator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResolveInfo_DisplayNameComparator with @debug.Debug::{to_repr}

///|
pub(open) trait IsResolveInfo_DisplayNameComparator {
  fn as_resolve_info_display_name_comparator(Self) -> ResolveInfo_DisplayNameComparator
}

///|
pub impl IsResolveInfo_DisplayNameComparator for ResolveInfo_DisplayNameComparator with fn as_resolve_info_display_name_comparator(
  self,
) {
  self
}

///|
pub extend ResolveInfo_DisplayNameComparator with IsResolveInfo_DisplayNameComparator::{
  as_resolve_info_display_name_comparator,
}

///|
pub impl @JavaLang.IsObject for ResolveInfo_DisplayNameComparator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResolveInfo_DisplayNameComparator with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaUtil.IsComparator for ResolveInfo_DisplayNameComparator with fn as_comparator(
  self,
) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend ResolveInfo_DisplayNameComparator with @JavaUtil.IsComparator::{
  as_comparator,
}

///|
let m_resolve_info_display_name_comparator__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo$DisplayNameComparator", b"compare", b"(Landroid/content/pm/ResolveInfo;Landroid/content/pm/ResolveInfo;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo.DisplayNameComparator#compare(android.content.pm.ResolveInfo,%20android.content.pm.ResolveInfo)>
pub fn[T0 : IsResolveInfo, T1 : IsResolveInfo] ResolveInfo_DisplayNameComparator::compare(
  self : ResolveInfo_DisplayNameComparator,
  a : T0,
  b : T1,
) -> Int32 {
  let args = m_resolve_info_display_name_comparator__compare.borrow_args(2)
  let held0 = a.as_resolve_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_resolve_info().as_jobject()
  args.set_obj(1, held1)
  let value = m_resolve_info_display_name_comparator__compare.invoke_i32(
    self.0,
    args,
  )
  m_resolve_info_display_name_comparator__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_resolve_info_display_name_comparator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ResolveInfo$DisplayNameComparator", b"<init>", b"(Landroid/content/pm/PackageManager;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ResolveInfo.DisplayNameComparator#DisplayNameComparator(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] ResolveInfo_DisplayNameComparator::new(
  pm : T,
) -> ResolveInfo_DisplayNameComparator {
  let made = m_resolve_info_display_name_comparator__new.invoke_new_obj(
    pm.as_package_manager().as_jobject(),
  )
  match made {
    Some(obj) => ResolveInfo_DisplayNameComparator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResolveInfo_DisplayNameComparator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ResolveInfo_DisplayNameComparator::cast(
  obj : T,
) -> ResolveInfo_DisplayNameComparator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ResolveInfo_DisplayNameComparator::equals(
  self : ResolveInfo_DisplayNameComparator,
  obj : T,
) -> Bool {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.equals(obj)
}

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn ResolveInfo_DisplayNameComparator::reversed(
  self : ResolveInfo_DisplayNameComparator,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.reversed()
}

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T : @JavaUtil.IsComparator] ResolveInfo_DisplayNameComparator::then_comparing(
  self : ResolveInfo_DisplayNameComparator,
  other : T,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing(other)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] ResolveInfo_DisplayNameComparator::then_comparing_function_comparator(
  self : ResolveInfo_DisplayNameComparator,
  key_extractor : T0,
  key_comparator : T1,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] ResolveInfo_DisplayNameComparator::then_comparing_function(
  self : ResolveInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T : @JavaUtilFunction.IsToIntFunction] ResolveInfo_DisplayNameComparator::then_comparing_int(
  self : ResolveInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_int(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T : @JavaUtilFunction.IsToLongFunction] ResolveInfo_DisplayNameComparator::then_comparing_long(
  self : ResolveInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_long(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsToDoubleFunction] ResolveInfo_DisplayNameComparator::then_comparing_double(
  self : ResolveInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[ResolveInfo]? {
  let super_ : @JavaUtil.Comparator[ResolveInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}
