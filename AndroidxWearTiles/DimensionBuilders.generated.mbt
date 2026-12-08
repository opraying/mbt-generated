///|
/// Builders for dimensions for layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders>
/// java: androidx.wear.tiles.DimensionBuilders
pub struct DimensionBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders with fn from_jobject(obj) {
  DimensionBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for DimensionBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/DimensionBuilders")
}

///|
pub impl Eq for DimensionBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DimensionBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DimensionBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DimensionBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DimensionBuilders with Eq::{equal, not_equal}

///|
pub extend DimensionBuilders with Hash::{hash_combine, hash}

///|
pub extend DimensionBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for DimensionBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DimensionBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DimensionBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsDimensionBuilders {
  fn as_dimension_builders(Self) -> DimensionBuilders
}

///|
pub impl IsDimensionBuilders for DimensionBuilders with fn as_dimension_builders(
  self,
) {
  self
}

///|
pub extend DimensionBuilders with IsDimensionBuilders::{as_dimension_builders}

///|
pub impl @JavaLang.IsObject for DimensionBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DimensionBuilders with @JavaLang.IsObject::{as_object}

///|
let m_dimension_builders__degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"degrees", b"(F)Landroidx/wear/tiles/DimensionBuilders$DegreesProp;",
  true,
)

///|
/// Shortcut for building an `DegreesProp` using a measurement in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#degrees(float)>
pub fn DimensionBuilders::degrees(
  value_degrees : Float,
) -> DimensionBuilders_DegreesProp {
  let args = m_dimension_builders__degrees.borrow_args(1)
  args.set_f32(0, value_degrees)
  let value = m_dimension_builders__degrees.invoke_static_obj(args)
  m_dimension_builders__degrees.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"dp", b"(F)Landroidx/wear/tiles/DimensionBuilders$DpProp;",
  true,
)

///|
/// Shortcut for building a `DpProp` using a measurement in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#dp(float)>
pub fn DimensionBuilders::dp(value_dp : Float) -> DimensionBuilders_DpProp {
  let args = m_dimension_builders__dp.borrow_args(1)
  args.set_f32(0, value_dp)
  let value = m_dimension_builders__dp.invoke_static_obj(args)
  m_dimension_builders__dp.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DpProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__em : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"em", b"(F)Landroidx/wear/tiles/DimensionBuilders$EmProp;",
  true,
)

///|
/// Shortcut for building a `EmProp` using a measurement in EM.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#em(float)>
pub fn DimensionBuilders::em(value_em : Float) -> DimensionBuilders_EmProp {
  let args = m_dimension_builders__em.borrow_args(1)
  args.set_f32(0, value_em)
  let value = m_dimension_builders__em.invoke_static_obj(args)
  m_dimension_builders__em.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_EmProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__em_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"em", b"(I)Landroidx/wear/tiles/DimensionBuilders$EmProp;",
  true,
)

///|
/// Shortcut for building a `EmProp` using a measurement in EM.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#em(int)>
pub fn DimensionBuilders::em_int(value_em : Int32) -> DimensionBuilders_EmProp {
  let value = m_dimension_builders__em_int.invoke_static_obj_i32(value_em)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_EmProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_EmProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__expand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"expand", b"()Landroidx/wear/tiles/DimensionBuilders$ExpandedDimensionProp;",
  true,
)

///|
/// Shortcut for building an `ExpandedDimensionProp` that will expand to the size of its parent.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#expand()>
pub fn DimensionBuilders::expand() -> DimensionBuilders_ExpandedDimensionProp {
  let value = m_dimension_builders__expand.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_ExpandedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_ExpandedDimensionProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__sp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"sp", b"(F)Landroidx/wear/tiles/DimensionBuilders$SpProp;",
  true,
)

///|
/// Shortcut for building a `SpProp` using a measurement in SP.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#sp(float)>
pub fn DimensionBuilders::sp(value_sp : Float) -> DimensionBuilders_SpProp {
  let args = m_dimension_builders__sp.borrow_args(1)
  args.set_f32(0, value_sp)
  let value = m_dimension_builders__sp.invoke_static_obj(args)
  m_dimension_builders__sp.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_SpProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_SpProp::from_jobject(obj)
  }
}

///|
let m_dimension_builders__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/DimensionBuilders", b"wrap", b"()Landroidx/wear/tiles/DimensionBuilders$WrappedDimensionProp;",
  true,
)

///|
/// Shortcut for building an `WrappedDimensionProp` that will shrink to the size of its children.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/DimensionBuilders#wrap()>
pub fn DimensionBuilders::wrap() -> DimensionBuilders_WrappedDimensionProp {
  let value = m_dimension_builders__wrap.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_WrappedDimensionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DimensionBuilders_WrappedDimensionProp::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DimensionBuilders::cast(
  obj : T,
) -> DimensionBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
