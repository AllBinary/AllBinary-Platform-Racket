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
;; package org.allbinary.graphics.opengles

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/configuration/feature/Feature.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/configuration/feature/Feature.rkt"))

(define OpenGLFeature%
  (class Feature%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.opengles.OpenGLFeature")))
(define (OpenGLFeature.jclassValue) OpenGLFeature%)
(JR.registerType "OpenGLFeature" OpenGLFeature%)

(JR.registerClass! OpenGLFeature% Feature% #f)

(define (OpenGLFeature.jinit_1 this _name)
  (Feature.jinit_1 this _name)
    (let ()
      (let/ec jreturn
        (void))))
(define (OpenGLFeature.jnew_1 _name)
  (JR.clinitChain Feature%)
  (define this (new OpenGLFeature% [jclass "OpenGLFeature"]))
  (OpenGLFeature.jinit_1 this _name)
  this)



