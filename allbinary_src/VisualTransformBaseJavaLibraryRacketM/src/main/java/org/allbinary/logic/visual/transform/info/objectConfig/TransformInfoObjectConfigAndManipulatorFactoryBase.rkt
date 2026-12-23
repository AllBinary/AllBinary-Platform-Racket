#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "./TransformInfoObjectConfigAndManipulatorFactoryInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigAndManipulatorFactoryInterface.rkt"))

(define TransformInfoObjectConfigAndManipulatorFactoryBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase")
    (field [f_commonStrings JR.null])
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "TransformInfoInterface") (JR.namedInstance? jp3 "AbPath"))
         ((lambda (_abeClientInformation _transformInfoInterface _objectConfigFileAbPath)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException"))))) jp1 jp2 jp3)]
        [else
         ((lambda (_abeClientInformation _transformInfoInterface _document)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException"))))) jp1 jp2 jp3)]))
    (define/public (jm_getInstance_2 _abeClientInformation _transformInfoInterface)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (TransformInfoObjectConfigAndManipulatorFactoryBase.jclassValue) TransformInfoObjectConfigAndManipulatorFactoryBase%)
(JR.registerType "TransformInfoObjectConfigAndManipulatorFactoryBase" TransformInfoObjectConfigAndManipulatorFactoryBase%)

(define (TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (TransformInfoObjectConfigAndManipulatorFactoryBase.jnew_0)
  (define this (new TransformInfoObjectConfigAndManipulatorFactoryBase% [jclass "TransformInfoObjectConfigAndManipulatorFactoryBase"]))
  (TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 this)
  this)



