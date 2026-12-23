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
;; package org.allbinary.logic.visual.dhtml.html

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define HtmlTag%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.HtmlTag")
    (field [f_otherAttributes JR.null])
    (define/public (jm_addAttribute_2 _key _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_otherAttributes this) jm_put_2 _key _value))))))
(define (HtmlTag.jclassValue) HtmlTag%)
(JR.registerType "HtmlTag" HtmlTag%)

(define (HtmlTag.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_otherAttributes this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))))
(define (HtmlTag.jnew_0)
  (define this (new HtmlTag% [jclass "HtmlTag"]))
  (HtmlTag.jinit_0 this)
  this)



