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
;; package taghelpers

(require racket/class racket/lazy-require
  "../allbinary_java.rkt"
  "../java/util/HashMap.rkt"
  "../admin/taghelpers/TagHelperFactoryInterface.rkt")
(lazy-require ["../admin/taghelpers/HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "../admin/taghelpers/TagHelperFactoryInterface.rkt"))

(define ViewHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.ViewHelperFactory")
    (define/public (jm_getInstance_2 _propertiesHashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (ViewHelperFactory.jstatic_FACTORYNAME) (ViewHelperFactory.jstatic_CLASSNAME) _propertiesHashMap _pageContext)))))))
(define (ViewHelperFactory.jclassValue) ViewHelperFactory%)
(JR.registerType "ViewHelperFactory" ViewHelperFactory%)

(define ViewHelperFactory.jcell_CLASSNAME 'jnone)
(define (ViewHelperFactory.jstatic_CLASSNAME)
  (when (eq? ViewHelperFactory.jcell_CLASSNAME 'jnone) (set! ViewHelperFactory.jcell_CLASSNAME "taghelpers.ViewHelper"))
  ViewHelperFactory.jcell_CLASSNAME)
(define (ViewHelperFactory.jsetstatic_CLASSNAME value) (set! ViewHelperFactory.jcell_CLASSNAME value))

(define ViewHelperFactory.jcell_FACTORYNAME 'jnone)
(define (ViewHelperFactory.jstatic_FACTORYNAME)
  (when (eq? ViewHelperFactory.jcell_FACTORYNAME 'jnone) (set! ViewHelperFactory.jcell_FACTORYNAME "taghelpers.ViewHelperFactory"))
  ViewHelperFactory.jcell_FACTORYNAME)
(define (ViewHelperFactory.jsetstatic_FACTORYNAME value) (set! ViewHelperFactory.jcell_FACTORYNAME value))

(define (ViewHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ViewHelperFactory.jnew_0)
  (define this (new ViewHelperFactory% [jclass "ViewHelperFactory"]))
  (ViewHelperFactory.jinit_0 this)
  this)



