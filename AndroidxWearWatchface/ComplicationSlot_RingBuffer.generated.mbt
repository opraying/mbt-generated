///|
/// signature: Ljava/lang/Object;Ljava/lang/Iterable<Landroidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry;>;Lkotlin/jvm/internal/markers/KMappedMarker;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.RingBuffer>
/// java: androidx.wear.watchface.ComplicationSlot$RingBuffer
pub struct ComplicationSlot_RingBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_RingBuffer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_RingBuffer with fn from_jobject(
  obj,
) {
  ComplicationSlot_RingBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_RingBuffer with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot$RingBuffer")
}

///|
pub impl Eq for ComplicationSlot_RingBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot_RingBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot_RingBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot_RingBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot_RingBuffer with Eq::{equal, not_equal}

///|
pub extend ComplicationSlot_RingBuffer with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlot_RingBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlot_RingBuffer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlot_RingBuffer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot_RingBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlot_RingBuffer {
  fn as_complication_slot_ring_buffer(Self) -> ComplicationSlot_RingBuffer
}

///|
pub impl IsComplicationSlot_RingBuffer for ComplicationSlot_RingBuffer with fn as_complication_slot_ring_buffer(
  self,
) {
  self
}

///|
pub extend ComplicationSlot_RingBuffer with IsComplicationSlot_RingBuffer::{
  as_complication_slot_ring_buffer,
}

///|
pub impl @JavaLang.IsIterable for ComplicationSlot_RingBuffer with fn as_iterable(
  self,
) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_RingBuffer with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for ComplicationSlot_RingBuffer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_RingBuffer with @JavaLang.IsObject::{as_object}

///|
pub impl @KotlinJvmInternalMarkers.IsKMappedMarker for ComplicationSlot_RingBuffer with fn as_k_mapped_marker(
  self,
) {
  @KotlinJvmInternalMarkers.KMappedMarker::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_RingBuffer with @KotlinJvmInternalMarkers.IsKMappedMarker::{
  as_k_mapped_marker,
}

///|
let m_complication_slot_ring_buffer__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$RingBuffer", b"iterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// signature: ()Ljava/util/Iterator<Landroidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.RingBuffer#iterator()>
pub fn ComplicationSlot_RingBuffer::iterator(
  self : ComplicationSlot_RingBuffer,
) -> @JavaUtil.Iterator[ComplicationSlot_ComplicationDataHistoryEntry] {
  let value = m_complication_slot_ring_buffer__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Iterator::from_jobject(obj)
  }
}

///|
let m_complication_slot_ring_buffer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$RingBuffer", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.RingBuffer#RingBuffer(int)>
pub fn ComplicationSlot_RingBuffer::new(
  size : Int32,
) -> ComplicationSlot_RingBuffer {
  let made = m_complication_slot_ring_buffer__new.invoke_new_i32(size)
  match made {
    Some(obj) => ComplicationSlot_RingBuffer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlot_RingBuffer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_slot_ring_buffer__push : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$RingBuffer", b"push", b"(Landroidx/wear/watchface/ComplicationSlot$ComplicationDataHistoryEntry;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.RingBuffer#push(androidx.wear.watchface.ComplicationSlot.ComplicationDataHistoryEntry)>
pub fn[T : IsComplicationSlot_ComplicationDataHistoryEntry] ComplicationSlot_RingBuffer::push(
  self : ComplicationSlot_RingBuffer,
  entry : T,
) -> Unit {
  m_complication_slot_ring_buffer__push.invoke_void_obj(
    self.0,
    entry.as_complication_slot_complication_data_history_entry().as_jobject(),
  )
}

///|
let m_complication_slot_ring_buffer__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$RingBuffer", b"getSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.RingBuffer#getSize()>
pub fn ComplicationSlot_RingBuffer::size(
  self : ComplicationSlot_RingBuffer,
) -> Int32 {
  let value = m_complication_slot_ring_buffer__size.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot_RingBuffer::cast(
  obj : T,
) -> ComplicationSlot_RingBuffer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] ComplicationSlot_RingBuffer::for_each(
  self : ComplicationSlot_RingBuffer,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[ComplicationSlot_ComplicationDataHistoryEntry] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `ComplicationSlot_ComplicationDataHistoryEntry?` (`None` for Java `null`).
pub fn ComplicationSlot_RingBuffer::iter(
  self : ComplicationSlot_RingBuffer,
) -> Iter[ComplicationSlot_ComplicationDataHistoryEntry?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) =>
        Some(ComplicationSlot_ComplicationDataHistoryEntry::from_jobject(x))
    }
  })
}
