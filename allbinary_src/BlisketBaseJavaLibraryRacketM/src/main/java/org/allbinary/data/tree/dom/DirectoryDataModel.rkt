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
  "../../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"
  "./DomNodeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/data/TransformDocumentFactory.rkt" (TransformDocumentFactory.jm_getInstance_0)])
(lazy-require ["./FileDomDataModel.rkt" (FileDomDataModel.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/logic/visual/transform/TransformInterface.rkt"))

(define DirectoryDataModel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.DirectoryDataModel")
    (field [f_fileBasicArrayList JR.null])
    (field [f_transformDocumentInterface JR.null])
    (field [f_NO_TYPE 0])
    (define/public (jm_getTypeId_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NO_TYPE this)))))
    (define/public (jm_getTransformInfoInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn JR.null))))
    (define/public (jm_setTransformDocumentInterface_1 _transformDocumentInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformDocumentInterface this _transformDocumentInterface))))
    (define/public (jm_getTransformDocumentInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_transformDocumentInterface this)))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_dirNode JR.null][_size JR.null][_nextFile JR.null][_fileNode JR.null][_index JR.null])
      (let/ec jreturn
        (set! _dirNode (JR.send _document jm_createElement_1 "dir"))
        (set! _size (JR.send (JR.get-field f_fileBasicArrayList this) jm_size_0))
        (set! _nextFile JR.null)
        (set! _fileNode JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextFile (JR.send (JR.get-field f_fileBasicArrayList this) jm_get_1 _index))
            (set! _fileNode (JR.send (FileDomDataModel.jnew_1 _nextFile) jm_toXmlNode_1 _document))
            (JR.send _dirNode jm_appendChild_1 _fileNode))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _dirNode))))
    (define/public (jm_toXmlDoc_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0)))))
    (define/public (jm_view_0)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (JR.send this jm_toXmlNode_1 (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0)))
        (JR.send (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getBaseNode_0) jm_appendChild_1 _node)
        (jreturn (XmlDocumentHelper.jm_toString_1 (JR.send (JR.send this jm_getTransformDocumentInterface_0) jm_getDoc_0))))))))
(define (DirectoryDataModel.jclassValue) DirectoryDataModel%)
(JR.registerType "DirectoryDataModel" DirectoryDataModel%)

(define (DirectoryDataModel.jinit_1 this _file)
    
    
    (set-field! f_NO_TYPE this 0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileBasicArrayList this (JR.send (Directory.jm_getInstance_0) jm_search_1 _file))
        (JR.set-field! f_transformDocumentInterface this (TransformDocumentFactory.jm_getInstance_0)))))
(define (DirectoryDataModel.jnew_1 _file)
  (define this (new DirectoryDataModel% [jclass "DirectoryDataModel"]))
  (DirectoryDataModel.jinit_1 this _file)
  this)



