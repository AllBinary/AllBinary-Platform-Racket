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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./TransformInfoHttpStore.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigNoManipulationFactory.rkt" (TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoHttpStore.rkt"))

(define TransformInfoHttpStoreNoManipulation%
  (class TransformInfoHttpStore%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation")
    (define/override (jm_setObjectConfigFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setObjectConfigFileName_1 _value)
        (JR.send this jm_setObjectConfigInterface_1 (JR.send (TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0) jm_getInstance_2 this (JR.send this jm_getObjectConfigFilePath_0))))))
    (define/override (jm_setObjectConfig_1 _value)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "Exception" "Should not set from config")))))))
(define (TransformInfoHttpStoreNoManipulation.jclassValue) TransformInfoHttpStoreNoManipulation%)
(JR.registerType "TransformInfoHttpStoreNoManipulation" TransformInfoHttpStoreNoManipulation%)

(JR.registerClass! TransformInfoHttpStoreNoManipulation% TransformInfoHttpStore% #f)

(define (TransformInfoHttpStoreNoManipulation.jinit_2 this _propertiesHashMap _pageContext)
  (TransformInfoHttpStore.jinit_2 this _propertiesHashMap _pageContext)
    (let ()
      (let/ec jreturn
        (void))))
(define (TransformInfoHttpStoreNoManipulation.jnew_2 _propertiesHashMap _pageContext)
  (JR.clinitChain TransformInfoHttpStore%)
  (define this (new TransformInfoHttpStoreNoManipulation% [jclass "TransformInfoHttpStoreNoManipulation"]))
  (TransformInfoHttpStoreNoManipulation.jinit_2 this _propertiesHashMap _pageContext)
  this)



