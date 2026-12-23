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
;; package org.allbinary.input.automation.module.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileInputStream.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../java/util/List.rkt")
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/InputAutomationModuleData.rkt" (InputAutomationModuleData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/input/automation/module/NewInputAutomationModulesData.rkt" (NewInputAutomationModulesData.jstatic_NAME)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["./InputAutomationModuleConfiguration.rkt" (InputAutomationModuleConfiguration.jnew_2)])
(provide (all-defined-out))

(define InputAutomationModuleConfigurations%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
    (field [f_logUtil JR.null])
    (field [f_hashMap JR.null])
    (define/public (jm_add_1 _inputAutomationModuleConfiguration)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getHashMap_0) jm_put_2 (JR.send _inputAutomationModuleConfiguration jm_getClassName_0) _inputAutomationModuleConfiguration))))
    (define/public (jm_remove_1 _inputAutomationModuleConfiguration)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getHashMap_0) jm_remove_1 (JR.send _inputAutomationModuleConfiguration jm_getClassName_0)))))
    (define/public (jm_getHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hashMap this)))))
    (define/public (jm_setHashMap_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this _hashMap))))))
(define (InputAutomationModuleConfigurations.jclassValue) InputAutomationModuleConfigurations%)
(JR.registerType "InputAutomationModuleConfigurations" InputAutomationModuleConfigurations%)

(define (InputAutomationModuleConfigurations.jinit_2 this jp1 jp2)
      (cond
        [(and (JR.namedInstance? jp1 "AbeClientInformationInterface") (JR.namedInstance? jp2 "File"))
         ((lambda (_abeClientInformation _file)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_bytes JR.null][_idFile JR.null][_length JR.null][_data JR.null][_endIndex JR.null][_document JR.null][_nodeList JR.null][_nameNodeList JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setHashMap_1 (HashMap.jnew_0))
        (set! _bytes (JR.newTypedArray #\B 0 100000))
        (set! _idFile (FileInputStream.jnew_1 _file))
        (set! _length (JR.send _idFile jm_read_1 _bytes))
        (set! _data (JR.copyString _bytes))
        (set! _endIndex (JR.lastIndexOf _data (char->integer #\>)))
        (set! _document (DomDocumentHelper.jm_create_1 (JR.substring _data 0 (JR.i32 (+ _endIndex 1)))))
        (set! _nodeList (JR.send _document jm_getElementsByTagName_1 (NewInputAutomationModulesData.jstatic_NAME)))
        (when (> (JR.send _nodeList jm_getLength_0) 0)
            (begin
            (set! _nameNodeList (JR.send _document jm_getElementsByTagName_1 (InputAutomationModuleData.jstatic_NAME)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Module(s) Specified: " (JR.str (JR.send _nameNodeList jm_getLength_0))) this "Contructor")
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index (JR.send _nameNodeList jm_getLength_0))
                    (let/ec jcontinue
                (set! _node (JR.send _nameNodeList jm_item_1 _index))
                (JR.send this jm_add_1 (InputAutomationModuleConfiguration.jnew_2 _abeClientInformation _node)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))))) jp1 jp2)]
        [else
         ((lambda (_abeClientInformation _document)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_nameNodeList JR.null][_node JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setHashMap_1 (HashMap.jnew_0))
        (set! _nameNodeList (JR.send _document jm_getElementsByTagName_1 (InputAutomationModuleData.jstatic_NAME)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Module(s) Specified: " (JR.str (JR.send _nameNodeList jm_getLength_0))) this "Contructor")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nameNodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _nameNodeList jm_item_1 _index))
            (JR.send this jm_add_1 (InputAutomationModuleConfiguration.jnew_2 _abeClientInformation _node)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))))) jp1 jp2)]))

(define (InputAutomationModuleConfigurations.jnew_2 jp1 jp2)
  (define this (new InputAutomationModuleConfigurations% [jclass "InputAutomationModuleConfigurations"]))
  (InputAutomationModuleConfigurations.jinit_2 this jp1 jp2)
  this)

(define (InputAutomationModuleConfigurations.jinit_1 this _inputAutomationModuleConfigurationList)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_size JR.null][_inputAutomationModuleConfiguration JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send this jm_setHashMap_1 (HashMap.jnew_0))
        (set! _size (JR.send _inputAutomationModuleConfigurationList jm_size_0))
        (set! _inputAutomationModuleConfiguration JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _inputAutomationModuleConfiguration (JR.send _inputAutomationModuleConfigurationList jm_get_1 _index))
            (JR.send this jm_add_1 _inputAutomationModuleConfiguration))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
(define (InputAutomationModuleConfigurations.jnew_1 _inputAutomationModuleConfigurationList)
  (define this (new InputAutomationModuleConfigurations% [jclass "InputAutomationModuleConfigurations"]))
  (InputAutomationModuleConfigurations.jinit_1 this _inputAutomationModuleConfigurationList)
  this)

(define (InputAutomationModuleConfigurations.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setHashMap_1 (HashMap.jnew_0)))))
(define (InputAutomationModuleConfigurations.jnew_0)
  (define this (new InputAutomationModuleConfigurations% [jclass "InputAutomationModuleConfigurations"]))
  (InputAutomationModuleConfigurations.jinit_0 this)
  this)



