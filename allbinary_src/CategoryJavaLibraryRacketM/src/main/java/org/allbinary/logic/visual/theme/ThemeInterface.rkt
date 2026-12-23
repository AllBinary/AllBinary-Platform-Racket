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
;; package org.allbinary.logic.visual.theme

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define ThemeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemeInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))
    (define/public (jm_getPath_0)
      (raise (JR.newException "AbstractMethodError" "getPath")))
    (define/public (jm_getPreviewImageName_0)
      (raise (JR.newException "AbstractMethodError" "getPreviewImageName")))
    (define/public (jm_getPreviewImagePath_0)
      (raise (JR.newException "AbstractMethodError" "getPreviewImagePath")))))
(define (ThemeInterface.jclassValue) ThemeInterface%)
(JR.registerType "ThemeInterface" ThemeInterface%)

(define (ThemeInterface.jinit_0 this)
  (void))
(define (ThemeInterface.jnew_0)
  (define this (new ThemeInterface% [jclass "ThemeInterface"]))
  (ThemeInterface.jinit_0 this)
  this)



