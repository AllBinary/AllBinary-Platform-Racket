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
;; package org.allbinary.logic.visual.dhtml.style.css.property

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./CssProperty.rkt" (CssProperty.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CssPropertyView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView")
    (field [f_commonStrings JR.null])
    (field [f_cssProperty JR.null])
    (define/public (jm_getProperty_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cssProperty this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_cssProperty this) jm_toXmlNode_1 _document)))))))
(define (CssPropertyView.jclassValue) CssPropertyView%)
(JR.registerType "CssPropertyView" CssPropertyView%)

(define (CssPropertyView.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssProperty this (CssProperty.jnew_1 _name))))) jp1)]
        [(and (JR.namedInstance? jp1 "Node"))
         ((lambda (_node)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssProperty this (CssProperty.jnew_1 _node))))) jp1)]
        [else
         ((lambda (_cssProperty)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cssProperty this _cssProperty)))) jp1)]))

(define (CssPropertyView.jnew_1 jp1)
  (define this (new CssPropertyView% [jclass "CssPropertyView"]))
  (CssPropertyView.jinit_1 this jp1)
  this)



