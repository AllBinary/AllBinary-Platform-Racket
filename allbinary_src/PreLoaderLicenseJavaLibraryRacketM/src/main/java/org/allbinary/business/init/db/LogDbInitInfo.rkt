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

(define LogDbInitInfo%
  (class DbInitInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.LogDbInitInfo")))
(define (LogDbInitInfo.jclassValue) LogDbInitInfo%)
(JR.registerType "LogDbInitInfo" LogDbInitInfo%)

(JR.registerClass! LogDbInitInfo% DbInitInfo% #f)

(define LogDbInitInfo.jcell_INITFILE 'jnone)
(define (LogDbInitInfo.jstatic_INITFILE)
  (when (eq? LogDbInitInfo.jcell_INITFILE 'jnone) (set! LogDbInitInfo.jcell_INITFILE "logdbinitdata.dat"))
  LogDbInitInfo.jcell_INITFILE)
(define (LogDbInitInfo.jsetstatic_INITFILE value)
  (JR.clinitChain DbInitInfo%) (set! LogDbInitInfo.jcell_INITFILE value))

(define (LogDbInitInfo.jinit_0 this)
  (DbInitInfo.jinit_2 this (LogDbInitInfo.jstatic_INITFILE) #t)
    (let ()
      (let/ec jreturn
        (void))))
(define (LogDbInitInfo.jnew_0)
  (JR.clinitChain DbInitInfo%)
  (define this (new LogDbInitInfo% [jclass "LogDbInitInfo"]))
  (LogDbInitInfo.jinit_0 this)
  this)

(define (LogDbInitInfo.jinit_1 this _read)
  (DbInitInfo.jinit_2 this (LogDbInitInfo.jstatic_INITFILE) _read)
    (let ()
      (let/ec jreturn
        (void))))
(define (LogDbInitInfo.jnew_1 _read)
  (JR.clinitChain DbInitInfo%)
  (define this (new LogDbInitInfo% [jclass "LogDbInitInfo"]))
  (LogDbInitInfo.jinit_1 this _read)
  this)



