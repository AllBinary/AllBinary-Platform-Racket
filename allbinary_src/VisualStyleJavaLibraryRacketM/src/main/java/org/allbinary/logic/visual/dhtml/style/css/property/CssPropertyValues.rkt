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
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomData.rkt" (DomData.jstatic_VALUE DomData.jstatic_INDEX)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getAllNodes_2 DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueIndexNodes_4)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./CssPropertyValueData.rkt" (CssPropertyValueData.jm_getInstance_0)])
(lazy-require ["./CssPropertyData.rkt" (CssPropertyData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define CssPropertyValues%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues")
    (field [f_logUtil JR.null])
    (field [f_propertyValueVector JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_commonSeps JR.null][_cssPropertyValueData JR.null][_hashMap JR.null][_stringBuffer JR.null][_size JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (set! _commonSeps (CommonSeps.jm_getInstance_0))
        (set! _cssPropertyValueData (CssPropertyValueData.jm_getInstance_0))
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _size (JR.send (JR.get-field f_propertyValueVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _value (JR.send (JR.get-field f_propertyValueVector this) jm_get_1 _index))
            (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME _cssPropertyValueData))
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_BRACKET_OPEN _commonSeps))
            (JR.send _stringBuffer jm_appendint_1 _index)
            (JR.send _stringBuffer jm_append_1 (JR.get-field f_BRACKET_CLOSE _commonSeps))
            (JR.send _hashMap jm_put_2 (JR.send _stringBuffer jm_toString_0) _value)
            (set! _index (JR.i32 (+ _index 1))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _hashMap (JR.send this jm_toHashMap_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "CssPropertyValues HashMap: " (JR.send _hashMap jm_toString_0)) this "toXmlNode()")))
        (jreturn (ModDomHelper.jm_createNameValueIndexNodes_4 _document (JR.get-field f_VALUES (CssPropertyData.jm_getInstance_0)) (JR.get-field f_NAME (CssPropertyValueData.jm_getInstance_0)) (JR.get-field f_propertyValueVector this))))))))
(define (CssPropertyValues.jclassValue) CssPropertyValues%)
(JR.registerType "CssPropertyValues" CssPropertyValues%)

(define (CssPropertyValues.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_propertyValueVector this (BasicArrayListD.jnew_0)))))
(define (CssPropertyValues.jnew_0)
  (define this (new CssPropertyValues% [jclass "CssPropertyValues"]))
  (CssPropertyValues.jinit_0 this)
  this)

(define (CssPropertyValues.jinit_1 this _node)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_indexPropertyValueHashMap JR.null][_cssPropertyNodeVector JR.null][_size JR.null][_cssPropertyValueNode JR.null][_valueNode JR.null][_propertyValue JR.null][_indexNode JR.null][_indexValue JR.null][_index JR.null][_size2 JR.null][_indexInt JR.null])
      (let/ec jreturn
        (set! _indexPropertyValueHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.set-field! f_propertyValueVector this (BasicArrayListD.jnew_0))
        (set! _cssPropertyNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (CssPropertyValueData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STYLE (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Properties: " (JR.str (JR.send _cssPropertyNodeVector jm_size_0))) this "CssProperties()")))
        (set! _size (JR.send _cssPropertyNodeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _cssPropertyValueNode (JR.send _cssPropertyNodeVector jm_get_1 _index))
            (set! _valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (JR.send _cssPropertyValueNode jm_getChildNodes_0)))
            (set! _propertyValue (DomNodeHelper.jm_getTextNodeValue_1 _valueNode))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_STYLE (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Property Value: " _propertyValue) this "CssProperties()")))
            (set! _indexNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_INDEX) (JR.send _cssPropertyValueNode jm_getChildNodes_0)))
            (set! _indexValue (DomNodeHelper.jm_getTextNodeValue_1 _indexNode))
            (JR.send _indexPropertyValueHashMap jm_put_2 _indexValue _propertyValue))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (set! _size2 (JR.send (JR.send _indexPropertyValueHashMap jm_keySet_0) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size2)
                (let/ec jcontinue
            (set! _indexInt _index)
            (set! _propertyValue (JR.send _indexPropertyValueHashMap jm_get_1 (JR.str _indexInt)))
            (JR.send (JR.get-field f_propertyValueVector this) jm_add_1 _propertyValue))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (CssPropertyValues.jnew_1 _node)
  (define this (new CssPropertyValues% [jclass "CssPropertyValues"]))
  (CssPropertyValues.jinit_1 this _node)
  this)



