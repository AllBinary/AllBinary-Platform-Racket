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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createTextNode_3)])
(lazy-require ["../../../../../../../../../../org/allbinary/input/media/image/InputImageType.rkt" (InputImageType.jm_getInstance_1)])
(lazy-require ["../../../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./ImageActionScriptOutputData.rkt" (ImageActionScriptOutputData.jstatic_TYPES ImageActionScriptOutputData.jstatic_TYPE)])
(provide (all-defined-out))

(define ImageTypes%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes")
    (field [f_vector JR.null])
    (define/public (jm_getVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vector this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_newNode JR.null][_size JR.null][_imageType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newNode (JR.send _document jm_createElement_1 (ImageActionScriptOutputData.jstatic_TYPES)))
        (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _imageType (JR.send (JR.get-field f_vector this) jm_get_1 _index))
            (JR.send _newNode jm_appendChild_1 (ModDomHelper.jm_createTextNode_3 _document (ImageActionScriptOutputData.jstatic_TYPE) (JR.send _imageType jm_getName_0))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _newNode))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null][_size JR.null][_imageType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 "ImageTypes: ")
        (set! _size (JR.send (JR.get-field f_vector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _imageType (JR.send (JR.get-field f_vector this) jm_get_1 _index))
            (JR.send _stringBuffer jm_append_1 (JR.send _imageType jm_getName_0))
            (when (< _index (JR.i32 (- _size 1)))
                (begin
                (JR.send _stringBuffer jm_append_1 ", "))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (ImageTypes.jclassValue) ImageTypes%)
(JR.registerType "ImageTypes" ImageTypes%)

(define (ImageTypes.jinit_0 this)
    (set-field! f_vector this (BasicArrayListD.jnew_0))
    (let ()
      (let/ec jreturn (void))))
(define (ImageTypes.jnew_0)
  (define this (new ImageTypes% [jclass "ImageTypes"]))
  (ImageTypes.jinit_0 this)
  this)

(define (ImageTypes.jinit_1 this _node)
    (set-field! f_vector this (BasicArrayListD.jnew_0))
    (let ([_nodeList JR.null][_childNode JR.null][_nextImageTypeString JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _childNode (JR.send _nodeList jm_item_1 _index))
            (if (eq? (JR.send (JR.send _childNode jm_getNodeName_0) jm_compareTo_1 (ImageActionScriptOutputData.jstatic_TYPE)) 0)
                (begin
                (set! _nextImageTypeString (DomNodeHelper.jm_getTextNodeValue_1 _childNode))
                (JR.send (JR.send this jm_getVector_0) jm_add_1 (InputImageType.jm_getInstance_1 _nextImageTypeString)))
                (begin
                (raise (JR.newException "Exception" "ImageTypes Unknown Node")))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (ImageTypes.jnew_1 _node)
  (define this (new ImageTypes% [jclass "ImageTypes"]))
  (ImageTypes.jinit_1 this _node)
  this)

(define (ImageTypes.jm_valueOf_1 _anyType)
    (let ([_imageTypes JR.null][_imageType JR.null][_index JR.null])
      (let/ec jreturn
        (set! _imageTypes (ImageTypes.jnew_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.length _anyType))
                (let/ec jcontinue
            (set! _imageType (InputImageType.jm_getInstance_1 (vector-ref _anyType _index)))
            (JR.send (JR.send _imageTypes jm_getVector_0) jm_add_1 _imageType))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _imageTypes))))



