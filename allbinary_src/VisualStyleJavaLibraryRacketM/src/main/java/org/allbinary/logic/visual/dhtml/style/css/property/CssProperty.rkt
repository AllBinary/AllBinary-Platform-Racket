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
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CssPropertyValues.rkt" (CssPropertyValues.jnew_0 CssPropertyValues.jnew_1)])
(lazy-require ["./CssPropertyData.rkt" (CssPropertyData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CssProperty%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty")
    (field [f_logUtil JR.null])
    (field [f_propertyName JR.null])
    (field [f_cssPropertyValues JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_propertyName this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (JR.get-field f_NAME (CssPropertyData.jm_getInstance_0)) (JR.get-field f_propertyName this))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "CssView HashMap: " (JR.send _hashMap jm_toString_0)) this "toXmlNode()")))
        (set! _node (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (CssPropertyData.jm_getInstance_0)) (JR.get-field f_propertyName this)))
        (JR.send _node jm_appendChild_1 (JR.send (JR.get-field f_cssPropertyValues this) jm_toXmlNode_1 _document))
        (jreturn _node))))))
(define (CssProperty.jclassValue) CssProperty%)
(JR.registerType "CssProperty" CssProperty%)

(define (CssProperty.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_propertyName this _name)
        (JR.set-field! f_cssPropertyValues this (CssPropertyValues.jnew_0))))) jp1)]
        [else
         ((lambda (_node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ([_propertyNode JR.null][_propertyValuesNode JR.null])
      (let/ec jreturn
        (set! _propertyNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_propertyName this (DomNodeHelper.jm_getTextNodeValue_1 _propertyNode))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STYLE (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Name: " (JR.send this jm_getName_0)) this "CssProperty()")))
        (set! _propertyValuesNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_VALUES (CssPropertyData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_cssPropertyValues this (CssPropertyValues.jnew_1 _propertyValuesNode))))) jp1)]))

(define (CssProperty.jnew_1 jp1)
  (define this (new CssProperty% [jclass "CssProperty"]))
  (CssProperty.jinit_1 this jp1)
  this)



