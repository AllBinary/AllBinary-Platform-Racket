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
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformInfoObjectConfigAndManipulatorFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryInterface")
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "TransformInfoInterface") (JR.namedInstance? jp3 "AbPath"))
         ((lambda (_abeClientInformation _transformInfoInterface _objectConfigFileAbPath)
      (raise (JR.newException "AbstractMethodError" "getInstance"))) jp1 jp2 jp3)]
        [else
         ((lambda (_abeClientInformation _transformInfoInterface _document)
      (raise (JR.newException "AbstractMethodError" "getInstance"))) jp1 jp2 jp3)]))
    (define/public (jm_getInstance_2 _abeClientInformation _transformInfoInterface)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (TransformInfoObjectConfigAndManipulatorFactoryInterface.jclassValue) TransformInfoObjectConfigAndManipulatorFactoryInterface%)
(JR.registerType "TransformInfoObjectConfigAndManipulatorFactoryInterface" TransformInfoObjectConfigAndManipulatorFactoryInterface%)

(define (TransformInfoObjectConfigAndManipulatorFactoryInterface.jinit_0 this)
  (void))
(define (TransformInfoObjectConfigAndManipulatorFactoryInterface.jnew_0)
  (define this (new TransformInfoObjectConfigAndManipulatorFactoryInterface% [jclass "TransformInfoObjectConfigAndManipulatorFactoryInterface"]))
  (TransformInfoObjectConfigAndManipulatorFactoryInterface.jinit_0 this)
  this)



