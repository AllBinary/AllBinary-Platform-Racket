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
;; package taghelpers.transform.info

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../admin/taghelpers/TagHelperFactoryInterface.rkt")
(lazy-require ["../../../admin/taghelpers/HelperFactory.rkt" (HelperFactory.jm_getInstance_4)])
(provide (all-defined-out))
(provide (all-from-out "../../../admin/taghelpers/TagHelperFactoryInterface.rkt"))

(define TransformInfoHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "taghelpers.transform.info.TransformInfoHelperFactory")
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (HelperFactory.jm_getInstance_4 (TransformInfoHelperFactory.jstatic_FACTORYNAME) (TransformInfoHelperFactory.jstatic_CLASSNAME) _hashMap _pageContext)))))))
(define (TransformInfoHelperFactory.jclassValue) TransformInfoHelperFactory%)
(JR.registerType "TransformInfoHelperFactory" TransformInfoHelperFactory%)

(define TransformInfoHelperFactory.jcell_CLASSNAME 'jnone)
(define (TransformInfoHelperFactory.jstatic_CLASSNAME)
  (when (eq? TransformInfoHelperFactory.jcell_CLASSNAME 'jnone) (set! TransformInfoHelperFactory.jcell_CLASSNAME "taghelpers.transform.info.TransformInfoHelper"))
  TransformInfoHelperFactory.jcell_CLASSNAME)
(define (TransformInfoHelperFactory.jsetstatic_CLASSNAME value) (set! TransformInfoHelperFactory.jcell_CLASSNAME value))

(define TransformInfoHelperFactory.jcell_FACTORYNAME 'jnone)
(define (TransformInfoHelperFactory.jstatic_FACTORYNAME)
  (when (eq? TransformInfoHelperFactory.jcell_FACTORYNAME 'jnone) (set! TransformInfoHelperFactory.jcell_FACTORYNAME "TransformInfoHelperFactory"))
  TransformInfoHelperFactory.jcell_FACTORYNAME)
(define (TransformInfoHelperFactory.jsetstatic_FACTORYNAME value) (set! TransformInfoHelperFactory.jcell_FACTORYNAME value))

(define (TransformInfoHelperFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoHelperFactory.jnew_0)
  (define this (new TransformInfoHelperFactory% [jclass "TransformInfoHelperFactory"]))
  (TransformInfoHelperFactory.jinit_0 this)
  this)



