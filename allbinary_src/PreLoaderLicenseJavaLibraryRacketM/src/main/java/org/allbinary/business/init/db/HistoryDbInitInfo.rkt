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

(define HistoryDbInitInfo%
  (class DbInitInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.HistoryDbInitInfo")))
(define (HistoryDbInitInfo.jclassValue) HistoryDbInitInfo%)
(JR.registerType "HistoryDbInitInfo" HistoryDbInitInfo%)

(JR.registerClass! HistoryDbInitInfo% DbInitInfo% #f)

(define HistoryDbInitInfo.jcell_INITFILE 'jnone)
(define (HistoryDbInitInfo.jstatic_INITFILE)
  (when (eq? HistoryDbInitInfo.jcell_INITFILE 'jnone) (set! HistoryDbInitInfo.jcell_INITFILE "historydbinitdata.dat"))
  HistoryDbInitInfo.jcell_INITFILE)
(define (HistoryDbInitInfo.jsetstatic_INITFILE value)
  (JR.clinitChain DbInitInfo%) (set! HistoryDbInitInfo.jcell_INITFILE value))

(define (HistoryDbInitInfo.jinit_0 this)
  (DbInitInfo.jinit_2 this (HistoryDbInitInfo.jstatic_INITFILE) #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (HistoryDbInitInfo.jnew_0)
  (JR.clinitChain DbInitInfo%)
  (define this (new HistoryDbInitInfo% [jclass "HistoryDbInitInfo"]))
  (HistoryDbInitInfo.jinit_0 this)
  this)

(define (HistoryDbInitInfo.jinit_1 this _read)
  (DbInitInfo.jinit_2 this (HistoryDbInitInfo.jstatic_INITFILE) _read)
    (let ()
      (let/ec jreturn
        (void))))
(define (HistoryDbInitInfo.jnew_1 _read)
  (JR.clinitChain DbInitInfo%)
  (define this (new HistoryDbInitInfo% [jclass "HistoryDbInitInfo"]))
  (HistoryDbInitInfo.jinit_1 this _read)
  this)



