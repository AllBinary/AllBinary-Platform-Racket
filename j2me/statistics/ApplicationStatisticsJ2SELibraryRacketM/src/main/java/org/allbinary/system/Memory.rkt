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
;; package org.allbinary.system

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Runtime.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

;ActualPlatform
(define Memory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.system.Memory")))
(define (Memory.jclassValue) Memory%)
(JR.registerType "Memory" Memory%)

(define (Memory.jinit_0 this)
  (void))
(define (Memory.jnew_0)
  (define this (new Memory% [jclass "Memory"]))
  (Memory.jinit_0 this)
  this)

(define (Memory.jm_getInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "Memory: Free: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send (Runtime.jm_getRuntime_0) jm_freeMemory_0))
        (JR.send _stringBuffer jm_append_1 " Max: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send (Runtime.jm_getRuntime_0) jm_maxMemory_0))
        (JR.send _stringBuffer jm_append_1 " Total: ")
        (JR.send _stringBuffer jm_appendlong_1 (JR.send (Runtime.jm_getRuntime_0) jm_totalMemory_0))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))



