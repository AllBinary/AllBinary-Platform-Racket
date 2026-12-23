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
;; package org.allbinary.logic.visual.dhtml.html.head.meta

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HtmlMetaAttributeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData")
    (field [f_id 0])
    (field [f_name JR.null])
    (define/override (jm_equals_1 _htmlMetaAttributeData)
    (let ()
      (let/ec jreturn
        (if (= (JR.get-field f_id _htmlMetaAttributeData) (JR.get-field f_id this))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (HtmlMetaAttributeData.jclassValue) HtmlMetaAttributeData%)
(JR.registerType "HtmlMetaAttributeData" HtmlMetaAttributeData%)

(define (HtmlMetaAttributeData.jinit_2 this _id _value)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value)
        (JR.set-field! f_id this _id))))
(define (HtmlMetaAttributeData.jnew_2 _id _value)
  (define this (new HtmlMetaAttributeData% [jclass "HtmlMetaAttributeData"]))
  (HtmlMetaAttributeData.jinit_2 this _id _value)
  this)



