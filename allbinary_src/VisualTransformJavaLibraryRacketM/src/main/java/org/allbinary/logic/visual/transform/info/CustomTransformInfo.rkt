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
  "./TransformInfo.rkt"
  "./TransformInfoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TransformInfo.rkt"))
(provide (all-from-out "./TransformInfoInterface.rkt"))

(define CustomTransformInfo%
  (class TransformInfo%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.CustomTransformInfo")))
(define (CustomTransformInfo.jclassValue) CustomTransformInfo%)
(JR.registerType "CustomTransformInfo" CustomTransformInfo%)

(JR.registerClass! CustomTransformInfo% TransformInfo% #f)

(define (CustomTransformInfo.jinit_8 this _outputTypeName _inputOutputTypeName _inputOutputTypeFile _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
  (TransformInfo.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomTransformInfo.jnew_8 _outputTypeName _inputOutputTypeName _inputOutputTypeFile _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
  (JR.clinitChain TransformInfo%)
  (define this (new CustomTransformInfo% [jclass "CustomTransformInfo"]))
  (CustomTransformInfo.jinit_8 this _outputTypeName _inputOutputTypeName _inputOutputTypeFile _name _objectFileName _objectConfigFileName _templateFileName _dataFileName)
  this)



