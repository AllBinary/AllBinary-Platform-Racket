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
;; package org.allbinary.data.tables.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreFactory.rkt" (TransformInfoHttpStoreFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory.rkt" (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactory.rkt" (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0)])
(lazy-require ["./TransformInfoEntityFactory.rkt" (TransformInfoEntityFactory.jm_getInstance_3)])
(provide (all-defined-out))

(define TransformInfoEntityBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder")))
(define (TransformInfoEntityBuilder.jclassValue) TransformInfoEntityBuilder%)
(JR.registerType "TransformInfoEntityBuilder" TransformInfoEntityBuilder%)

(define (TransformInfoEntityBuilder.jinit_0 this)
  (void))
(define (TransformInfoEntityBuilder.jnew_0)
  (define this (new TransformInfoEntityBuilder% [jclass "TransformInfoEntityBuilder"]))
  (TransformInfoEntityBuilder.jinit_0 this)
  this)

(define (TransformInfoEntityBuilder.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoEntityFactory.jm_getInstance_3 (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (TransformInfoHttpStoreFactory.jm_getInstance_0))))))



