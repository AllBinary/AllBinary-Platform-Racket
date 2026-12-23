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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../java/io/DataOutputStream.rkt"
  "../../../../../../../../../java/io/File.rkt"
  "../../../../../../../../../java/io/FileInputStream.rkt"
  "../../../../../../../../../java/io/FileOutputStream.rkt"
  "../../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1 DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/module/DefaultListModelHelper.rkt" (DefaultListModelHelper.jnew_0)])
(lazy-require ["../../../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/GenericProfiles.rkt" (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(lazy-require ["./GenericProfileActionsData.rkt" (GenericProfileActionsData.jstatic_NAME)])
(lazy-require ["./GenericProfileActionData.rkt" (GenericProfileActionData.jstatic_NAME)])
(lazy-require ["./GenericProfileAction.rkt" (GenericProfileAction.jnew_2 GenericProfileAction.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))

(define GenericProfileActions%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions")
    (field [f_logUtil JR.null])
    (field [f_commonFileStrings JR.null])
    (field [f_name JR.null])
    (field [f_genericProfileActionsJPanel JR.null])
    (field [f_actionsDefaultListModelHelper JR.null])
    (field [f_hashMap JR.null])
    (define/public (jm_init_1 _genericProfileActionsJPanel)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setGenericProfileActionsJPanel_1 _genericProfileActionsJPanel)
        (JR.set-field! f_actionsDefaultListModelHelper this (DefaultListModelHelper.jnew_0))
        (JR.send this jm_setHashMap_1 (HashMap.jnew_0)))))
    (define/public (jm_save_0)
    (let ([_idFile JR.null][_idOutData JR.null])
      (let/ec jreturn
        (set! _idFile (FileOutputStream.jnew_1 (JR.concat (JR.concat (GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH) (JR.send this jm_getName_0)) (JR.get-field f__XML (JR.get-field f_commonFileStrings this)))))
        (set! _idOutData (DataOutputStream.jnew_1 _idFile))
        (JR.send _idOutData jm_writeBytes_1 (XmlDocumentHelper.jm_toString_1 (JR.send this jm_toXmlDoc_0))))))
    (define/public (jm_getFile_1 _name)
    (let ([_fileName JR.null])
      (let/ec jreturn
        (set! _fileName (JR.concat (JR.concat (GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH) _name) (JR.get-field f__XML (JR.get-field f_commonFileStrings this))))
        (jreturn (File.jnew_1 _fileName)))))
    (define/public (jm_load_0)
    (let ([_file JR.null][_idFile JR.null])
      (let/ec jreturn
        (set! _file (JR.send this jm_getFile_1 (JR.send this jm_getName_0)))
        (if (JR.send _file jm_isFile_0)
            (begin
            (set! _idFile (FileInputStream.jnew_1 _file))
            (JR.send this jm_fileInit_1 _idFile))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No Profile: " (JR.str (JR.send _file jm_getAbsolutePath_0))) this "Contructor"))))))
    (define/public (jm_fileInit_1 _fileInputStream)
    (let ([_bytes JR.null][_length JR.null][_data JR.null][_endIndex JR.null][_document JR.null][_nameNodeList JR.null][_node JR.null][_nodeList JR.null][_index JR.null])
      (let/ec jreturn
        (set! _bytes (JR.newTypedArray #\B 0 100000))
        (set! _length (JR.send _fileInputStream jm_read_1 _bytes))
        (set! _data (JR.copyString _bytes))
        (set! _endIndex (JR.lastIndexOf _data (char->integer #\>)))
        (set! _document (DomDocumentHelper.jm_create_1 (JR.substring _data 0 (JR.i32 (+ _endIndex 1)))))
        (set! _nameNodeList (JR.send _document jm_getElementsByTagName_1 (GenericProfileActionsData.jstatic_NAME)))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Profiles Specified: " (JR.str (JR.send _nameNodeList jm_getLength_0))) this "Contructor")
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nameNodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _node (JR.send _nameNodeList jm_item_1 _index))
            (set! _nodeList (JR.send _node jm_getChildNodes_0))
            (if (not (JR.null? _nodeList))
                (begin
                (JR.send this jm_initActions_1 _nodeList))
                (begin
                (raise (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Name Node Node Children"))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Loaded: " (JR.str (JR.send (JR.send this jm_getHashMap_0) jm_size_0))) " Configuration Profile Action(s)") this "Contructor")
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0))))
    (define/public (jm_initActions_1 _nodeList)
    (let ([_actionNode JR.null][_genericConfigurationProfileAction JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _actionNode (JR.send _nodeList jm_item_1 _index))
            (if (not (JR.null? _actionNode))
                (begin
                (set! _genericConfigurationProfileAction (GenericProfileAction.jnew_2 (JR.send (JR.send this jm_getGenericProfileActionsJPanel_0) jm_getGenericProfileActionJPanel_0) _actionNode))
                (JR.send (JR.send this jm_getHashMap_0) jm_put_2 (JR.send _genericConfigurationProfileAction jm_getName_0) _genericConfigurationProfileAction)
                (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_add_1 (JR.send _genericConfigurationProfileAction jm_getName_0)))
                (begin
                (raise (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Node Null"))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getDefaultListModelHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_actionsDefaultListModelHelper this)))))
    (define/public (jm_getAction_1 _string)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getHashMap_0) jm_get_1 _string)))))
    (define/public (jm_add_1 _name)
    (let ([_genericProfileAction JR.null])
      (let/ec jreturn
        (set! _genericProfileAction (GenericProfileAction.jnew_1 _name))
        (JR.send (JR.send this jm_getHashMap_0) jm_put_2 (JR.send _genericProfileAction jm_getName_0) _genericProfileAction)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_add_1 (JR.send _genericProfileAction jm_getName_0))
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0)
        (JR.send this jm_save_0))))
    (define/public (jm_remove_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getHashMap_0) jm_remove_1 _name)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_remove_1 _name)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0)
        (JR.send this jm_save_0))))
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "HashMap: " (JR.send _hashMap jm_toString_0)) this "toHashMap()")
        (jreturn _hashMap))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_set JR.null][_actionNameArray JR.null][_size JR.null][_nextActionName JR.null][_nextGenericProfileAction JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfileActionsData.jstatic_NAME)))
        (set! _set (JR.send (JR.send this jm_getHashMap_0) jm_keySet_0))
        (set! _actionNameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _actionNameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _nextActionName (vector-ref _actionNameArray _index))
            (set! _nextGenericProfileAction (JR.send this jm_getAction_1 _nextActionName))
            (JR.send _node jm_appendChild_1 (JR.send _nextGenericProfileAction jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ([_document JR.null][_node JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (set! _node (JR.send this jm_toXmlNode_1 _document))
        (JR.send _document jm_appendChild_1 _node)
        (jreturn _document))))
    (define/public (jm_getGenericProfileActionsJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_genericProfileActionsJPanel this)))))
    (define/public (jm_setGenericProfileActionsJPanel_1 _genericProfileActionsJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_genericProfileActionsJPanel this _genericProfileActionsJPanel))))
    (define/public (jm_getHashMap_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_hashMap this)))))
    (define/public (jm_setHashMap_1 _hashMap)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hashMap this _hashMap))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))))
(define (GenericProfileActions.jclassValue) GenericProfileActions%)
(JR.registerType "GenericProfileActions" GenericProfileActions%)

(define GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH 'jnone)
(define (GenericProfileActions.jstatic_DEFAULT_PROFILE_ACTIONS_PATH)
  (when (eq? GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH 'jnone) (set! GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "actions/")))
  GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH)
(define (GenericProfileActions.jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH value) (set! GenericProfileActions.jcell_DEFAULT_PROFILE_ACTIONS_PATH value))

(define (GenericProfileActions.jinit_2 this _genericProfileActionsJPanel _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonFileStrings this (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_init_1 _genericProfileActionsJPanel)
        (JR.send this jm_load_0))))
(define (GenericProfileActions.jnew_2 _genericProfileActionsJPanel _name)
  (define this (new GenericProfileActions% [jclass "GenericProfileActions"]))
  (GenericProfileActions.jinit_2 this _genericProfileActionsJPanel _name)
  this)

(define (GenericProfileActions.jinit_3 this jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "GenericProfileActionsJPanel") (JR.namedInstance? jp2 "AbPath") (or (JR.null? jp3) (string? jp3)))
         ((lambda (_genericProfileActionsJPanel _abPath _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonFileStrings this (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_init_1 _genericProfileActionsJPanel)
        (JR.send this jm_load_0)))) jp1 jp2 jp3)]
        [else
         ((lambda (_genericProfileActionsJPanel _fileInputStream _name)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonFileStrings this (CommonDataFileStrings.jm_getInstance_0))
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send this jm_init_1 _genericProfileActionsJPanel)
        (JR.send this jm_fileInit_1 _fileInputStream)))) jp1 jp2 jp3)]))

(define (GenericProfileActions.jnew_3 jp1 jp2 jp3)
  (define this (new GenericProfileActions% [jclass "GenericProfileActions"]))
  (GenericProfileActions.jinit_3 this jp1 jp2 jp3)
  this)



