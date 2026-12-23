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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/util/Set.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/logic/java/anyType/clazz/ClassUtil.rkt" (ClassUtil.jm_viewAll_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["./DomData.rkt" (DomData.jstatic_VALUE DomData.jstatic_NAME DomData.jstatic_INDEX)])
(provide (all-defined-out))

(define ModDomHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.ModDomHelper")))
(define (ModDomHelper.jclassValue) ModDomHelper%)
(JR.registerType "ModDomHelper" ModDomHelper%)

(define (ModDomHelper.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ModDomHelper.jnew_0)
  (define this (new ModDomHelper% [jclass "ModDomHelper"]))
  (ModDomHelper.jinit_0 this)
  this)

(define (ModDomHelper.jm_createTextNode_3 _document _name _text)
    (let ([_newValueNode JR.null][_newValueTextNode JR.null])
      (let/ec jreturn
        (set! _newValueNode (JR.send _document jm_createElement_1 _name))
        (set! _newValueTextNode (JR.send _document jm_createTextNode_1 _text))
        (JR.send _newValueNode jm_appendChild_1 _newValueTextNode)
        (jreturn _newValueNode))))

(define (ModDomHelper.jm_createValueNode_2 _document _text)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createTextNode_3 _document (DomData.jstatic_VALUE) _text)))))

(define (ModDomHelper.jm_createNameNode_2 _document _text)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createTextNode_3 _document (DomData.jstatic_NAME) _text)))))

(define (ModDomHelper.jm_createIndexNode_2 _document _index)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createTextNode_3 _document (DomData.jstatic_INDEX) (JR.str _index))))))

(define (ModDomHelper.jm_createNameValueNodes_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (JR.namedInstance? jp1 "Document") (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)) (or (JR.null? jp4) (string? jp4)))
         ((lambda (_document _elementName _nameText _valueText)
    (let ([_newNode JR.null])
      (let/ec jreturn
        (set! _newNode (JR.send _document jm_createElement_1 _elementName))
        (JR.send _newNode jm_appendChild_1 (ModDomHelper.jm_createNameNode_2 _document _nameText))
        (JR.send _newNode jm_appendChild_1 (ModDomHelper.jm_createValueNode_2 _document _valueText))
        (jreturn _newNode)))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_document _rootNodeName _duplicateNodeName _valueVector)
    (let ([_stringUtil JR.null][_node JR.null][_size JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _node (JR.send _document jm_createElement_1 _rootNodeName))
        (set! _size (JR.send _valueVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _value (JR.send _stringUtil jm_getNonNull_1 (JR.send _valueVector jm_get_1 _i)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _duplicateNodeName _value)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node)))) jp1 jp2 jp3 jp4)]))

(define (ModDomHelper.jm_createNameValueNodes_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "Document") (or (JR.null? jp2) (string? jp2)) (or (JR.null? jp3) (string? jp3)))
         ((lambda (_document _elementNameAndNameText _valueText)
    (let ([_newNode JR.null])
      (let/ec jreturn
        (set! _newNode (ModDomHelper.jm_createNameValueNodes_4 _document _elementNameAndNameText _elementNameAndNameText _valueText))
        (jreturn _newNode)))) jp1 jp2 jp3)]
        [(and (JR.namedInstance? jp1 "Document") (or (JR.null? jp2) (string? jp2)) (JR.namedInstance? jp3 "HashMap"))
         ((lambda (_document _rootNode _hashMap)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 _rootNode))
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document _node _hashMap))))) jp1 jp2 jp3)]
        [else
         ((lambda (_document _node _hashMap)
    (let ([_stringUtil JR.null][_keySet JR.null][_keyArray JR.null][_size JR.null][_objectKey JR.null][_name JR.null][_anyType JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _keyArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _objectKey (vector-ref _keyArray _i))
            (set! _name _objectKey)
            (set! _anyType (JR.send _hashMap jm_get_1 _objectKey))
            (if (JR.null? _anyType)
                (begin
                (set! _value (JR.get-field f_EMPTY_STRING _stringUtil))
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (if (string? _anyType)
                (begin
                (set! _value (JR.send _stringUtil jm_getNonNull_1 _anyType))
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _value)))
                (if (is-a? _anyType HashMap%)
                (begin
                (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_3 _document _name _hashMap)))
                (begin
                (raise (JR.newException "Exception" (JR.concat "HashMap value is the wrong instance and is: " (ClassUtil.jm_viewAll_2 _anyType (JR.get-field f_NEW_LINE (CommonSeps.jm_getInstance_0)))))))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node)))) jp1 jp2 jp3)]))

(define (ModDomHelper.jm_createNameValueIndexNodes_4 jp1 jp2 jp3 jp4)
      (cond
        [(and (JR.namedInstance? jp1 "Document") (or (JR.null? jp2) (string? jp2)) (exact-integer? jp3) (or (JR.null? jp4) (string? jp4)))
         ((lambda (_document _elementNameAndNameText _index _valueText)
    (let ([_newNode JR.null])
      (let/ec jreturn
        (set! _newNode (ModDomHelper.jm_createNameValueNodes_3 _document _elementNameAndNameText _valueText))
        (JR.send _newNode jm_appendChild_1 (ModDomHelper.jm_createIndexNode_2 _document _index))
        (jreturn _newNode)))) jp1 jp2 jp3 jp4)]
        [else
         ((lambda (_document _rootNodeName _duplicateNodeName _valueVector)
    (let ([_stringUtil JR.null][_node JR.null][_size JR.null][_value JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _node (JR.send _document jm_createElement_1 _rootNodeName))
        (set! _size (JR.send _valueVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _value (JR.send _stringUtil jm_getNonNull_1 (JR.send _valueVector jm_get_1 _index)))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createNameValueIndexNodes_4 _document _duplicateNodeName _index _value)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node)))) jp1 jp2 jp3 jp4)]))

(define (ModDomHelper.jm_createNodeWithValueNodes_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "Document") (or (JR.null? jp2) (string? jp2)) (JR.namedInstance? jp3 "HashMap"))
         ((lambda (_document _rootNode _hashMap)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 _rootNode))
        (jreturn (ModDomHelper.jm_createNodeWithValueNodes_3 _document _node _hashMap))))) jp1 jp2 jp3)]
        [else
         ((lambda (_document _node _hashMap)
    (let ([_stringUtil JR.null][_keySet JR.null][_keyArray JR.null][_size JR.null][_name JR.null][_anyType JR.null][_value JR.null][_i JR.null])
      (let/ec jreturn
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (set! _keySet (JR.send _hashMap jm_keySet_0))
        (set! _keyArray (JR.send _keySet jm_toArray_0))
        (set! _size (JR.length _keyArray))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _name (vector-ref _keyArray _i))
            (set! _anyType (JR.send _hashMap jm_get_1 _name))
            (set! _value (JR.send _stringUtil jm_getNonNull_1 _anyType))
            (JR.send _node jm_appendChild_1 (ModDomHelper.jm_createTextNode_3 _document _name _value)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _node)))) jp1 jp2 jp3)]))



