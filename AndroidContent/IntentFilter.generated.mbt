///|
/// Structured description of Intent values to be matched.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter>
/// java: android.content.IntentFilter
pub struct IntentFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter with fn from_jobject(obj) {
  IntentFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentFilter with fn static_class_name() {
  Some(b"android/content/IntentFilter")
}

///|
pub impl Eq for IntentFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentFilter with Eq::{equal, not_equal}

///|
pub extend IntentFilter with Hash::{hash_combine, hash}

///|
pub extend IntentFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentFilter with fn to_repr(self) {
  @debug.Repr::opaque_("IntentFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntentFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentFilter {
  fn as_intent_filter(Self) -> IntentFilter
}

///|
pub impl IsIntentFilter for IntentFilter with fn as_intent_filter(self) {
  self
}

///|
pub extend IntentFilter with IsIntentFilter::{as_intent_filter}

///|
pub impl @AndroidOs.IsParcelable for IntentFilter with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IntentFilter with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IntentFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentFilter with @JavaLang.IsObject::{as_object}

///|
let f_intent_filter__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/IntentFilter", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/IntentFilter;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#CREATOR>
pub fn IntentFilter::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_intent_filter__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_ADJUSTMENT_MASK>
pub const IntentFilter_MATCH_ADJUSTMENT_MASK : Int32 = 65535

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_ADJUSTMENT_NORMAL>
pub const IntentFilter_MATCH_ADJUSTMENT_NORMAL : Int32 = 32768

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_EMPTY>
pub const IntentFilter_MATCH_CATEGORY_EMPTY : Int32 = 1048576

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_HOST>
pub const IntentFilter_MATCH_CATEGORY_HOST : Int32 = 3145728

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_MASK>
pub const IntentFilter_MATCH_CATEGORY_MASK : Int32 = 268369920

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_PATH>
pub const IntentFilter_MATCH_CATEGORY_PATH : Int32 = 5242880

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_PORT>
pub const IntentFilter_MATCH_CATEGORY_PORT : Int32 = 4194304

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_SCHEME>
pub const IntentFilter_MATCH_CATEGORY_SCHEME : Int32 = 2097152

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_SCHEME_SPECIFIC_PART>
pub const IntentFilter_MATCH_CATEGORY_SCHEME_SPECIFIC_PART : Int32 = 5767168

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#MATCH_CATEGORY_TYPE>
pub const IntentFilter_MATCH_CATEGORY_TYPE : Int32 = 6291456

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#NO_MATCH_ACTION>
pub const IntentFilter_NO_MATCH_ACTION : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#NO_MATCH_CATEGORY>
pub const IntentFilter_NO_MATCH_CATEGORY : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#NO_MATCH_DATA>
pub const IntentFilter_NO_MATCH_DATA : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#NO_MATCH_TYPE>
pub const IntentFilter_NO_MATCH_TYPE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#SYSTEM_HIGH_PRIORITY>
pub const IntentFilter_SYSTEM_HIGH_PRIORITY : Int32 = 1000

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#SYSTEM_LOW_PRIORITY>
pub const IntentFilter_SYSTEM_LOW_PRIORITY : Int32 = -1000

///|
let m_intent_filter__actions_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"actionsIterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// Return an iterator over the filter's actions.
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#actionsIterator()>
pub fn IntentFilter::actions_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_intent_filter__actions_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addAction", b"(Ljava/lang/String;)V", false,
)

///|
/// Add a new Intent action to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addAction(java.lang.String)>
pub fn IntentFilter::add_action(self : IntentFilter, action : String) -> Unit {
  let args = m_intent_filter__add_action.borrow_args(1)
  args.set_string(0, action)
  m_intent_filter__add_action.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_action.release_args()
}

///|
let m_intent_filter__add_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addCategory", b"(Ljava/lang/String;)V", false,
)

///|
/// Add a new Intent category to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addCategory(java.lang.String)>
pub fn IntentFilter::add_category(
  self : IntentFilter,
  category : String,
) -> Unit {
  let args = m_intent_filter__add_category.borrow_args(1)
  args.set_string(0, category)
  m_intent_filter__add_category.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_category.release_args()
}

///|
let m_intent_filter__add_data_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addDataAuthority", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Add a new Intent data authority to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addDataAuthority(java.lang.String,%20java.lang.String)>
pub fn IntentFilter::add_data_authority(
  self : IntentFilter,
  host : String,
  port : String,
) -> Unit {
  let args = m_intent_filter__add_data_authority.borrow_args(2)
  args.set_string(0, host)
  args.set_string(1, port)
  m_intent_filter__add_data_authority.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_data_authority.release_args()
}

///|
let m_intent_filter__add_data_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addDataPath", b"(Ljava/lang/String;I)V", false,
)

///|
/// Add a new Intent data path to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addDataPath(java.lang.String,%20int)>
pub fn IntentFilter::add_data_path(
  self : IntentFilter,
  path : String,
  type_ : Int32,
) -> Unit {
  let args = m_intent_filter__add_data_path.borrow_args(2)
  args.set_string(0, path)
  args.set_i32(1, type_)
  m_intent_filter__add_data_path.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_data_path.release_args()
}

///|
let m_intent_filter__add_data_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addDataScheme", b"(Ljava/lang/String;)V", false,
)

///|
/// Add a new Intent data scheme to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addDataScheme(java.lang.String)>
pub fn IntentFilter::add_data_scheme(
  self : IntentFilter,
  scheme : String,
) -> Unit {
  let args = m_intent_filter__add_data_scheme.borrow_args(1)
  args.set_string(0, scheme)
  m_intent_filter__add_data_scheme.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_data_scheme.release_args()
}

///|
let m_intent_filter__add_data_scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addDataSchemeSpecificPart", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Add a new Intent data "scheme specific part" to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addDataSchemeSpecificPart(java.lang.String,%20int)>
pub fn IntentFilter::add_data_scheme_specific_part(
  self : IntentFilter,
  ssp : String,
  type_ : Int32,
) -> Unit {
  let args = m_intent_filter__add_data_scheme_specific_part.borrow_args(2)
  args.set_string(0, ssp)
  args.set_i32(1, type_)
  m_intent_filter__add_data_scheme_specific_part.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_data_scheme_specific_part.release_args()
}

///|
let m_intent_filter__add_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addDataType", b"(Ljava/lang/String;)V", false,
)

///|
/// Add a new Intent data type to match against.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addDataType(java.lang.String)>
pub fn IntentFilter::add_data_type(
  self : IntentFilter,
  type_ : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_intent_filter__add_data_type.borrow_args(1)
  args.set_string(0, type_)
  m_intent_filter__add_data_type.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__add_data_type.release_args()
  @JniRuntime.check_jni()
}

///|
let m_intent_filter__add_uri_relative_filter_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"addUriRelativeFilterGroup", b"(Landroid/content/UriRelativeFilterGroup;)V",
  false,
)

///|
/// Add a new URI relative filter group to match against the Intent data.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#addUriRelativeFilterGroup(android.content.UriRelativeFilterGroup)>
pub fn[T : IsUriRelativeFilterGroup] IntentFilter::add_uri_relative_filter_group(
  self : IntentFilter,
  group : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_intent_filter__add_uri_relative_filter_group.invoke_void_obj(
    self.0,
    group.as_uri_relative_filter_group().as_jobject(),
  )
}

///|
pub fn IntentFilter::add_uri_relative_filter_group_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_intent_filter__as_predicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"asPredicate", b"()Ljava/util/function/Predicate;",
  false,
)

///|
/// Return a `Predicate` which tests whether this filter matches the given intent.
/// signature: ()Ljava/util/function/Predicate<Landroid/content/Intent;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#asPredicate()>
pub fn IntentFilter::as_predicate(
  self : IntentFilter,
) -> @JavaUtilFunction.Predicate[Intent] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_intent_filter__as_predicate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilFunction.Predicate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilFunction.Predicate::from_jobject(obj)
  }
}

///|
pub fn IntentFilter::as_predicate_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent_filter__as_predicate_with_type_resolution : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"asPredicateWithTypeResolution", b"(Landroid/content/ContentResolver;)Ljava/util/function/Predicate;",
  false,
)

///|
/// Return a `Predicate` which tests whether this filter matches the given intent.
/// signature: (Landroid/content/ContentResolver;)Ljava/util/function/Predicate<Landroid/content/Intent;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#asPredicateWithTypeResolution(android.content.ContentResolver)>
pub fn[T : IsContentResolver] IntentFilter::as_predicate_with_type_resolution(
  self : IntentFilter,
  resolver : T,
) -> @JavaUtilFunction.Predicate[Intent] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_intent_filter__as_predicate_with_type_resolution.invoke_obj_obj(
    self.0,
    resolver.as_content_resolver().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilFunction.Predicate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilFunction.Predicate::from_jobject(obj)
  }
}

///|
pub fn IntentFilter::as_predicate_with_type_resolution_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_intent_filter__authorities_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"authoritiesIterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// Return an iterator over the filter's data authorities.
/// signature: ()Ljava/util/Iterator<Landroid/content/IntentFilter$AuthorityEntry;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#authoritiesIterator()>
pub fn IntentFilter::authorities_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[IntentFilter_AuthorityEntry]? {
  let value = m_intent_filter__authorities_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__categories_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"categoriesIterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// Return an iterator over the filter's categories.
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#categoriesIterator()>
pub fn IntentFilter::categories_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_intent_filter__categories_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__clear_uri_relative_filter_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"clearUriRelativeFilterGroups", b"()V", false,
)

///|
/// Removes all existing URI relative filter groups in the intent filter.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#clearUriRelativeFilterGroups()>
pub fn IntentFilter::clear_uri_relative_filter_groups(
  self : IntentFilter,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_intent_filter__clear_uri_relative_filter_groups.invoke_void_0(self.0)
}

///|
pub fn IntentFilter::clear_uri_relative_filter_groups_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_intent_filter__count_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countActions", b"()I", false,
)

///|
/// Return the number of actions in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countActions()>
pub fn IntentFilter::count_actions(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_actions.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countCategories", b"()I", false,
)

///|
/// Return the number of categories in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countCategories()>
pub fn IntentFilter::count_categories(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_categories.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_data_authorities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countDataAuthorities", b"()I", false,
)

///|
/// Return the number of data authorities in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countDataAuthorities()>
pub fn IntentFilter::count_data_authorities(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_data_authorities.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_data_paths : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countDataPaths", b"()I", false,
)

///|
/// Return the number of data paths in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countDataPaths()>
pub fn IntentFilter::count_data_paths(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_data_paths.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_data_scheme_specific_parts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countDataSchemeSpecificParts", b"()I", false,
)

///|
/// Return the number of data scheme specific parts in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countDataSchemeSpecificParts()>
pub fn IntentFilter::count_data_scheme_specific_parts(
  self : IntentFilter,
) -> Int32 {
  let value = m_intent_filter__count_data_scheme_specific_parts.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_intent_filter__count_data_schemes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countDataSchemes", b"()I", false,
)

///|
/// Return the number of data schemes in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countDataSchemes()>
pub fn IntentFilter::count_data_schemes(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_data_schemes.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_data_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countDataTypes", b"()I", false,
)

///|
/// Return the number of data types in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countDataTypes()>
pub fn IntentFilter::count_data_types(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__count_data_types.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__count_uri_relative_filter_groups : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"countUriRelativeFilterGroups", b"()I", false,
)

///|
/// Return the number of URI relative filter groups in the intent filter.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#countUriRelativeFilterGroups()>
pub fn IntentFilter::count_uri_relative_filter_groups(
  self : IntentFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_intent_filter__count_uri_relative_filter_groups.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn IntentFilter::count_uri_relative_filter_groups_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_intent_filter__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"create", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/IntentFilter;",
  true,
)

///|
/// Create a new IntentFilter instance with a specified action and MIME type, where you know the MIME type is correctly formatted.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#create(java.lang.String,%20java.lang.String)>
pub fn IntentFilter::create(
  action : String,
  data_type : String,
) -> IntentFilter? {
  let args = m_intent_filter__create.borrow_args(2)
  args.set_string(0, action)
  args.set_string(1, data_type)
  let value = m_intent_filter__create.invoke_static_obj(args)
  args.drop_locals()
  m_intent_filter__create.release_args()
  match value {
    None => None
    Some(obj) => Some(IntentFilter::from_jobject(obj))
  }
}

///|
let m_intent_filter__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#describeContents()>
pub fn IntentFilter::describe_contents(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"dump", b"(Landroid/util/Printer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#dump(android.util.Printer,%20java.lang.String)>
pub fn[T : @AndroidUtil.IsPrinter] IntentFilter::dump(
  self : IntentFilter,
  du : T,
  prefix : String,
) -> Unit {
  let args = m_intent_filter__dump.borrow_args(2)
  let held0 = du.as_printer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, prefix)
  m_intent_filter__dump.invoke_void(self.0, args)
  args.drop_locals()
  m_intent_filter__dump.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_intent_filter__get_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getAction", b"(I)Ljava/lang/String;", false,
)

///|
/// Return an action in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getAction(int)>
pub fn IntentFilter::get_action(self : IntentFilter, index : Int32) -> String? {
  let value = m_intent_filter__get_action.invoke_string_i32(self.0, index)
  value
}

///|
let m_intent_filter__get_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getCategory", b"(I)Ljava/lang/String;", false,
)

///|
/// Return a category in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getCategory(int)>
pub fn IntentFilter::get_category(
  self : IntentFilter,
  index : Int32,
) -> String? {
  let value = m_intent_filter__get_category.invoke_string_i32(self.0, index)
  value
}

///|
let m_intent_filter__get_data_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getDataAuthority", b"(I)Landroid/content/IntentFilter$AuthorityEntry;",
  false,
)

///|
/// Return a data authority in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getDataAuthority(int)>
pub fn IntentFilter::get_data_authority(
  self : IntentFilter,
  index : Int32,
) -> IntentFilter_AuthorityEntry? {
  let value = m_intent_filter__get_data_authority.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(IntentFilter_AuthorityEntry::from_jobject(obj))
  }
}

///|
let m_intent_filter__get_data_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getDataPath", b"(I)Landroid/os/PatternMatcher;",
  false,
)

///|
/// Return a data path in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getDataPath(int)>
pub fn IntentFilter::get_data_path(
  self : IntentFilter,
  index : Int32,
) -> @AndroidOs.PatternMatcher? {
  let value = m_intent_filter__get_data_path.invoke_obj_i32(self.0, index)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PatternMatcher::from_jobject(obj))
  }
}

///|
let m_intent_filter__get_data_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getDataScheme", b"(I)Ljava/lang/String;", false,
)

///|
/// Return a data scheme in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getDataScheme(int)>
pub fn IntentFilter::get_data_scheme(
  self : IntentFilter,
  index : Int32,
) -> String? {
  let value = m_intent_filter__get_data_scheme.invoke_string_i32(self.0, index)
  value
}

///|
let m_intent_filter__get_data_scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getDataSchemeSpecificPart", b"(I)Landroid/os/PatternMatcher;",
  false,
)

///|
/// Return a data scheme specific part in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getDataSchemeSpecificPart(int)>
pub fn IntentFilter::get_data_scheme_specific_part(
  self : IntentFilter,
  index : Int32,
) -> @AndroidOs.PatternMatcher? {
  let value = m_intent_filter__get_data_scheme_specific_part.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PatternMatcher::from_jobject(obj))
  }
}

///|
let m_intent_filter__get_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getDataType", b"(I)Ljava/lang/String;", false,
)

///|
/// Return a data type in the filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getDataType(int)>
pub fn IntentFilter::get_data_type(
  self : IntentFilter,
  index : Int32,
) -> String? {
  let value = m_intent_filter__get_data_type.invoke_string_i32(self.0, index)
  value
}

///|
let m_intent_filter__get_uri_relative_filter_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getUriRelativeFilterGroup", b"(I)Landroid/content/UriRelativeFilterGroup;",
  false,
)

///|
/// Return a URI relative filter group in the intent filter.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getUriRelativeFilterGroup(int)>
pub fn IntentFilter::get_uri_relative_filter_group(
  self : IntentFilter,
  index : Int32,
) -> UriRelativeFilterGroup raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_intent_filter__get_uri_relative_filter_group.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UriRelativeFilterGroup::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UriRelativeFilterGroup::from_jobject(obj)
  }
}

///|
pub fn IntentFilter::get_uri_relative_filter_group_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_intent_filter__has_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasAction", b"(Ljava/lang/String;)Z", false,
)

///|
/// Is the given action included in the filter? Note that if the filter does not include any actions, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasAction(java.lang.String)>
pub fn IntentFilter::has_action(self : IntentFilter, action : String) -> Bool {
  let args = m_intent_filter__has_action.borrow_args(1)
  args.set_string(0, action)
  let value = m_intent_filter__has_action.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__has_action.release_args()
  value
}

///|
let m_intent_filter__has_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasCategory", b"(Ljava/lang/String;)Z", false,
)

///|
/// Is the given category included in the filter?
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasCategory(java.lang.String)>
pub fn IntentFilter::has_category(
  self : IntentFilter,
  category : String,
) -> Bool {
  let args = m_intent_filter__has_category.borrow_args(1)
  args.set_string(0, category)
  let value = m_intent_filter__has_category.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__has_category.release_args()
  value
}

///|
let m_intent_filter__has_data_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasDataAuthority", b"(Landroid/net/Uri;)Z",
  false,
)

///|
/// Is the given data authority included in the filter? Note that if the filter does not include any authorities, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasDataAuthority(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] IntentFilter::has_data_authority(
  self : IntentFilter,
  data : T,
) -> Bool {
  let value = m_intent_filter__has_data_authority.invoke_bool_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  value
}

///|
let m_intent_filter__has_data_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasDataPath", b"(Ljava/lang/String;)Z", false,
)

///|
/// Is the given data path included in the filter? Note that if the filter does not include any paths, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasDataPath(java.lang.String)>
pub fn IntentFilter::has_data_path(self : IntentFilter, data : String) -> Bool {
  let args = m_intent_filter__has_data_path.borrow_args(1)
  args.set_string(0, data)
  let value = m_intent_filter__has_data_path.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__has_data_path.release_args()
  value
}

///|
let m_intent_filter__has_data_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasDataScheme", b"(Ljava/lang/String;)Z", false,
)

///|
/// Is the given data scheme included in the filter? Note that if the filter does not include any scheme, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasDataScheme(java.lang.String)>
pub fn IntentFilter::has_data_scheme(
  self : IntentFilter,
  scheme : String,
) -> Bool {
  let args = m_intent_filter__has_data_scheme.borrow_args(1)
  args.set_string(0, scheme)
  let value = m_intent_filter__has_data_scheme.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__has_data_scheme.release_args()
  value
}

///|
let m_intent_filter__has_data_scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasDataSchemeSpecificPart", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Is the given data scheme specific part included in the filter? Note that if the filter does not include any scheme specific parts, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasDataSchemeSpecificPart(java.lang.String)>
pub fn IntentFilter::has_data_scheme_specific_part(
  self : IntentFilter,
  data : String,
) -> Bool {
  let args = m_intent_filter__has_data_scheme_specific_part.borrow_args(1)
  args.set_string(0, data)
  let value = m_intent_filter__has_data_scheme_specific_part.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_filter__has_data_scheme_specific_part.release_args()
  value
}

///|
let m_intent_filter__has_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"hasDataType", b"(Ljava/lang/String;)Z", false,
)

///|
/// Is the given data type included in the filter? Note that if the filter does not include any type, false will always be returned.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#hasDataType(java.lang.String)>
pub fn IntentFilter::has_data_type(self : IntentFilter, type_ : String) -> Bool {
  let args = m_intent_filter__has_data_type.borrow_args(1)
  args.set_string(0, type_)
  let value = m_intent_filter__has_data_type.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__has_data_type.release_args()
  value
}

///|
let m_intent_filter__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"match", b"(Landroid/content/ContentResolver;Landroid/content/Intent;ZLjava/lang/String;)I",
  false,
)

///|
/// Test whether this filter matches the given intent.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#match(android.content.ContentResolver,%20android.content.Intent,%20boolean,%20java.lang.String)>
pub fn[T0 : IsContentResolver, T1 : IsIntent] IntentFilter::match_(
  self : IntentFilter,
  resolver : T0,
  intent : T1,
  resolve : Bool,
  log_tag : String,
) -> Int32 {
  let args = m_intent_filter__match_.borrow_args(4)
  let held0 = resolver.as_content_resolver().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_intent().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, resolve)
  args.set_string(3, log_tag)
  let value = m_intent_filter__match_.invoke_i32(self.0, args)
  args.drop_locals()
  m_intent_filter__match_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_intent_filter__match_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"matchAction", b"(Ljava/lang/String;)Z", false,
)

///|
/// Match this filter against an Intent's action.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#matchAction(java.lang.String)>
pub fn IntentFilter::match_action(self : IntentFilter, action : String) -> Bool {
  let args = m_intent_filter__match_action.borrow_args(1)
  args.set_string(0, action)
  let value = m_intent_filter__match_action.invoke_bool(self.0, args)
  args.drop_locals()
  m_intent_filter__match_action.release_args()
  value
}

///|
let m_intent_filter__match_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"matchCategories", b"(Ljava/util/Set;)Ljava/lang/String;",
  false,
)

///|
/// Match this filter against an Intent's categories.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#matchCategories(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] IntentFilter::match_categories(
  self : IntentFilter,
  categories : T,
) -> String? {
  let value = m_intent_filter__match_categories.invoke_string_obj(
    self.0,
    categories.as_set().as_jobject(),
  )
  value
}

///|
let m_intent_filter__match_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"matchData", b"(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)I",
  false,
)

///|
/// Match this filter against an Intent's data (type, scheme and path).
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#matchData(java.lang.String,%20java.lang.String,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] IntentFilter::match_data(
  self : IntentFilter,
  type_ : String,
  scheme : String,
  data : T,
) -> Int32 {
  let args = m_intent_filter__match_data.borrow_args(3)
  args.set_string(0, type_)
  args.set_string(1, scheme)
  let held2 = data.as_uri().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_filter__match_data.invoke_i32(self.0, args)
  args.drop_locals()
  m_intent_filter__match_data.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_intent_filter__match_data_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"matchDataAuthority", b"(Landroid/net/Uri;)I",
  false,
)

///|
/// Match this intent filter against the given Intent data.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#matchDataAuthority(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] IntentFilter::match_data_authority(
  self : IntentFilter,
  data : T,
) -> Int32 {
  let value = m_intent_filter__match_data_authority.invoke_i32_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  value
}

///|
let m_intent_filter__match_string_string_string_uri_set_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"match", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;)I",
  false,
)

///|
/// Test whether this filter matches the given intent data.
/// signature: (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/util/Set<Ljava/lang/String;>;Ljava/lang/String;)I
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#match(java.lang.String,%20java.lang.String,%20java.lang.String,%20android.net.Uri,%20java.util.Set,%20java.lang.String)>
pub fn[T3 : @AndroidNet.IsUri, T4 : @JavaUtil.IsSet] IntentFilter::match_string_string_string_uri_set_string(
  self : IntentFilter,
  action : String,
  type_ : String,
  scheme : String,
  data : T3,
  categories : T4,
  log_tag : String,
) -> Int32 {
  let args = m_intent_filter__match_string_string_string_uri_set_string.borrow_args(
    6,
  )
  args.set_string(0, action)
  args.set_string(1, type_)
  args.set_string(2, scheme)
  let held3 = data.as_uri().as_jobject()
  args.set_obj(3, held3)
  let held4 = categories.as_set().as_jobject()
  args.set_obj(4, held4)
  args.set_string(5, log_tag)
  let value = m_intent_filter__match_string_string_string_uri_set_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_intent_filter__match_string_string_string_uri_set_string.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_intent_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"<init>", b"()V", false,
)

///|
/// New empty IntentFilter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#IntentFilter()>
pub fn IntentFilter::new() -> IntentFilter {
  let made = m_intent_filter__new.invoke_new_0()
  match made {
    Some(obj) => IntentFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_filter__new_intent_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"<init>", b"(Landroid/content/IntentFilter;)V",
  false,
)

///|
/// New IntentFilter containing a copy of an existing filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#IntentFilter(android.content.IntentFilter)>
pub fn[T : IsIntentFilter] IntentFilter::new_intent_filter(
  o : T,
) -> IntentFilter {
  let made = m_intent_filter__new_intent_filter.invoke_new_obj(
    o.as_intent_filter().as_jobject(),
  )
  match made {
    Some(obj) => IntentFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_filter__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// New IntentFilter that matches a single action with no data.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#IntentFilter(java.lang.String)>
pub fn IntentFilter::new_string(action : String) -> IntentFilter {
  let args = m_intent_filter__new_string.borrow_args(1)
  args.set_string(0, action)
  let made = m_intent_filter__new_string.invoke_new(args)
  args.drop_locals()
  m_intent_filter__new_string.release_args()
  match made {
    Some(obj) => IntentFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_filter__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// New IntentFilter that matches a single action and data type.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#IntentFilter(java.lang.String,%20java.lang.String)>
pub fn IntentFilter::new_string_string(
  action : String,
  data_type : String,
) -> IntentFilter raise @JniRuntime.JniError {
  let args = m_intent_filter__new_string_string.borrow_args(2)
  args.set_string(0, action)
  args.set_string(1, data_type)
  let made = m_intent_filter__new_string_string.invoke_new(args)
  args.drop_locals()
  m_intent_filter__new_string_string.release_args()
  match made {
    Some(obj) => IntentFilter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_intent_filter__paths_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"pathsIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Return an iterator over the filter's data paths.
/// signature: ()Ljava/util/Iterator<Landroid/os/PatternMatcher;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#pathsIterator()>
pub fn IntentFilter::paths_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@AndroidOs.PatternMatcher]? {
  let value = m_intent_filter__paths_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"getPriority", b"()I", false,
)

///|
/// Return the priority of this filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#getPriority()>
pub fn IntentFilter::priority(self : IntentFilter) -> Int32 {
  let value = m_intent_filter__priority.invoke_i32_0(self.0)
  value
}

///|
let m_intent_filter__read_from_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"readFromXml", b"(Lorg/xmlpull/v1/XmlPullParser;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#readFromXml(org.xmlpull.v1.XmlPullParser)>
pub fn[T : @OrgXmlpullV1.IsXmlPullParser] IntentFilter::read_from_xml(
  self : IntentFilter,
  parser : T,
) -> Unit raise @JniRuntime.JniError {
  m_intent_filter__read_from_xml.invoke_void_obj(
    self.0,
    parser.as_xml_pull_parser().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_intent_filter__scheme_specific_parts_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"schemeSpecificPartsIterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// Return an iterator over the filter's data scheme specific parts.
/// signature: ()Ljava/util/Iterator<Landroid/os/PatternMatcher;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#schemeSpecificPartsIterator()>
pub fn IntentFilter::scheme_specific_parts_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@AndroidOs.PatternMatcher]? {
  let value = m_intent_filter__scheme_specific_parts_iterator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__schemes_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"schemesIterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// Return an iterator over the filter's data schemes.
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#schemesIterator()>
pub fn IntentFilter::schemes_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_intent_filter__schemes_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__set_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"setPriority", b"(I)V", false,
)

///|
/// Modify priority of this filter.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#setPriority(int)>
pub fn IntentFilter::set_priority(
  self : IntentFilter,
  priority : Int32,
) -> Unit {
  m_intent_filter__set_priority.invoke_void_i32(self.0, priority)
}

///|
let m_intent_filter__types_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"typesIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Return an iterator over the filter's data types.
/// signature: ()Ljava/util/Iterator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#typesIterator()>
pub fn IntentFilter::types_iterator(
  self : IntentFilter,
) -> @JavaUtil.Iterator[@JavaLang.JString]? {
  let value = m_intent_filter__types_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_intent_filter__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IntentFilter::write_to_parcel(
  self : IntentFilter,
  dest : T,
  flags : Int32,
) -> Unit {
  m_intent_filter__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_intent_filter__write_to_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentFilter", b"writeToXml", b"(Lorg/xmlpull/v1/XmlSerializer;)V",
  false,
)

///|
/// Write the contents of the IntentFilter as an XML stream.
/// Docs: <https://developer.android.com/reference/android/content/IntentFilter#writeToXml(org.xmlpull.v1.XmlSerializer)>
pub fn[T : @OrgXmlpullV1.IsXmlSerializer] IntentFilter::write_to_xml(
  self : IntentFilter,
  serializer : T,
) -> Unit raise @JniRuntime.JniError {
  m_intent_filter__write_to_xml.invoke_void_obj(
    self.0,
    serializer.as_xml_serializer().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentFilter::cast(obj : T) -> IntentFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
