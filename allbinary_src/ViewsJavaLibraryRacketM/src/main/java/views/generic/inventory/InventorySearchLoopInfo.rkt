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
;; package views.generic.inventory

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define InventorySearchLoopInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "views.generic.inventory.InventorySearchLoopInfo")
    (field [f_lastPage 0])
    (field [f_currentPage 0])
    (field [f_numberOfResultsOnCurrentPage 0])
    (field [f_numberOfResults 0])
    (field [f_CURRENT JR.null])
    (field [f_NUM JR.null])
    (field [f_LAST JR.null])
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CURRENT this))
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_currentPage this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NUM this))
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_numberOfResults this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LAST this))
        (JR.send _stringBuffer jm_appendint_1 (JR.get-field f_lastPage this))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (InventorySearchLoopInfo.jclassValue) InventorySearchLoopInfo%)
(JR.registerType "InventorySearchLoopInfo" InventorySearchLoopInfo%)

(define (InventorySearchLoopInfo.jinit_0 this)
    (set-field! f_lastPage this (JR.i32 (- 1)))
    (set-field! f_currentPage this (JR.i32 (- 1)))
    (set-field! f_numberOfResultsOnCurrentPage this 0)
    (set-field! f_numberOfResults this 0)
    (set-field! f_CURRENT this "current: ")
    (set-field! f_NUM this " num: ")
    (set-field! f_LAST this " last: ")
  (void))
(define (InventorySearchLoopInfo.jnew_0)
  (define this (new InventorySearchLoopInfo% [jclass "InventorySearchLoopInfo"]))
  (InventorySearchLoopInfo.jinit_0 this)
  this)



