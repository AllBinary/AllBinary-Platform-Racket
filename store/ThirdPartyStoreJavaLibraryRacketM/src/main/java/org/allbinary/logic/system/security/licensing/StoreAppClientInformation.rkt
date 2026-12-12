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
;; package org.allbinary.logic.system.security.licensing

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/thirdparty/store/LongArrayIdentifierInterface.rkt"
  "./AbeClientInformation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./AbeClientInformation.rkt"))
(provide (all-from-out "../../../../../../org/allbinary/thirdparty/store/LongArrayIdentifierInterface.rkt"))

(define StoreAppClientInformation%
  (class AbeClientInformation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.security.licensing.StoreAppClientInformation")
    (field [f_longArrayIdentifier JR.null])
    (define/public (jm_getLongArrayIdentifier_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_longArrayIdentifier this)))))))
(define (StoreAppClientInformation.jclassValue) StoreAppClientInformation%)
(JR.registerType "StoreAppClientInformation" StoreAppClientInformation%)

(JR.registerClass! StoreAppClientInformation% AbeClientInformation% #f)

(define (StoreAppClientInformation.jinit_5 this _name _version _specialName _shortName _longArrayIdentifier)
  (AbeClientInformation.jinit_4 this _name _version _specialName _shortName)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_longArrayIdentifier this _longArrayIdentifier))))
(define (StoreAppClientInformation.jnew_5 _name _version _specialName _shortName _longArrayIdentifier)
  (JR.clinitChain AbeClientInformation%)
  (define this (new StoreAppClientInformation% [jclass "StoreAppClientInformation"]))
  (StoreAppClientInformation.jinit_5 this _name _version _specialName _shortName _longArrayIdentifier)
  this)



