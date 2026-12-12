#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.util

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/System.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./ArrayUtil.rkt" (ArrayUtil.jm_getInstance_0)])
(lazy-require ["./BasicArrayListS.rkt" (BasicArrayListS.jnew_1)])
(provide (all-defined-out))

;This is a very fast and simple resizable list.
(define BasicArrayList%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.BasicArrayList")
    (field [f_arrayUtil JR.null])
    (field [f_objectArray JR.null])
    (field [f_currentIndex 0])
    (define/public (jm_addAt_2 _index _element)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (when (or (> _index (JR.get-field f_currentIndex this)) (< _index 0))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _index)
            (JR.send _stringBuffer jm_append_1 (BasicArrayList.jstatic_SIZE))
            (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_currentIndex this))
            (raise (JR.newException "IndexOutOfBoundsException" (JR.send _stringBuffer jm_toString_0)))))
        (JR.send this jm_ensureCapacity_1 (JR.i32 (+ (JR.get-field f_currentIndex this) 1)))
        (JR.arraycopy (JR.get-field f_objectArray this) _index (JR.get-field f_objectArray this) (JR.i32 (+ _index 1)) (JR.i32 (- (JR.get-field f_currentIndex this) _index)))
        (vector-set! (JR.get-field f_objectArray this) _index _element)
        (JR.set-field! f_currentIndex this (JR.i32 (+ (JR.get-field f_currentIndex this) 1))))))
    (define/public (jm_add_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send this jm_ensureCapacity_1 (JR.i32 (+ (JR.get-field f_currentIndex this) 1)))
        (vector-set! (JR.get-field f_objectArray this) (let ([jvalue (JR.get-field f_currentIndex this)]) (JR.set-field! f_currentIndex this (JR.i32 (+ (JR.get-field f_currentIndex this) 1))) jvalue) _anyType)
        (jreturn #t))))
    (define/public (jm_removeAt_1 _index)
    (let ([_stringBuffer JR.null][_oldValue JR.null][_numMoved JR.null])
      (let/ec jreturn
        (when (>= _index (JR.get-field f_currentIndex this))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _index)
            (JR.send _stringBuffer jm_append_1 (BasicArrayList.jstatic_SIZE))
            (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_currentIndex this))
            (raise (JR.newException "IndexOutOfBoundsException" (JR.send _stringBuffer jm_toString_0)))))
        (set! _oldValue (vector-ref (JR.get-field f_objectArray this) _index))
        (set! _numMoved (JR.i32 (- (JR.i32 (- (JR.get-field f_currentIndex this) _index)) 1)))
        (when (> _numMoved 0)
            (begin
            (JR.arraycopy (JR.get-field f_objectArray this) (JR.i32 (+ _index 1)) (JR.get-field f_objectArray this) _index _numMoved)))
        (vector-set! (JR.get-field f_objectArray this) (let ([jvalue (JR.i32 (- (JR.get-field f_currentIndex this) 1))]) (JR.set-field! f_currentIndex this jvalue) jvalue) JR.null)
        (jreturn _oldValue))))
    (define/public (jm_remove_1 _anyType)
    (let ([_numMoved JR.null][_index JR.null])
      (let/ec jreturn
        (if (JR.null? _anyType)
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_currentIndex this))
                    (let/ec jcontinue
                (when (JR.null? (vector-ref (JR.get-field f_objectArray this) _index))
                    (begin
                    (set! _numMoved (JR.i32 (- (JR.i32 (- (JR.get-field f_currentIndex this) _index)) 1)))
                    (when (> _numMoved 0)
                        (begin
                        (JR.arraycopy (JR.get-field f_objectArray this) (JR.i32 (+ _index 1)) (JR.get-field f_objectArray this) _index _numMoved)))
                    (vector-set! (JR.get-field f_objectArray this) (let ([jvalue (JR.i32 (- (JR.get-field f_currentIndex this) 1))]) (JR.set-field! f_currentIndex this jvalue) jvalue) JR.null)
                    (jreturn #t))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
            (begin
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_currentIndex this))
                    (let/ec jcontinue
                (when (or (eq? _anyType (vector-ref (JR.get-field f_objectArray this) _index)) (JR.equals _anyType (vector-ref (JR.get-field f_objectArray this) _index)))
                    (begin
                    (set! _numMoved (JR.i32 (- (JR.i32 (- (JR.get-field f_currentIndex this) _index)) 1)))
                    (when (> _numMoved 0)
                        (begin
                        (JR.arraycopy (JR.get-field f_objectArray this) (JR.i32 (+ _index 1)) (JR.get-field f_objectArray this) _index _numMoved)))
                    (vector-set! (JR.get-field f_objectArray this) (let ([jvalue (JR.i32 (- (JR.get-field f_currentIndex this) 1))]) (JR.set-field! f_currentIndex this jvalue) jvalue) JR.null)
                    (jreturn #t))))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (jreturn #f))))
    (define/public (jm_removeAll2_1 _list)
    (let ([_result JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _result #t)
        (set! _size (JR.send _list jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (if (JR.send this jm_remove_1 (JR.send _list jm_get_1 _index))
                (begin
                (void))
                (begin
                (set! _result #f))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _result))))
    (define/public (jm_addAll2_1 _list)
    (let ([_listSize JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_ensureCapacity_1 (JR.i32 (+ (JR.get-field f_currentIndex this) (JR.get-field f_currentIndex _list))))
        (set! _listSize (JR.get-field f_currentIndex _list))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _listSize)
                (let/ec jcontinue
            (vector-set! (JR.get-field f_objectArray this) (let ([jvalue (JR.get-field f_currentIndex this)]) (JR.set-field! f_currentIndex this (JR.i32 (+ (JR.get-field f_currentIndex this) 1))) jvalue) (vector-ref (JR.get-field f_objectArray _list) _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_addAllList_1 _list)
    (let ([_newObjectArray JR.null])
      (let/ec jreturn
        (set! _newObjectArray (JR.send _list jm_toArray_0))
        (jreturn (JR.send this jm_addAll_1 _newObjectArray)))))
    (define/public (jm_addAll_1 _newObjectArray)
    (let ([_numSize JR.null])
      (let/ec jreturn
        (set! _numSize (JR.length _newObjectArray))
        (JR.send this jm_ensureCapacity_1 (JR.i32 (+ (JR.get-field f_currentIndex this) _numSize)))
        (JR.arraycopy _newObjectArray 0 (JR.get-field f_objectArray this) (JR.get-field f_currentIndex this) _numSize)
        (JR.set-field! f_currentIndex this (JR.i32 (+ (JR.get-field f_currentIndex this) _numSize)))
        (jreturn (not (= _numSize 0))))))
    (define/public (jm_ensureCapacity_1 _minSize)
    (let ([_oldCapacity JR.null][_newCapacity JR.null])
      (let/ec jreturn
        (set! _oldCapacity (JR.length (JR.get-field f_objectArray this)))
        (when (> _minSize _oldCapacity)
            (begin
            (set! _newCapacity (JR.i32 (+ (arithmetic-shift (JR.i32 (* _oldCapacity 3)) (- (bitwise-and 1 31))) 1)))
            (when (< _newCapacity _minSize)
                (begin
                (set! _newCapacity _minSize)))
            (JR.set-field! f_objectArray this (JR.send (JR.get-field f_arrayUtil this) jm_copyOf_2 (JR.get-field f_objectArray this) _newCapacity)))))))
    (define/public (jm_trimToSize_0)
    (let ([_oldCapacity JR.null])
      (let/ec jreturn
        (set! _oldCapacity (JR.length (JR.get-field f_objectArray this)))
        (when (< (JR.get-field f_currentIndex this) _oldCapacity)
            (begin
            (JR.set-field! f_objectArray this (JR.send (JR.get-field f_arrayUtil this) jm_copyOf_2 (JR.get-field f_objectArray this) (JR.get-field f_currentIndex this))))))))
    (define/public (jm_indexOf_1 _anyType)
    (let ([_i JR.null])
      (let/ec jreturn
        (if (JR.null? _anyType)
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_currentIndex this))
                    (let/ec jcontinue
                (when (JR.null? (vector-ref (JR.get-field f_objectArray this) _i))
                    (begin
                    (jreturn _i))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_currentIndex this))
                    (let/ec jcontinue
                (when (JR.equals _anyType (vector-ref (JR.get-field f_objectArray this) _i))
                    (begin
                    (jreturn _i))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_lastIndexOf_1 _anyType)
    (let ([_i JR.null])
      (let/ec jreturn
        (if (JR.null? _anyType)
            (begin
            (begin
                (set! _i (JR.i32 (- (JR.get-field f_currentIndex this) 1)))
                (let/ec jbreak (let jloop () (when (>= _i 0)
                    (let/ec jcontinue
                (when (JR.null? (vector-ref (JR.get-field f_objectArray this) _i))
                    (begin
                    (jreturn _i))))
                    (set! _i (JR.i32 (- _i 1))) (jloop))))))
            (begin
            (begin
                (set! _i (JR.i32 (- (JR.get-field f_currentIndex this) 1)))
                (let/ec jbreak (let jloop () (when (>= _i 0)
                    (let/ec jcontinue
                (when (JR.equals _anyType (vector-ref (JR.get-field f_objectArray this) _i))
                    (begin
                    (jreturn _i))))
                    (set! _i (JR.i32 (- _i 1))) (jloop)))))))
        (jreturn (JR.i32 (- 1))))))
    (define/public (jm_get_1 _index)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (when (>= _index (JR.get-field f_currentIndex this))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _index)
            (JR.send _stringBuffer jm_append_1 (BasicArrayList.jstatic_SIZE))
            (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_currentIndex this))
            (raise (JR.newException "IndexOutOfBoundsException" (JR.send _stringBuffer jm_toString_0)))))
        (jreturn (vector-ref (JR.get-field f_objectArray this) _index)))))
    (define/public (jm_set_2 _index _element)
    (let ([_stringBuffer JR.null][_oldValue JR.null])
      (let/ec jreturn
        (when (>= _index (JR.get-field f_currentIndex this))
            (begin
            (set! _stringBuffer (StringMaker.jnew_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0)))
            (JR.send _stringBuffer jm_appendint_1 _index)
            (JR.send _stringBuffer jm_append_1 (BasicArrayList.jstatic_SIZE))
            (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_currentIndex this))
            (raise (JR.newException "IndexOutOfBoundsException" (JR.send _stringBuffer jm_toString_0)))))
        (set! _oldValue (vector-ref (JR.get-field f_objectArray this) _index))
        (vector-set! (JR.get-field f_objectArray this) _index _element)
        (jreturn _oldValue))))
    (define/public (jm_clear_0)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_currentIndex this))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_objectArray this) _i JR.null))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_currentIndex this 0))))
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_currentIndex this)))))
    (define/public (jm_isEmpty_0)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_currentIndex this) 0)))))
    (define/public (jm_contains_1 _anyType)
    (let ()
      (let/ec jreturn
        (jreturn (>= (JR.send this jm_indexOf_1 _anyType) 0)))))
    (define/public (jm_toArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_arrayUtil this) jm_copyOf_2 (JR.get-field f_objectArray this) (JR.get-field f_currentIndex this))))))
    (define/public (jm_toArrayType_1 _objectArray)
    (let ()
      (let/ec jreturn
        (when (< (JR.length _objectArray) (JR.get-field f_currentIndex this))
            (begin
            (jreturn (JR.send (JR.get-field f_arrayUtil this) jm_copyOfType_3 (JR.get-field f_objectArray this) (JR.get-field f_currentIndex this) (JR.javaClass _objectArray)))))
        (JR.arraycopy (JR.get-field f_objectArray this) 0 _objectArray 0 (JR.get-field f_currentIndex this))
        (when (> (JR.length _objectArray) (JR.get-field f_currentIndex this))
            (begin
            (vector-set! _objectArray (JR.get-field f_currentIndex this) JR.null)))
        (jreturn _objectArray))))
    (define/public (jm_clone_0)
    (let ([_size JR.null][_list JR.null][_anyType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send this jm_size_0))
        (set! _list (BasicArrayListS.jnew_1 _size))
        (set! _anyType JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _anyType (vector-ref (JR.get-field f_objectArray this) _index))
            (JR.send _list jm_add_1 _anyType))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _list))))
    (define/override (jm_toString_0)
    (let ([_COMMA_SEP JR.null][_stringBuffer JR.null][_index JR.null])
      (let/ec jreturn
        (set! _COMMA_SEP (JR.get-field f_COMMA_SEP (CommonSeps.jm_getInstance_0)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.get-field f_currentIndex this))
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 (JR.toString (vector-ref (JR.get-field f_objectArray this) _index)))
            (JR.send _stringBuffer jm_append_1 _COMMA_SEP))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (BasicArrayList.jclassValue) BasicArrayList%)
(JR.registerType "BasicArrayList" BasicArrayList%)

(define BasicArrayList.jcell_SIZE 'jnone)
(define (BasicArrayList.jstatic_SIZE)
  (when (eq? BasicArrayList.jcell_SIZE 'jnone) (set! BasicArrayList.jcell_SIZE ", Size: "))
  BasicArrayList.jcell_SIZE)
(define (BasicArrayList.jsetstatic_SIZE value) (set! BasicArrayList.jcell_SIZE value))

(define (BasicArrayList.jinit_1 this _objectArray)
    (JR.set-field! f_arrayUtil this (ArrayUtil.jm_getInstance_0))
    
    (JR.set-field! f_currentIndex this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_objectArray this _objectArray))))
(define (BasicArrayList.jnew_1 _objectArray)
  (define this (new BasicArrayList% [jclass "BasicArrayList"]))
  (BasicArrayList.jinit_1 this _objectArray)
  this)



