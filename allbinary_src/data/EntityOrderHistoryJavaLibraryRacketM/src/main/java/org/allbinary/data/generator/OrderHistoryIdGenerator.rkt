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
;; package org.allbinary.data.generator

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./UniqueIdGenerator.rkt")
(lazy-require ["../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./UniqueIdGenerator.rkt"))

(define OrderHistoryIdGenerator%
  (class UniqueIdGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.generator.OrderHistoryIdGenerator")
    (field [f_IDFILE JR.null])))
(define (OrderHistoryIdGenerator.jclassValue) OrderHistoryIdGenerator%)
(JR.registerType "OrderHistoryIdGenerator" OrderHistoryIdGenerator%)

(JR.registerClass! OrderHistoryIdGenerator% UniqueIdGenerator% #f)

(define (OrderHistoryIdGenerator.jinit_0 this)
  (UniqueIdGenerator.jinit_0 this)
    (set-field! f_IDFILE this "orderhistoryId")
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IDFILE this))
        (JR.send _stringBuffer jm_append_1 (UniqueIdGenerator.jstatic_EXT))
        (send this jm_setFile_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_IDFILE this)))))
(define (OrderHistoryIdGenerator.jnew_0)
  (JR.clinitChain UniqueIdGenerator%)
  (define this (new OrderHistoryIdGenerator% [jclass "OrderHistoryIdGenerator"]))
  (OrderHistoryIdGenerator.jinit_0 this)
  this)



