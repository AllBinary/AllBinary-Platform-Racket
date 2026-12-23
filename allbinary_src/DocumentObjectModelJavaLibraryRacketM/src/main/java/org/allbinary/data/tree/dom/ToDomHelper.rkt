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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ToDomHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.ToDomHelper")))
(define (ToDomHelper.jclassValue) ToDomHelper%)
(JR.registerType "ToDomHelper" ToDomHelper%)

(define (ToDomHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ToDomHelper.jnew_0)
  (define this (new ToDomHelper% [jclass "ToDomHelper"]))
  (ToDomHelper.jinit_0 this)
  this)

(define (ToDomHelper.jm_convertNull_1 _value)
    (let ()
      (let/ec jreturn
        (when (JR.null? _value)
            (begin
            (set! _value (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
        (jreturn _value))))



