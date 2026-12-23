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
;; package org.allbinary.business.installer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./InitDb.rkt")
(lazy-require ["../../../../org/allbinary/business/init/db/InitDbHelperFactory.rkt" (InitDbHelperFactory.jm_getInstance_1 InitDbHelperFactory.jm_getInstance_2)])
(provide (all-defined-out))
(provide (all-from-out "./InitDb.rkt"))

;Warning you must have sql root access
(define DynamicInitDb%
  (class InitDb%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.installer.DynamicInitDb")))
(define (DynamicInitDb.jclassValue) DynamicInitDb%)
(JR.registerType "DynamicInitDb" DynamicInitDb%)

(JR.registerClass! DynamicInitDb% InitDb% #f)

(define (DynamicInitDb.jinit_1 this _abeClientInformation)
  (InitDb.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setHelper_1 (InitDbHelperFactory.jm_getInstance_1 _abeClientInformation)))))
(define (DynamicInitDb.jnew_1 _abeClientInformation)
  (JR.clinitChain InitDb%)
  (define this (new DynamicInitDb% [jclass "DynamicInitDb"]))
  (DynamicInitDb.jinit_1 this _abeClientInformation)
  this)

(define (DynamicInitDb.jinit_2 this _abeClientInformation _databaseConnectionInfoInterface)
  (InitDb.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setHelper_1 (InitDbHelperFactory.jm_getInstance_2 _abeClientInformation _databaseConnectionInfoInterface)))))
(define (DynamicInitDb.jnew_2 _abeClientInformation _databaseConnectionInfoInterface)
  (JR.clinitChain InitDb%)
  (define this (new DynamicInitDb% [jclass "DynamicInitDb"]))
  (DynamicInitDb.jinit_2 this _abeClientInformation _databaseConnectionInfoInterface)
  this)



