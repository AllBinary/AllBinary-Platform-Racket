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
;; package org.allbinary.logic.communication.http.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/tokens/Tokenizer.rkt" (Tokenizer.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/dhtml/html/name/HtmlNameMathData.rkt" (HtmlNameMathData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["./NameSpaceRequestParamData.rkt" (NameSpaceRequestParamData.jstatic_NAME NameSpaceRequestParamData.jstatic_SEP NameSpaceRequestParamData.jstatic_PROPERTIES NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR)])
(provide (all-defined-out))

(define NameSpaceRequestParam%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.NameSpaceRequestParam")
    (field [f_logUtil JR.null])
    (field [f_nameSpaceVector JR.null])
    (field [f_nameSpacePropertiesHashMap JR.null])
    (field [f_value JR.null])
    (define/public (jm_getPackages_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "NameSpace: " (JR.send (JR.get-field f_nameSpaceVector this) jm_toString_0)) this "getPackages()")))
        (jreturn (JR.get-field f_nameSpaceVector this)))))
    (define/public (jm_getPackageProperties_1 _packageIndex)
    (let ([_packagePropertiesHashMap JR.null])
      (let/ec jreturn
        (set! _packagePropertiesHashMap (JR.send (JR.get-field f_nameSpacePropertiesHashMap this) jm_get_1 (JR.str _packageIndex)))
        (when (JR.null? _packagePropertiesHashMap)
            (begin
            (set! _packagePropertiesHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Package Properties: " (JR.send _packagePropertiesHashMap jm_toString_0)) this "getPackagesProperties()")))
        (jreturn _packagePropertiesHashMap))))
    (define/public (jm_getValue_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nValue: " (JR.get-field f_value this)) this "getValue()")))
        (jreturn (JR.get-field f_value this)))))
    (define/public (jm_generatePackagePropertiesHashMap_1 _properties)
    (let ([_propertiesTokenizer JR.null][_packagePropertiesHashMap JR.null][_propertyVector JR.null][_list JR.null][_propertyTokenizer JR.null][_index JR.null][_size JR.null][_property JR.null][_propertyNameValueVector JR.null][_index2 JR.null][_propertyName JR.null][_propertyValue JR.null])
      (let/ec jreturn
        (set! _propertiesTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_PROPERTIESSEPARATOR)))
        (set! _packagePropertiesHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _propertyVector (JR.send _propertiesTokenizer jm_getTokensFromString_2 _properties (BasicArrayListD.jnew_0)))
        (set! _list (BasicArrayListD.jnew_0))
        (set! _propertyTokenizer (Tokenizer.jnew_1 (JR.get-field f_EQUALS (HtmlNameMathData.jm_getInstance_0))))
        (set! _index 0)
        (set! _size (JR.send _propertyVector jm_size_0))
        (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _property (JR.send _propertyVector jm_get_1 _index))
            (JR.send _list jm_clear_0)
            (set! _propertyNameValueVector (JR.send _propertyTokenizer jm_getTokensFromString_2 _property _list))
            (set! _index2 0)
            (let/ec jbreak (let jloop () (when (< _index2 (JR.send _propertyNameValueVector jm_size_0))
                    (let/ec jcontinue
                (set! _propertyName (JR.send _propertyNameValueVector jm_get_1 (let ([jvalue _index2]) (set! _index2 (JR.i32 (+ _index2 1))) jvalue)))
                (if (> (JR.send _propertyNameValueVector jm_size_0) 1)
                    (begin
                    (set! _propertyValue (JR.send _propertyNameValueVector jm_get_1 (let ([jvalue _index2]) (set! _index2 (JR.i32 (+ _index2 1))) jvalue)))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "\nProperty Name: " _propertyName) "\nProperty Value: ") _propertyValue) this "generatePackagePropertiesHashMap()")))
                    (JR.send _packagePropertiesHashMap jm_put_2 _propertyName _propertyValue))
                    (begin
                    (JR.send _packagePropertiesHashMap jm_put_2 _propertyName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))) (jloop))))) (jloop))))
        (jreturn _packagePropertiesHashMap))))))
(define (NameSpaceRequestParam.jclassValue) NameSpaceRequestParam%)
(JR.registerType "NameSpaceRequestParam" NameSpaceRequestParam%)

(define (NameSpaceRequestParam.jinit_2 this _nameSpace _value)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_beginIndex JR.null][_packages JR.null][_sepTokenizer JR.null][_nameSpaceWithPropertiesVector JR.null][_nameSpaceAndPropertiesTokenizer JR.null][_packageIndex JR.null][_list JR.null][_index JR.null][_size JR.null][_nameSpaceWithProperties JR.null][_nameSpaceAndPropertiesVector JR.null][_packageName JR.null][_properties JR.null][_packagePropertiesHashMap JR.null])
      (let/ec jreturn
        (JR.set-field! f_nameSpaceVector this (BasicArrayListD.jnew_0))
        (JR.set-field! f_nameSpacePropertiesHashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.set-field! f_value this _value)
        (set! _beginIndex (JR.indexOf _nameSpace (NameSpaceRequestParamData.jstatic_NAME)))
        (when (< _beginIndex 0)
            (begin
            (raise (JR.newException "Exception" "Not a NameSpaceRequest"))))
        (set! _packages (JR.substring _nameSpace (JR.i32 (+ (JR.i32 (+ _beginIndex (JR.valueCall (NameSpaceRequestParamData.jstatic_NAME) 'jm_length_0))) (JR.valueCall (NameSpaceRequestParamData.jstatic_SEP) 'jm_length_0)))))
        (set! _sepTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_SEP)))
        (set! _nameSpaceWithPropertiesVector (JR.send _sepTokenizer jm_getTokensFromString_2 _packages (BasicArrayListD.jnew_0)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nSep Tokens: " (JR.send _nameSpaceWithPropertiesVector jm_toString_0)) this "NameSpaceRequestParam()")))
        (set! _nameSpaceAndPropertiesTokenizer (Tokenizer.jnew_1 (NameSpaceRequestParamData.jstatic_PROPERTIES)))
        (set! _packageIndex 0)
        (set! _list (BasicArrayListD.jnew_0))
        (set! _index 0)
        (set! _size (JR.send _nameSpaceWithPropertiesVector jm_size_0))
        (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nameSpaceWithProperties (JR.send _nameSpaceWithPropertiesVector jm_get_1 (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue)))
            (JR.send _list jm_clear_0)
            (set! _nameSpaceAndPropertiesVector (JR.send _nameSpaceAndPropertiesTokenizer jm_getTokensFromString_2 _nameSpaceWithProperties _list))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "\nPackageName and PackageName Properties Tokens: " (JR.send _nameSpaceAndPropertiesVector jm_toString_0)) this "NameSpaceRequestParam()")))
            (when (> (JR.send _nameSpaceAndPropertiesVector jm_size_0) 0)
                (begin
                (set! _packageName (JR.send _nameSpaceAndPropertiesVector jm_get_1 0))
                (when (JR.null? _packageName)
                    (begin
                    (raise (JR.newException "Exception" "Package Name Is Null"))))
                (JR.send (JR.get-field f_nameSpaceVector this) jm_add_1 _packageName)
                (when (> (JR.send _nameSpaceAndPropertiesVector jm_size_0) 1)
                    (begin
                    (set! _properties (JR.send _nameSpaceAndPropertiesVector jm_get_1 1))
                    (set! _packagePropertiesHashMap (JR.send this jm_generatePackagePropertiesHashMap_1 _properties))
                    (JR.send (JR.get-field f_nameSpacePropertiesHashMap this) jm_put_2 (JR.str _packageIndex) _packagePropertiesHashMap)))
                (set! _packageIndex (JR.i32 (+ _packageIndex 1)))))) (jloop))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_HTTPREQUEST (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "NameSpace: " (JR.send (JR.get-field f_nameSpaceVector this) jm_toString_0)) this "NameSpaceRequestParam()"))))))
(define (NameSpaceRequestParam.jnew_2 _nameSpace _value)
  (define this (new NameSpaceRequestParam% [jclass "NameSpaceRequestParam"]))
  (NameSpaceRequestParam.jinit_2 this _nameSpace _value)
  this)



