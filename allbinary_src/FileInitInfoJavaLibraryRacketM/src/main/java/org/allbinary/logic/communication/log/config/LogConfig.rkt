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
;; package org.allbinary.logic.communication.log.config

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/DomSearchHelper.rkt" (DomSearchHelper.jm_getNode_2 DomSearchHelper.jm_getAllNodes_2)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/globals/PATH_GLOBALS.rkt" (PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeData.rkt" (LogConfigTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jm_getInstance_1)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypesData.rkt" (LogConfigTypesData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/io/AbFileLocalInputStream.rkt" (AbFileLocalInputStream.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1)])
(lazy-require ["../../../../../../org/allbinary/logic/java/bool/BooleanUtil.rkt" (BooleanUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LogConfigData.rkt" (LogConfigData.jm_getInstance_0)])
(provide (all-defined-out))

(define LogConfig%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.LogConfig")
    (field [f_isEnabled #f])
    (field [f_name JR.null])
    (field [f_description JR.null])
    (field [f_path JR.null])
    (field [f_fileName JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_isEnabled_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_isEnabled this)))))
    (define/public (jm_enable_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isEnabled this #t))))
    (define/public (jm_disable_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isEnabled this #f))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_getFileName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_fileName this)))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setDescription_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_description this _value))))
    (define/public (jm_setPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_path this _value))))
    (define/public (jm_setFileName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fileName this _value))))
    (define/public (jm_getDoc_0)
    (let ([_stringBuffer JR.null][_file JR.null][_document JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INIT_PATH (PATH_GLOBALS.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getFileName_0))
        (set! _file (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
        (set! _document (DomDocumentHelper.jm_create_1 (AbFileLocalInputStream.jnew_1 _file)))
        (jreturn _document))))
    (define/public (jm_getTypeVector_0)
    (let ([_logKeyVector JR.null][_document JR.null][_logConfigTypesNodeList JR.null][_logConfigTypesNode JR.null][_logConfigTypeNodeVector JR.null][_size JR.null][_node JR.null][_logType JR.null][_i JR.null])
      (let/ec jreturn
        (set! _logKeyVector (BasicArrayListD.jnew_0))
        (set! _document (JR.send this jm_getDoc_0))
        (set! _logConfigTypesNodeList (JR.send _document jm_getElementsByTagName_1 (JR.get-field f_NAME (LogConfigTypesData.jm_getInstance_0))))
        (set! _logConfigTypesNode (JR.send _logConfigTypesNodeList jm_item_1 0))
        (set! _logConfigTypeNodeVector (DomSearchHelper.jm_getAllNodes_2 (JR.get-field f_NAME (LogConfigTypeData.jm_getInstance_0)) (JR.send _logConfigTypesNode jm_getChildNodes_0)))
        (set! _size (JR.send _logConfigTypeNodeVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _node (JR.send _logConfigTypeNodeVector jm_get_1 _i))
            (set! _logType (LogConfigTypes.jm_getInstance_1 _node))
            (JR.send _logKeyVector jm_add_1 _logType))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _logKeyVector))))))
(define (LogConfig.jclassValue) LogConfig%)
(JR.registerType "LogConfig" LogConfig%)

(define (LogConfig.jinit_4 this _aName _aDescription _aPath _aFileName)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_isEnabled this #f)
        (JR.set-field! f_name this _aName)
        (JR.set-field! f_description this _aDescription)
        (JR.set-field! f_path this _aPath)
        (JR.set-field! f_fileName this _aFileName))))
(define (LogConfig.jnew_4 _aName _aDescription _aPath _aFileName)
  (define this (new LogConfig% [jclass "LogConfig"]))
  (LogConfig.jinit_4 this _aName _aDescription _aPath _aFileName)
  this)

(define (LogConfig.jinit_1 this _node)
    
    
    
    
    
    (let ([_enabledValueNode JR.null][_isEnabledString JR.null][_logConfigData JR.null][_nameValueNode JR.null][_descriptionValueNode JR.null][_fileValueNode JR.null])
      (let/ec jreturn
        (set! _enabledValueNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)) (JR.send _node jm_getChildNodes_0)))
        (set! _isEnabledString (DomNodeHelper.jm_getTextNodeValue_1 _enabledValueNode))
        (JR.set-field! f_isEnabled this (JR.send (BooleanUtil.jm_getInstance_0) jm_getFromString_1 _isEnabledString))
        (set! _logConfigData (LogConfigData.jm_getInstance_0))
        (set! _nameValueNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_NAME _logConfigData) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_name this (DomNodeHelper.jm_getTextNodeValue_1 _nameValueNode))
        (set! _descriptionValueNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_DESCRIPTION _logConfigData) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_description this (DomNodeHelper.jm_getTextNodeValue_1 _descriptionValueNode))
        (set! _fileValueNode (DomSearchHelper.jm_getNode_2 (JR.get-field f_FILE _logConfigData) (JR.send _node jm_getChildNodes_0)))
        (JR.set-field! f_fileName this (DomNodeHelper.jm_getTextNodeValue_1 _fileValueNode)))))
(define (LogConfig.jnew_1 _node)
  (define this (new LogConfig% [jclass "LogConfig"]))
  (LogConfig.jinit_1 this _node)
  this)



