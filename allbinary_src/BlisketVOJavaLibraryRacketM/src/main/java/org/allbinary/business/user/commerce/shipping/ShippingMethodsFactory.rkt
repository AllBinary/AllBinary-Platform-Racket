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
;; package org.allbinary.business.user.commerce.shipping

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/business/user/commerce/shipping/modules/BasicWeightShippingModuleView.rkt" (BasicWeightShippingModuleView.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/user/commerce/shipping/modules/NoShippingModuleView.rkt" (NoShippingModuleView.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/loader/AbeFactory.rkt" (AbeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData.rkt" (TransformInfoObjectConfigData.jm_getInstance_0)])
(lazy-require ["./ShippingMethodsData.rkt" (ShippingMethodsData.jstatic_NAME)])
(lazy-require ["./ShippingMethodData.rkt" (ShippingMethodData.jstatic_NAME ShippingMethodData.jstatic_DEFAULT)])
(provide (all-defined-out))

(define ShippingMethodsFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory")
    (field [f_defaultShippingMethodInterface JR.null])
    (field [f_document JR.null])
    (field [f_shippingVector JR.null])
    (define/public (jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_shippingVector this)))))
    (define/public (jm_getDefaultInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_defaultShippingMethodInterface this)))))))
(define (ShippingMethodsFactory.jclassValue) ShippingMethodsFactory%)
(JR.registerType "ShippingMethodsFactory" ShippingMethodsFactory%)

(define ShippingMethodsFactory.jclinit_done #f)
(define (ShippingMethodsFactory.jclinit)
  (unless ShippingMethodsFactory.jclinit_done
    (set! ShippingMethodsFactory.jclinit_done #t)
    (ShippingMethodsFactory.jinitializer)))

(JR.registerClass! ShippingMethodsFactory% #f ShippingMethodsFactory.jclinit)

(define ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING 'jnone)
(define (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING)
  (ShippingMethodsFactory.jclinit)
  (when (eq? ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING 'jnone) (set! ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING JR.null))
  ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING)
(define (ShippingMethodsFactory.jsetstatic_SHIPPINGMETHODSFILEPATHSTRING value)
  (ShippingMethodsFactory.jclinit) (set! ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING value))

(define ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME 'jnone)
(define (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME)
  (when (eq? ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME 'jnone) (set! ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME "shippingMethods.xml"))
  ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME)
(define (ShippingMethodsFactory.jsetstatic_SHIPPINGMETHODSFILENAME value)
  (ShippingMethodsFactory.jclinit) (set! ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILENAME value))

(define (ShippingMethodsFactory.jinit_2 this _abeClientInformation _storeFrontInterface)
    
    
    
    (let ([_stringBuffer JR.null][_sep JR.null][_abPath JR.null][_data JR.null][_nodeList JR.null][_node JR.null][_shippingMethodNodeChildren JR.null][_shippingMethodNameNode JR.null][_classNameNode JR.null][_shippingMethodClassName JR.null][_shippingMethodInterface JR.null][_defaultShippingMethodNameNode JR.null][_defaultShippingMethodNameNodeValue JR.null][_index JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _sep (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send _storeFrontInterface jm_getName_0))
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILEPATHSTRING))
        (set! _abPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (ShippingMethodsFactory.jstatic_SHIPPINGMETHODSFILENAME)))
        (set! _data (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoObjectConfigData.jm_getInstance_0))) jm_get_1 _abPath))
        (JR.set-field! f_document this (DomDocumentHelper.jm_create_1 _data))
        (JR.set-field! f_shippingVector this (BasicArrayListD.jnew_0))
        (set! _nodeList (JR.send (JR.get-field f_document this) jm_getElementsByTagName_1 (ShippingMethodsData.jstatic_NAME)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _nodeList jm_item_1 _index))
            (set! _shippingMethodNodeChildren (JR.send _node jm_getChildNodes_0))
            (set! _shippingMethodNameNode (DomSearchHelper.jm_getNode_2 (ShippingMethodData.jstatic_NAME) _shippingMethodNodeChildren))
            (set! _classNameNode (DomSearchHelper.jm_getNode_2 (DynamicObjectData.jstatic_NAME) (JR.send _shippingMethodNameNode jm_getChildNodes_0)))
            (set! _shippingMethodClassName (DomNodeHelper.jm_getTextNodeValue_1 _classNameNode))
            (set! _shippingMethodInterface (JR.send (AbeFactory.jm_getInstance_0) jm_getInstance_2 _abeClientInformation _shippingMethodClassName))
            (JR.send (JR.get-field f_shippingVector this) jm_add_1 _shippingMethodInterface)
            (set! _defaultShippingMethodNameNode (DomSearchHelper.jm_getNode_2 (ShippingMethodData.jstatic_DEFAULT) (JR.send _shippingMethodNameNode jm_getChildNodes_0)))
            (set! _defaultShippingMethodNameNodeValue (DomNodeHelper.jm_getTextNodeValue_1 _defaultShippingMethodNameNode))
            (when (and (not (JR.null? _defaultShippingMethodNameNodeValue)) (eq? (JR.compareTo _defaultShippingMethodNameNodeValue (ShippingMethodData.jstatic_DEFAULT)) 0))
                (begin
                (JR.set-field! f_defaultShippingMethodInterface this _shippingMethodInterface))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (when (< (JR.send (JR.get-field f_shippingVector this) jm_size_0) 1)
            (begin
            (JR.set-field! f_defaultShippingMethodInterface this (BasicWeightShippingModuleView.jnew_0))
            (JR.send (JR.get-field f_shippingVector this) jm_add_1 (JR.get-field f_defaultShippingMethodInterface this))
            (JR.send (JR.get-field f_shippingVector this) jm_add_1 (NoShippingModuleView.jnew_0)))))))
(define (ShippingMethodsFactory.jnew_2 _abeClientInformation _storeFrontInterface)
  (ShippingMethodsFactory.jclinit)
  (define this (new ShippingMethodsFactory% [jclass "ShippingMethodsFactory"]))
  (ShippingMethodsFactory.jinit_2 this _abeClientInformation _storeFrontInterface)
  this)

(define (ShippingMethodsFactory.jinitializer)
    (let ([_stringBuffer JR.null][_sep JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (set! _sep (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "generic")
        (JR.send _stringBuffer jm_append_1 _sep)
        (JR.send _stringBuffer jm_append_1 "shipping")
        (JR.send _stringBuffer jm_append_1 _sep)
        (set! ShippingMethodsFactory.jcell_SHIPPINGMETHODSFILEPATHSTRING (JR.send _stringBuffer jm_toString_0)))))



