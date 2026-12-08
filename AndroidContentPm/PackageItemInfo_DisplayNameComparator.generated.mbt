///|
/// signature: Ljava/lang/Object;Ljava/util/Comparator<Landroid/content/pm/PackageItemInfo;>;
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo.DisplayNameComparator>
/// java: android.content.pm.PackageItemInfo$DisplayNameComparator
pub struct PackageItemInfo_DisplayNameComparator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo_DisplayNameComparator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo_DisplayNameComparator with fn from_jobject(
  obj,
) {
  PackageItemInfo_DisplayNameComparator(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageItemInfo_DisplayNameComparator with fn static_class_name() {
  Some(b"android/content/pm/PackageItemInfo$DisplayNameComparator")
}

///|
pub impl Eq for PackageItemInfo_DisplayNameComparator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageItemInfo_DisplayNameComparator with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageItemInfo_DisplayNameComparator with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageItemInfo_DisplayNameComparator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageItemInfo_DisplayNameComparator with Eq::{equal, not_equal}

///|
pub extend PackageItemInfo_DisplayNameComparator with Hash::{hash_combine, hash}

///|
pub extend PackageItemInfo_DisplayNameComparator with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageItemInfo_DisplayNameComparator with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageItemInfo_DisplayNameComparator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageItemInfo_DisplayNameComparator with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageItemInfo_DisplayNameComparator {
  fn as_package_item_info_display_name_comparator(Self) -> PackageItemInfo_DisplayNameComparator
}

///|
pub impl IsPackageItemInfo_DisplayNameComparator for PackageItemInfo_DisplayNameComparator with fn as_package_item_info_display_name_comparator(
  self,
) {
  self
}

///|
pub extend PackageItemInfo_DisplayNameComparator with IsPackageItemInfo_DisplayNameComparator::{
  as_package_item_info_display_name_comparator,
}

///|
pub impl @JavaLang.IsObject for PackageItemInfo_DisplayNameComparator with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageItemInfo_DisplayNameComparator with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaUtil.IsComparator for PackageItemInfo_DisplayNameComparator with fn as_comparator(
  self,
) {
  @JavaUtil.Comparator::from_jobject(self.0)
}

///|
pub extend PackageItemInfo_DisplayNameComparator with @JavaUtil.IsComparator::{
  as_comparator,
}

///|
let m_package_item_info_display_name_comparator__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo$DisplayNameComparator", b"compare", b"(Landroid/content/pm/PackageItemInfo;Landroid/content/pm/PackageItemInfo;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo.DisplayNameComparator#compare(android.content.pm.PackageItemInfo,%20android.content.pm.PackageItemInfo)>
pub fn[T0 : IsPackageItemInfo, T1 : IsPackageItemInfo] PackageItemInfo_DisplayNameComparator::compare(
  self : PackageItemInfo_DisplayNameComparator,
  aa : T0,
  ab : T1,
) -> Int32 {
  let args = m_package_item_info_display_name_comparator__compare.borrow_args(2)
  let held0 = aa.as_package_item_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = ab.as_package_item_info().as_jobject()
  args.set_obj(1, held1)
  let value = m_package_item_info_display_name_comparator__compare.invoke_i32(
    self.0,
    args,
  )
  m_package_item_info_display_name_comparator__compare.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_package_item_info_display_name_comparator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageItemInfo$DisplayNameComparator", b"<init>", b"(Landroid/content/pm/PackageManager;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageItemInfo.DisplayNameComparator#DisplayNameComparator(android.content.pm.PackageManager)>
pub fn[T : IsPackageManager] PackageItemInfo_DisplayNameComparator::new(
  pm : T,
) -> PackageItemInfo_DisplayNameComparator {
  let made = m_package_item_info_display_name_comparator__new.invoke_new_obj(
    pm.as_package_manager().as_jobject(),
  )
  match made {
    Some(obj) => PackageItemInfo_DisplayNameComparator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageItemInfo_DisplayNameComparator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageItemInfo_DisplayNameComparator::cast(
  obj : T,
) -> PackageItemInfo_DisplayNameComparator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Indicates whether some other object is &quot;equal to&quot; this comparator.
/// Docs: <https://developer.android.com/reference/java/util/Comparator#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PackageItemInfo_DisplayNameComparator::equals(
  self : PackageItemInfo_DisplayNameComparator,
  obj : T,
) -> Bool {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.equals(obj)
}

///|
/// Returns a comparator that imposes the reverse ordering of this comparator.
/// signature: ()Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#reversed()>
pub fn PackageItemInfo_DisplayNameComparator::reversed(
  self : PackageItemInfo_DisplayNameComparator,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.reversed()
}

///|
/// Returns a lexicographic-order comparator with another comparator.
/// signature: (Ljava/util/Comparator<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.Comparator)>
pub fn[T : @JavaUtil.IsComparator] PackageItemInfo_DisplayNameComparator::then_comparing(
  self : PackageItemInfo_DisplayNameComparator,
  other : T,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing(other)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a key to be compared with the given `Comparator`.
/// signature: <U:Ljava/lang/Object;>(Ljava/util/function/Function<-TT;+TU;>;Ljava/util/Comparator<-TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function,%20java.util.Comparator)>
pub fn[T0 : @JavaUtilFunction.IsFunction, T1 : @JavaUtil.IsComparator] PackageItemInfo_DisplayNameComparator::then_comparing_function_comparator(
  self : PackageItemInfo_DisplayNameComparator,
  key_extractor : T0,
  key_comparator : T1,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function_comparator(key_extractor, key_comparator)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `Comparable` sort key.
/// signature: <U::Ljava/lang/Comparable<-TU;>;>(Ljava/util/function/Function<-TT;+TU;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparing(java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] PackageItemInfo_DisplayNameComparator::then_comparing_function(
  self : PackageItemInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_function(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts an `int` sort key.
/// signature: (Ljava/util/function/ToIntFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingInt(java.util.function.ToIntFunction)>
pub fn[T : @JavaUtilFunction.IsToIntFunction] PackageItemInfo_DisplayNameComparator::then_comparing_int(
  self : PackageItemInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_int(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `long` sort key.
/// signature: (Ljava/util/function/ToLongFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingLong(java.util.function.ToLongFunction)>
pub fn[T : @JavaUtilFunction.IsToLongFunction] PackageItemInfo_DisplayNameComparator::then_comparing_long(
  self : PackageItemInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_long(key_extractor)
}

///|
/// Returns a lexicographic-order comparator with a function that extracts a `double` sort key.
/// signature: (Ljava/util/function/ToDoubleFunction<-TT;>;)Ljava/util/Comparator<TT;>;
/// Docs: <https://developer.android.com/reference/java/util/Comparator#thenComparingDouble(java.util.function.ToDoubleFunction)>
pub fn[T : @JavaUtilFunction.IsToDoubleFunction] PackageItemInfo_DisplayNameComparator::then_comparing_double(
  self : PackageItemInfo_DisplayNameComparator,
  key_extractor : T,
) -> @JavaUtil.Comparator[PackageItemInfo]? {
  let super_ : @JavaUtil.Comparator[PackageItemInfo] = @JavaUtil.Comparator::from_jobject(
    self.0,
  )
  super_.then_comparing_double(key_extractor)
}
