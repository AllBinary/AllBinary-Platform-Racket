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
;; package org.allbinary.util

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../org/allbinary/string/CommonLabels.rkt" (CommonLabels.jm_getInstance_0)])
(provide (all-defined-out))

(define CircularIndexUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.util.CircularIndexUtil")
    (field [f_index 0])
    (field [f_lastIndex 0])
    (field [f_size 0])
    (define/public (jm_next_0)
    (let ()
      (let/ec jreturn
        (if (>= (JR.get-field f_index this) (JR.get-field f_lastIndex this))
            (begin
            (JR.set-field! f_index this 0))
            (begin
            (JR.set-field! f_index this (JR.i32 (+ (JR.get-field f_index this) 1)))))
        (jreturn (JR.get-field f_index this)))))
    (define/public (jm_previous_0)
    (let ()
      (let/ec jreturn
        (if (< (JR.get-field f_index this) 1)
            (begin
            (JR.set-field! f_index this (JR.get-field f_lastIndex this)))
            (begin
            (JR.set-field! f_index this (JR.i32 (- (JR.get-field f_index this) 1)))))
        (jreturn (JR.get-field f_index this)))))
    (define/public (jm_setIndex_1 _index)
    (let ()
      (let/ec jreturn
        (when (> _index (JR.get-field f_lastIndex this))
            (begin
            (jreturn (void))))
        (JR.set-field! f_index this _index))))
    (define/public (jm_getIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_index this)))))
    (define/public (jm_setSize_1 _size)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_size this _size)
        (JR.set-field! f_lastIndex this (JR.i32 (- _size 1)))
        (JR.set-field! f_index this 0))))
    (define/public (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_size this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_INDEX_LABEL (CommonLabels.jm_getInstance_0))) jm_appendint_1 (JR.get-field f_index this)) jm_append_1 "lastIndex: ") jm_appendint_1 (JR.get-field f_lastIndex this)) jm_append_1 "size: ") jm_appendint_1 (JR.get-field f_size this)) jm_toString_0)))))))
(define (CircularIndexUtil.jclassValue) CircularIndexUtil%)
(JR.registerType "CircularIndexUtil" CircularIndexUtil%)

(define CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL 'jnone)
(define (CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL)
  (when (eq? CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL 'jnone) (set! CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL (CircularIndexUtil.jnew_2 0 0)))
  CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL)
(define (CircularIndexUtil.jsetstatic_NULL_CIRCULAR_INDEX_UTIL value) (set! CircularIndexUtil.jcell_NULL_CIRCULAR_INDEX_UTIL value))

(define (CircularIndexUtil.jinit_2 this _index _size)
    (set-field! f_index this 0)
    (set-field! f_lastIndex this 0)
    (set-field! f_size this 0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setSize_1 _size)
        (JR.send this jm_setIndex_1 _index))))
(define (CircularIndexUtil.jnew_2 _index _size)
  (define this (new CircularIndexUtil% [jclass "CircularIndexUtil"]))
  (CircularIndexUtil.jinit_2 this _index _size)
  this)

(define (CircularIndexUtil.jm_createInstance_1 _max)
    (let ()
      (let/ec jreturn
        (jreturn (CircularIndexUtil.jnew_2 0 _max)))))

(define (CircularIndexUtil.jm_createInstanceAt_2 _index _max)
    (let ()
      (let/ec jreturn
        (jreturn (CircularIndexUtil.jnew_2 _index _max)))))



