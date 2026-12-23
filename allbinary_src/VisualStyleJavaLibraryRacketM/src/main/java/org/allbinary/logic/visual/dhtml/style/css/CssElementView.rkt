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
;; package org.allbinary.logic.visual.dhtml.style.css

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2 DomSearchHelper.jm_getNodeNoThrow_2 DomSearchHelper.jm_getAllNodes_2)])
(lazy-require ["../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/visual/dhtml/style/css/property/CssPropertiesValidationFactory.rkt" (CssPropertiesValidationFactory.jm_getInstance_1)])
(lazy-require ["../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CssElementData.rkt" (CssElementData.jm_getInstance_0)])
(lazy-require ["./CssElementsValidationFactory.rkt" (CssElementsValidationFactory.jm_getInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CssElementView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.CssElementView")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_TITLE JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_value JR.null])
    (field [f_title JR.null])
    (field [f_description JR.null])
    (field [f_cssElementVector JR.null])
    (field [f_cssPropertyVector JR.null])
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (DomData.jstatic_VALUE) (JR.get-field f_value this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_TITLE this) (JR.get-field f_title this))
        (JR.send _hashMap jm_put_2 (JR.get-field f_DESCRIPTION this) (JR.get-field f_description this))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null][_node JR.null][_size JR.null][_cssPropertyDomNodeInterface JR.null][_index JR.null][_size2 JR.null][_cssElementDomNodeInterface JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send this jm_toHashMap_0))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "CssView HashMap: " (JR.send _hashMap jm_toString_0)) this "toXmlNode")))
        (set! _node (ModDomHelper.jm_createNodeWithValueNodes_3 _document (JR.get-field f_NAME (CssElementData.jm_getInstance_0)) _hashMap))
        (set! _size (JR.send (JR.get-field f_cssPropertyVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _cssPropertyDomNodeInterface (JR.send (JR.get-field f_cssPropertyVector this) jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _cssPropertyDomNodeInterface jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size2 (JR.send (JR.get-field f_cssElementVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _cssElementDomNodeInterface (JR.send (JR.get-field f_cssElementVector this) jm_get_1 _index))
            (JR.send _node jm_appendChild_1 (JR.send _cssElementDomNodeInterface jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))))
(define (CssElementView.jclassValue) CssElementView%)
(JR.registerType "CssElementView" CssElementView%)

(define (CssElementView.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_TITLE this "title")
    (set-field! f_DESCRIPTION this "description")
    
    
    
    
    
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (JR.set-field! f_cssPropertyVector this (BasicArrayListD.jnew_0))
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (JR.set-field! f_title this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_description this (JR.get-field f_EMPTY_STRING _stringUtil))
        (JR.set-field! f_value this (JR.get-field f_EMPTY_STRING _stringUtil)))))
(define (CssElementView.jnew_0)
  (define this (new CssElementView% [jclass "CssElementView"]))
  (CssElementView.jinit_0 this)
  this)

(define (CssElementView.jinit_1 this _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_TITLE this "title")
    (set-field! f_DESCRIPTION this "description")
    
    
    
    
    
    (let ([_valueNode JR.null][_titleValueNode JR.null][_stringUtil JR.null][_descriptionValueNode JR.null][_cssElementStyleNodeVector JR.null][_nodeList JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEWERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Value: ") jm_append_1 (JR.get-field f_value this)) jm_append_1 "\nTitle: ") jm_append_1 (JR.get-field f_title this)) jm_append_1 "\nDescription: ") jm_append_1 (JR.get-field f_description this)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))
            (raise (JR.newException "Exception" "CssElementView"))))])
            (set! _valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _node jm_getChildNodes_0)))
            (JR.set-field! f_value this (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
            (set! _titleValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_TITLE this) (JR.send _node jm_getChildNodes_0)))
            (if (not (JR.null? _titleValueNode))
                (begin
                (JR.set-field! f_title this (DomNodeHelper.jm_getTextNodeValue_1 _titleValueNode)))
                (begin
                (set! _stringUtil (StringUtil.jm_getInstance_0))
                (JR.set-field! f_title this (JR.get-field f_EMPTY_STRING _stringUtil))))
            (set! _descriptionValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (JR.get-field f_DESCRIPTION this) (JR.send _node jm_getChildNodes_0)))
            (if (not (JR.null? _descriptionValueNode))
                (begin
                (JR.set-field! f_description this (DomNodeHelper.jm_getTextNodeValue_1 _descriptionValueNode)))
                (begin
                (JR.set-field! f_description this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "Value: ") jm_append_1 (JR.get-field f_value this)) jm_append_1 "\nTitle: ") jm_append_1 (JR.get-field f_title this)) jm_append_1 "\nDescription: ") jm_append_1 (JR.get-field f_description this)) jm_toString_0) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))))
            (set! _cssElementStyleNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (CssElementData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Child Css Elements: " (JR.str (JR.send _cssElementStyleNodeVector jm_size_0))) this "CssElementView()")))
            (JR.set-field! f_cssElementVector this (CssElementsValidationFactory.jm_getInstance_1 _cssElementStyleNodeVector))
            (set! _nodeList (JR.send _node jm_getChildNodes_0))
            (JR.set-field! f_cssPropertyVector this (CssPropertiesValidationFactory.jm_getInstance_1 _nodeList))))))
(define (CssElementView.jnew_1 _node)
  (define this (new CssElementView% [jclass "CssElementView"]))
  (CssElementView.jinit_1 this _node)
  this)



