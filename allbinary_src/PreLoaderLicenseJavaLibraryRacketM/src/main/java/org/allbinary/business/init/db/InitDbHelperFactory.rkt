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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define InitDbHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.db.InitDbHelperFactory")))
(define (InitDbHelperFactory.jclassValue) InitDbHelperFactory%)
(JR.registerType "InitDbHelperFactory" InitDbHelperFactory%)

(define InitDbHelperFactory.jcell_CLASSNAME 'jnone)
(define (InitDbHelperFactory.jstatic_CLASSNAME)
  (when (eq? InitDbHelperFactory.jcell_CLASSNAME 'jnone) (set! InitDbHelperFactory.jcell_CLASSNAME "org.allbinary.business.installer.InitDbCrypted"))
  InitDbHelperFactory.jcell_CLASSNAME)
(define (InitDbHelperFactory.jsetstatic_CLASSNAME value) (set! InitDbHelperFactory.jcell_CLASSNAME value))

(define (InitDbHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InitDbHelperFactory.jnew_0)
  (define this (new InitDbHelperFactory% [jclass "InitDbHelperFactory"]))
  (InitDbHelperFactory.jinit_0 this)
  this)

(define (InitDbHelperFactory.jm_getInstance_2 _abeClientInformation _databaseConnectionInfoInterface)
    (let ([_params JR.null][_classes JR.null][_anyType JR.null])
      (let/ec jreturn
        (set! _params (JR.newArray JR.null 1))
        (set! _classes (JR.newArray JR.null 1))
        (vector-set! _classes 0 "DatabaseConnectionInfoInterface")
        (vector-set! _params 0 _databaseConnectionInfoInterface)
        (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation (InitDbHelperFactory.jstatic_CLASSNAME) _classes _params))
        (jreturn _anyType))))

(define (InitDbHelperFactory.jm_getInstance_1 _abeClientInformation)
    (let ([_anyType JR.null])
      (let/ec jreturn
        (set! _anyType (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_4 _abeClientInformation (InitDbHelperFactory.jstatic_CLASSNAME) JR.null JR.null))
        (jreturn _anyType))))



