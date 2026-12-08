///|
/// `Modifiers` that can be used with androidx.wear.protolayout.LayoutElementBuilders.Span} elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers>
/// java: androidx.wear.protolayout.ModifiersBuilders$SpanModifiers
pub struct ModifiersBuilders_SpanModifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SpanModifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SpanModifiers with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SpanModifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SpanModifiers with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers")
}

///|
pub impl Eq for ModifiersBuilders_SpanModifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SpanModifiers with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SpanModifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SpanModifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SpanModifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SpanModifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SpanModifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SpanModifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SpanModifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SpanModifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SpanModifiers {
  fn as_modifiers_builders_span_modifiers(Self) -> ModifiersBuilders_SpanModifiers
}

///|
pub impl IsModifiersBuilders_SpanModifiers for ModifiersBuilders_SpanModifiers with fn as_modifiers_builders_span_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SpanModifiers with IsModifiersBuilders_SpanModifiers::{
  as_modifiers_builders_span_modifiers,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SpanModifiers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SpanModifiers with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_span_modifiers__clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers", b"getClickable",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$Clickable;", false,
)

///|
/// Gets allows its wrapped element to have actions associated with it, which will be executed when the element is tapped.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers#getClickable()>
pub fn ModifiersBuilders_SpanModifiers::clickable(
  self : ModifiersBuilders_SpanModifiers,
) -> ModifiersBuilders_Clickable? {
  let value = m_modifiers_builders_span_modifiers__clickable.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Clickable::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_span_modifiers__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers#getFingerprint()>
pub fn ModifiersBuilders_SpanModifiers::fingerprint(
  self : ModifiersBuilders_SpanModifiers,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_span_modifiers__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_span_modifiers__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$SpanModifiers;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$SpanModifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.SpanModifiers,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_SpanModifiers,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_SpanModifiers::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_SpanModifiers {
  let args = m_modifiers_builders_span_modifiers__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_span_modifiers().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_span_modifiers__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_span_modifiers__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SpanModifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_SpanModifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_span_modifiers__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$SpanModifiers;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers#toProto()>
pub fn ModifiersBuilders_SpanModifiers::to_proto(
  self : ModifiersBuilders_SpanModifiers,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_SpanModifiers {
  let value = m_modifiers_builders_span_modifiers__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_SpanModifiers::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_SpanModifiers::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_span_modifiers__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SpanModifiers", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SpanModifiers#toString()>
pub fn ModifiersBuilders_SpanModifiers::to_string_(
  self : ModifiersBuilders_SpanModifiers,
) -> String {
  let value = m_modifiers_builders_span_modifiers__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SpanModifiers::cast(
  obj : T,
) -> ModifiersBuilders_SpanModifiers? {
  @JniRuntime.cast(obj.as_jobject())
}
