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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/file/CryptFileReader.rkt" (CryptFileReader.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbFilePath.rkt" (AbFilePath.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData.rkt" (TransformInfoTemplateData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./URIResolverStrings.rkt" (URIResolverStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define StoreUriResolver%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.StoreUriResolver")
    (field [f_logUtil JR.null])
    (field [f_uriResolverStrings JR.null])
    (field [f_basicURIResolver JR.null])
    (field [f_parentTransformInfoInterface JR.null])
    (define/public (jm_resolve_2 _href _base)
    (let ([_stringBuffer JR.null][_transformInfoHttpStoreInterface JR.null][_fileAbPath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "TransformerException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise (TransformerException.jnew_1 _e))))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (set! _transformInfoHttpStoreInterface (JR.get-field f_parentTransformInfoInterface this))
            (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getMainPath_0)) jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) jm_append_1 (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0)) jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0))) jm_append_1 _href)
            (set! _fileAbPath (AbFilePath.jnew_1 (JR.send _stringBuffer jm_toString_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_XMLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send _stringBuffer jm_delete_2 0 (JR.valueCall _stringBuffer 'jm_length_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_ATTEMPT (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 _href)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_BASE (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 _base)
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEW_PATH (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send _fileAbPath jm_toString_0))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_NOTE (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_URL_GLOBAL (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.get-field f_REQUIRED_EXTENSION (JR.get-field f_uriResolverStrings this)))
                (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_basicURIResolver this) jm_getExtension_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this (JR.get-field f_RESOLVE (JR.get-field f_uriResolverStrings this)))))
            (jreturn (StreamSource.jnew_1 (JR.send (CryptFileReader.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0))) jm_getInputStream_1 _fileAbPath)))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn "StoreUriResolver - Does not work without webapp path should be changed")))])
            (jreturn (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) "{Store Name if Any}/{import url}"))))))))
(define (StoreUriResolver.jclassValue) StoreUriResolver%)
(JR.registerType "StoreUriResolver" StoreUriResolver%)

(define (StoreUriResolver.jinit_2 this _parentTransformInfoInterface _basicURIResolver)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_uriResolverStrings this (URIResolverStrings.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_parentTransformInfoInterface this _parentTransformInfoInterface)
        (JR.set-field! f_basicURIResolver this _basicURIResolver))))
(define (StoreUriResolver.jnew_2 _parentTransformInfoInterface _basicURIResolver)
  (define this (new StoreUriResolver% [jclass "StoreUriResolver"]))
  (StoreUriResolver.jinit_2 this _parentTransformInfoInterface _basicURIResolver)
  this)



