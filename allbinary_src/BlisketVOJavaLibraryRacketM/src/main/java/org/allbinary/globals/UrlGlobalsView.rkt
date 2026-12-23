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
;; package org.allbinary.globals

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/HashMap.rkt"
  "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./UrlGlobalsData.rkt" (UrlGlobalsData.jstatic_WEBAPPPATH UrlGlobalsData.jstatic_NAME)])
(lazy-require ["./URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define UrlGlobalsView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.globals.UrlGlobalsView")
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (UrlGlobalsData.jstatic_WEBAPPPATH) (URLGLOBALS.jm_getWebappPath_0))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (UrlGlobalsData.jstatic_NAME) _hashMap))
        (jreturn _node))))))
(define (UrlGlobalsView.jclassValue) UrlGlobalsView%)
(JR.registerType "UrlGlobalsView" UrlGlobalsView%)

(define (UrlGlobalsView.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (UrlGlobalsView.jnew_0)
  (define this (new UrlGlobalsView% [jclass "UrlGlobalsView"]))
  (UrlGlobalsView.jinit_0 this)
  this)



