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
  "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./ThemeData.rkt" (ThemeData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define ThemePropertiesView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemePropertiesView")
    (field [f_themeInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (ThemeData.jm_getInstance_0)) (JR.send (JR.get-field f_themeInterface this) jm_toHashMap_0)))
        (jreturn _node))))))
(define (ThemePropertiesView.jclassValue) ThemePropertiesView%)
(JR.registerType "ThemePropertiesView" ThemePropertiesView%)

(define (ThemePropertiesView.jinit_1 this _themeInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_themeInterface this _themeInterface))))
(define (ThemePropertiesView.jnew_1 _themeInterface)
  (define this (new ThemePropertiesView% [jclass "ThemePropertiesView"]))
  (ThemePropertiesView.jinit_1 this _themeInterface)
  this)



