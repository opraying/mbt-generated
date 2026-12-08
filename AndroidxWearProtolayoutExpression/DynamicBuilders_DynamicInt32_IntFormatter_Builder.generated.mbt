///|
/// Builder to create `IntFormatter` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32$IntFormatter$Builder
pub struct DynamicBuilders_DynamicInt32_IntFormatter_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicInt32_IntFormatter_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicInt32_IntFormatter_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_DynamicInt32_IntFormatter_Builder {
  fn as_dynamic_builders_dynamic_int32_int_formatter_builder(Self) -> DynamicBuilders_DynamicInt32_IntFormatter_Builder
}

///|
pub impl IsDynamicBuilders_DynamicInt32_IntFormatter_Builder for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn as_dynamic_builders_dynamic_int32_int_formatter_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with IsDynamicBuilders_DynamicInt32_IntFormatter_Builder::{
  as_dynamic_builders_dynamic_int32_int_formatter_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicInt32_IntFormatter_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInt32_IntFormatter_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter.Builder#build()>
pub fn DynamicBuilders_DynamicInt32_IntFormatter_Builder::build(
  self : DynamicBuilders_DynamicInt32_IntFormatter_Builder,
) -> DynamicBuilders_DynamicInt32_IntFormatter {
  let value = m_dynamic_builders_dynamic_int32_int_formatter_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32_IntFormatter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_DynamicInt32_IntFormatter::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter.Builder#Builder()>
pub fn DynamicBuilders_DynamicInt32_IntFormatter_Builder::new() -> DynamicBuilders_DynamicInt32_IntFormatter_Builder {
  let made = m_dynamic_builders_dynamic_int32_int_formatter_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter_builder__set_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder",
  b"setGroupingUsed", b"(Z)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder;",
  false,
)

///|
/// Sets whether grouping is used for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter.Builder#setGroupingUsed(boolean)>
pub fn DynamicBuilders_DynamicInt32_IntFormatter_Builder::set_grouping_used(
  self : DynamicBuilders_DynamicInt32_IntFormatter_Builder,
  grouping_used : Bool,
) -> DynamicBuilders_DynamicInt32_IntFormatter_Builder {
  let args = m_dynamic_builders_dynamic_int32_int_formatter_builder__set_grouping_used.borrow_args(
    1,
  )
  args.set_bool(0, grouping_used)
  let value = m_dynamic_builders_dynamic_int32_int_formatter_builder__set_grouping_used.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32_int_formatter_builder__set_grouping_used.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32_int_formatter_builder__set_min_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder",
  b"setMinIntegerDigits", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter$Builder;",
  false,
)

///|
/// Sets minimum number of integer digits for the formatter.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.IntFormatter.Builder#setMinIntegerDigits(int)>
pub fn DynamicBuilders_DynamicInt32_IntFormatter_Builder::set_min_integer_digits(
  self : DynamicBuilders_DynamicInt32_IntFormatter_Builder,
  min_integer_digits : Int32,
) -> DynamicBuilders_DynamicInt32_IntFormatter_Builder {
  let value = m_dynamic_builders_dynamic_int32_int_formatter_builder__set_min_integer_digits.invoke_obj_i32(
    self.0,
    min_integer_digits,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_DynamicInt32_IntFormatter_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicInt32_IntFormatter_Builder::cast(
  obj : T,
) -> DynamicBuilders_DynamicInt32_IntFormatter_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
