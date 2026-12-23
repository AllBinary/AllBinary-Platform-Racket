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
;; package org.allbinary.business.init.db

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./DbInitInfo.rkt")
(provide (all-defined-out))
(provide (all-from-out "./DbInitInfo.rkt"))

(define InventoryDbInitInfo%
  (class DbInitInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.InventoryDbInitInfo")))
(define (InventoryDbInitInfo.jclassValue) InventoryDbInitInfo%)
(JR.registerType "InventoryDbInitInfo" InventoryDbInitInfo%)

(JR.registerClass! InventoryDbInitInfo% DbInitInfo% #f)

(define InventoryDbInitInfo.jcell_INITFILE 'jnone)
(define (InventoryDbInitInfo.jstatic_INITFILE)
  (when (eq? InventoryDbInitInfo.jcell_INITFILE 'jnone) (set! InventoryDbInitInfo.jcell_INITFILE "inventorydbinitdata.dat"))
  InventoryDbInitInfo.jcell_INITFILE)
(define (InventoryDbInitInfo.jsetstatic_INITFILE value)
  (JR.clinitChain DbInitInfo%) (set! InventoryDbInitInfo.jcell_INITFILE value))

(define (InventoryDbInitInfo.jinit_0 this)
  (DbInitInfo.jinit_2 this (InventoryDbInitInfo.jstatic_INITFILE) #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (InventoryDbInitInfo.jnew_0)
  (JR.clinitChain DbInitInfo%)
  (define this (new InventoryDbInitInfo% [jclass "InventoryDbInitInfo"]))
  (InventoryDbInitInfo.jinit_0 this)
  this)

(define (InventoryDbInitInfo.jinit_1 this _read)
  (DbInitInfo.jinit_2 this (InventoryDbInitInfo.jstatic_INITFILE) _read)
    (let ()
      (let/ec jreturn
        (void))))
(define (InventoryDbInitInfo.jnew_1 _read)
  (JR.clinitChain DbInitInfo%)
  (define this (new InventoryDbInitInfo% [jclass "InventoryDbInitInfo"]))
  (InventoryDbInitInfo.jinit_1 this _read)
  this)



