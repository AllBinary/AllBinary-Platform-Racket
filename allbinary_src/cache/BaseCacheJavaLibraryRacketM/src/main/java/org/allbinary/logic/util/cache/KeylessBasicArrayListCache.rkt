#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.logic.util.cache

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./IndexedBasicArrayListCache.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListUtil.rkt" (BasicArrayListUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./IndexedBasicArrayListCache.rkt"))

(define KeylessBasicArrayListCache%
  (class IndexedBasicArrayListCache%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.util.cache.KeylessBasicArrayListCache")
    (field [f_logUtil JR.null])
    (field [f_basicArrayListUtil JR.null])
    (define/public (jm_get_0)
    (let ([_list JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET (JR.get-field f_commonStrings this)) _e)
            (jreturn (JR.send (JR.get-field f_basicArrayListUtil this) jm_getImmutableInstance_0))))])
            (when (>= (JR.get-field f_index this) (JR.send (JR.get-field f_list this) jm_size_0))
                (begin
                (JR.send this jm_addDefault_0)))
            (set! _list (JR.send this jm_getAt_1 (let ([jvalue (JR.get-field f_index this)]) (JR.set-field! f_index this (JR.i32 (+ (JR.get-field f_index this) 1))) jvalue)))
            (jreturn _list)))))
    (define/override (jm_clear_0)
    (let ([_basicArrayList JR.null][_index JR.null])
      (let/ec jreturn
        (super jm_clear_0)
        (set! _basicArrayList JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.get-field f_list this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (set! _basicArrayList (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
            (JR.send _basicArrayList jm_clear_0))
                (set! _index (JR.i32 (- _index 1))) (jloop))))))))
    (define/override (jm_log_0)
    (let ([_stringBuffer JR.null][_S_LABEL JR.null][_basicArrayList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "S: ")
        (JR.send _stringBuffer jm_appendint_1 (JR.send (JR.get-field f_list this) jm_size_0))
        (set! _S_LABEL " s: ")
        (set! _basicArrayList JR.null)
        (begin
            (set! _index (JR.i32 (- (JR.send (JR.get-field f_list this) jm_size_0) 1)))
            (let/ec jbreak (let jloop () (when (>= _index 0)
                (let/ec jcontinue
            (JR.send _stringBuffer jm_append_1 _S_LABEL)
            (set! _basicArrayList (vector-ref (JR.get-field f_objectArray (JR.get-field f_list this)) _index))
            (JR.send _stringBuffer jm_appendint_1 (JR.send _basicArrayList jm_size_0)))
                (set! _index (JR.i32 (- _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (KeylessBasicArrayListCache.jclassValue) KeylessBasicArrayListCache%)
(JR.registerType "KeylessBasicArrayListCache" KeylessBasicArrayListCache%)

(JR.registerClass! KeylessBasicArrayListCache% IndexedBasicArrayListCache% #f)

(define (KeylessBasicArrayListCache.jinit_0 this)
  (IndexedBasicArrayListCache.jinit_0 this)
    (JR.set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (JR.set-field! f_basicArrayListUtil this (BasicArrayListUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (KeylessBasicArrayListCache.jnew_0)
  (JR.clinitChain IndexedBasicArrayListCache%)
  (define this (new KeylessBasicArrayListCache% [jclass "KeylessBasicArrayListCache"]))
  (KeylessBasicArrayListCache.jinit_0 this)
  this)



