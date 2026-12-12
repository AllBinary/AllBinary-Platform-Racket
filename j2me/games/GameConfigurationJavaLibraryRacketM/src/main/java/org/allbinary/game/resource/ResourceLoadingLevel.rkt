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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ResourceLoadingLevel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.ResourceLoadingLevel")
    (field [f_name JR.null])
    (field [f_level 0])
    (define/public (jm_getLevel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_level this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (ResourceLoadingLevel.jclassValue) ResourceLoadingLevel%)
(JR.registerType "ResourceLoadingLevel" ResourceLoadingLevel%)

(define (ResourceLoadingLevel.jinit_2 this _name _level)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_level this _level))))
(define (ResourceLoadingLevel.jnew_2 _name _level)
  (define this (new ResourceLoadingLevel% [jclass "ResourceLoadingLevel"]))
  (ResourceLoadingLevel.jinit_2 this _name _level)
  this)



