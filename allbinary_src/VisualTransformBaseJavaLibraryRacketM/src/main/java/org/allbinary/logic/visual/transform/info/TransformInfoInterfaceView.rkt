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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))

(define TransformInfoInterfaceView%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView")
    (field [f_transformInfoInterface JR.null])
    (define/public (jm_toXmlNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.send (JR.get-field f_transformInfoInterface this) jm_toHashMap_0))))))))
(define (TransformInfoInterfaceView.jclassValue) TransformInfoInterfaceView%)
(JR.registerType "TransformInfoInterfaceView" TransformInfoInterfaceView%)

(define (TransformInfoInterfaceView.jinit_1 this _transformInfoInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_transformInfoInterface this _transformInfoInterface))))
(define (TransformInfoInterfaceView.jnew_1 _transformInfoInterface)
  (define this (new TransformInfoInterfaceView% [jclass "TransformInfoInterfaceView"]))
  (TransformInfoInterfaceView.jinit_1 this _transformInfoInterface)
  this)



