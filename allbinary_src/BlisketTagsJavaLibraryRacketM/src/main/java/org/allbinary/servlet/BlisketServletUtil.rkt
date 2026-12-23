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
;; package org.allbinary.servlet

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(lazy-require ["../../../org/allbinary/globals/AppUrlGlobals.rkt" (AppUrlGlobals.jnew_0)])
(lazy-require ["../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_init_1)])
(lazy-require ["../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/system/loader/WebappClassLoaderInfo.rkt" (WebappClassLoaderInfo.jm_setLoader_1)])
(provide (all-defined-out))

(define BlisketServletUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.servlet.BlisketServletUtil")
    (define/public (jm_init_1 _request)
    (let ([_urlGlobals JR.null])
      (let/ec jreturn
        (set! _urlGlobals (AppUrlGlobals.jnew_0))
        (JR.send _urlGlobals jm_setWebappPath_1 (JR.send (JR.send _request jm_getServletContext_0) jm_getRealPath_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))))
        (URLGLOBALS.jm_init_1 _urlGlobals)
        (WebappClassLoaderInfo.jm_setLoader_1 (JR.classCall (JR.send this jm_getClass_0) 'jm_getClassLoader_0)))))))
(define (BlisketServletUtil.jclassValue) BlisketServletUtil%)
(JR.registerType "BlisketServletUtil" BlisketServletUtil%)

(define BlisketServletUtil.jcell_instance 'jnone)
(define (BlisketServletUtil.jstatic_instance)
  (when (eq? BlisketServletUtil.jcell_instance 'jnone) (set! BlisketServletUtil.jcell_instance (BlisketServletUtil.jnew_0)))
  BlisketServletUtil.jcell_instance)
(define (BlisketServletUtil.jsetstatic_instance value) (set! BlisketServletUtil.jcell_instance value))

(define (BlisketServletUtil.jinit_0 this)
  (void))
(define (BlisketServletUtil.jnew_0)
  (define this (new BlisketServletUtil% [jclass "BlisketServletUtil"]))
  (BlisketServletUtil.jinit_0 this)
  this)

(define (BlisketServletUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BlisketServletUtil.jstatic_instance)))))



