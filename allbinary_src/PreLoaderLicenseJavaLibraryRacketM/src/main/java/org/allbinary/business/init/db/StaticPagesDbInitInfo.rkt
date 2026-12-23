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

(define StaticPagesDbInitInfo%
  (class DbInitInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.StaticPagesDbInitInfo")))
(define (StaticPagesDbInitInfo.jclassValue) StaticPagesDbInitInfo%)
(JR.registerType "StaticPagesDbInitInfo" StaticPagesDbInitInfo%)

(JR.registerClass! StaticPagesDbInitInfo% DbInitInfo% #f)

(define StaticPagesDbInitInfo.jcell_INITFILE 'jnone)
(define (StaticPagesDbInitInfo.jstatic_INITFILE)
  (when (eq? StaticPagesDbInitInfo.jcell_INITFILE 'jnone) (set! StaticPagesDbInitInfo.jcell_INITFILE "staticpagesbinitdata.dat"))
  StaticPagesDbInitInfo.jcell_INITFILE)
(define (StaticPagesDbInitInfo.jsetstatic_INITFILE value)
  (JR.clinitChain DbInitInfo%) (set! StaticPagesDbInitInfo.jcell_INITFILE value))

(define (StaticPagesDbInitInfo.jinit_0 this)
  (DbInitInfo.jinit_2 this (StaticPagesDbInitInfo.jstatic_INITFILE) #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (StaticPagesDbInitInfo.jnew_0)
  (JR.clinitChain DbInitInfo%)
  (define this (new StaticPagesDbInitInfo% [jclass "StaticPagesDbInitInfo"]))
  (StaticPagesDbInitInfo.jinit_0 this)
  this)

(define (StaticPagesDbInitInfo.jinit_1 this _read)
  (DbInitInfo.jinit_2 this (StaticPagesDbInitInfo.jstatic_INITFILE) _read)
    (let ()
      (let/ec jreturn
        (void))))
(define (StaticPagesDbInitInfo.jnew_1 _read)
  (JR.clinitChain DbInitInfo%)
  (define this (new StaticPagesDbInitInfo% [jclass "StaticPagesDbInitInfo"]))
  (StaticPagesDbInitInfo.jinit_1 this _read)
  this)



