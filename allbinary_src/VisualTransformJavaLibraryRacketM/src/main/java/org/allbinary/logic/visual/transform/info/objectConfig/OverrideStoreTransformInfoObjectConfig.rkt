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
;; package org.allbinary.logic.visual.transform.info.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./GenericStoreTransformInfoObjectConfig.rkt")
(provide (all-defined-out))
(provide (all-from-out "./GenericStoreTransformInfoObjectConfig.rkt"))

(define OverrideStoreTransformInfoObjectConfig%
  (class GenericStoreTransformInfoObjectConfig%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig")
    (define/override (jm_generate_1 _objectConfigDocument)
    (let ([_newObjectConfigDocument JR.null])
      (let/ec jreturn
        (set! _newObjectConfigDocument (super jm_generate_1 _objectConfigDocument))
        (jreturn _newObjectConfigDocument))))))
(define (OverrideStoreTransformInfoObjectConfig.jclassValue) OverrideStoreTransformInfoObjectConfig%)
(JR.registerType "OverrideStoreTransformInfoObjectConfig" OverrideStoreTransformInfoObjectConfig%)

(JR.registerClass! OverrideStoreTransformInfoObjectConfig% GenericStoreTransformInfoObjectConfig% #f)

(define (OverrideStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  (GenericStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (void))))
(define (OverrideStoreTransformInfoObjectConfig.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new OverrideStoreTransformInfoObjectConfig% [jclass "OverrideStoreTransformInfoObjectConfig"]))
  (OverrideStoreTransformInfoObjectConfig.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)

(define (OverrideStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  (GenericStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (OverrideStoreTransformInfoObjectConfig.jnew_3 _abeClientInformation _transformInfoInterface _document)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new OverrideStoreTransformInfoObjectConfig% [jclass "OverrideStoreTransformInfoObjectConfig"]))
  (OverrideStoreTransformInfoObjectConfig.jinit_3 this _abeClientInformation _transformInfoInterface _document)
  this)

(define (OverrideStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  (GenericStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setDocument_1 (JR.send this jm_generate_1 (JR.send this jm_toXmlDoc_0))))))
(define (OverrideStoreTransformInfoObjectConfig.jnew_4 _abeClientInformation _transformInfoInterface _name _type)
  (JR.clinitChain GenericStoreTransformInfoObjectConfig%)
  (define this (new OverrideStoreTransformInfoObjectConfig% [jclass "OverrideStoreTransformInfoObjectConfig"]))
  (OverrideStoreTransformInfoObjectConfig.jinit_4 this _abeClientInformation _transformInfoInterface _name _type)
  this)



