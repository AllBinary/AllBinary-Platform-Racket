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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./BasicTransformer.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/CustomUriResolver.rkt" (CustomUriResolver.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory.rkt" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./BasicTransformer.rkt"))

(define TransformInfoCustomUriTransformer%
  (class BasicTransformer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer")))
(define (TransformInfoCustomUriTransformer.jclassValue) TransformInfoCustomUriTransformer%)
(JR.registerType "TransformInfoCustomUriTransformer" TransformInfoCustomUriTransformer%)

(JR.registerClass! TransformInfoCustomUriTransformer% BasicTransformer% #f)

(define (TransformInfoCustomUriTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  (BasicTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
    (let ([_transformInfoObjectConfigInterface JR.null])
      (let/ec jreturn
        (void)
        (set! _transformInfoObjectConfigInterface (JR.send (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _transformInfoInterface))
        (JR.send this jm_setURIResolver_1 (CustomUriResolver.jnew_2 (JR.send _transformInfoObjectConfigInterface jm_getImportUriPath_0) (JR.send this jm_getURIResolver_0))))))
(define (TransformInfoCustomUriTransformer.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain BasicTransformer%)
  (define this (new TransformInfoCustomUriTransformer% [jclass "TransformInfoCustomUriTransformer"]))
  (TransformInfoCustomUriTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)



