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
;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "./TransformInfoObjectConfigGenerator.rkt")
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigGenerator.rkt"))

(define BasicGenerator%
  (class TransformInfoObjectConfigGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.BasicGenerator")
    (field [f_logUtil JR.null])
    (define/override (jm_process_1 _input)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
        (jreturn _input))))))
(define (BasicGenerator.jclassValue) BasicGenerator%)
(JR.registerType "BasicGenerator" BasicGenerator%)

(JR.registerClass! BasicGenerator% TransformInfoObjectConfigGenerator% #f)

(define (BasicGenerator.jinit_0 this)
  (TransformInfoObjectConfigGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (BasicGenerator.jnew_0)
  (JR.clinitChain TransformInfoObjectConfigGenerator%)
  (define this (new BasicGenerator% [jclass "BasicGenerator"]))
  (BasicGenerator.jinit_0 this)
  this)



