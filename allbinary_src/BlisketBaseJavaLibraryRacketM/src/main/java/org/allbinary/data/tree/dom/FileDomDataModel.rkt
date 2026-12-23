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
  "./DomNodeInterface.rkt")
(lazy-require ["./FileTableMapping.rkt" (FileTableMapping.jnew_1)])
(lazy-require ["./ModDomHelper.rkt" (ModDomHelper.jm_createNodeWithValueNodes_3)])
(provide (all-defined-out))
(provide (all-from-out "./DomNodeInterface.rkt"))

(define FileDomDataModel%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.FileDomDataModel")
    (field [f_file JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ([_tableMappingInterface JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _tableMappingInterface (FileTableMapping.jnew_1 (JR.get-field f_file this)))
        (set! _hashMap (JR.send _tableMappingInterface jm_toHashMap_0))
        (jreturn (ModDomHelper.jm_createNodeWithValueNodes_3 _document "file" _hashMap)))))))
(define (FileDomDataModel.jclassValue) FileDomDataModel%)
(JR.registerType "FileDomDataModel" FileDomDataModel%)

(define (FileDomDataModel.jinit_1 this _file)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_file this _file))))
(define (FileDomDataModel.jnew_1 _file)
  (define this (new FileDomDataModel% [jclass "FileDomDataModel"]))
  (FileDomDataModel.jinit_1 this _file)
  this)



