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
;; package org.allbinary.input.automation.module.generic.configuration.profile

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/io/DataOutputStream.rkt"
  "../../../../../../../../java/io/File.rkt"
  "../../../../../../../../java/io/FileInputStream.rkt"
  "../../../../../../../../java/io/FileOutputStream.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../java/util/Set.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"
  "../../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1 DomDocumentHelper.jm_create_0)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/document/XmlDocumentHelper.rkt" (XmlDocumentHelper.jm_toString_1)])
(lazy-require ["../../../../../../../../org/allbinary/input/automation/module/DefaultListModelHelper.rkt" (DefaultListModelHelper.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData.rkt" (GenericProfileActionData.jstatic_NAME)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./GenericProfilesData.rkt" (GenericProfilesData.jstatic_NAME)])
(lazy-require ["./GenericProfileData.rkt" (GenericProfileData.jstatic_NAME)])
(lazy-require ["./GenericProfile.rkt" (GenericProfile.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/DomNodeInterface.rkt"))
(provide (all-from-out "../../../../../../../../org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface.rkt"))

(define GenericProfiles%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles")
    (field [f_logUtil JR.null])
    (field [f_hashMap JR.null])
    (field [f_profilesDefaultListModelHelper JR.null])
    (field [f_fileName JR.null])
    (define/public (jm_initProfiles_1 _node)
    (let ([_nodeList JR.null][_profileNameNode JR.null][_genericProfile JR.null][_index JR.null])
      (let/ec jreturn
        (set! _nodeList (JR.send _node jm_getChildNodes_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _nodeList jm_getLength_0))
                (let/ec jcontinue
            (set! _profileNameNode (JR.send _nodeList jm_item_1 _index))
            (when (eq? (JR.send (JR.send _profileNameNode jm_getNodeName_0) jm_compareTo_1 (GenericProfileData.jstatic_NAME)) 0)
                (begin
                (set! _genericProfile (GenericProfile.jnew_1 _profileNameNode))
                (JR.send (JR.get-field f_hashMap this) jm_put_2 (JR.send _genericProfile jm_getName_0) _genericProfile)
                (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_add_1 (JR.send _genericProfile jm_getName_0)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getDefaultListModelHelper_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_profilesDefaultListModelHelper this)))))
    (define/public (jm_get_1 _name)
    (let ([_genericProfile JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _genericProfile (JR.send (JR.get-field f_hashMap this) jm_get_1 _name))
        (when (JR.null? _genericProfile)
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat (JR.concat "No Generic Profile Named: " _name) " availability was: ") (JR.str (JR.get-field f_hashMap this))) this (JR.get-field f_GET _commonStrings))))
        (jreturn _genericProfile))))
    (define/public (jm_add_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashMap this) jm_put_2 _name (GenericProfile.jnew_1 _name))
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_add_1 _name)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0)
        (JR.send this jm_save_0))))
    (define/public (jm_remove_1 _name)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_hashMap this) jm_remove_1 _name)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_remove_1 _name)
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0)
        (JR.send this jm_save_0))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null][_set JR.null][_nameArray JR.null][_size JR.null][_genericProfile JR.null][_index JR.null])
      (let/ec jreturn
        (set! _node (JR.send _document jm_createElement_1 (GenericProfilesData.jstatic_NAME)))
        (set! _set (JR.send (JR.get-field f_hashMap this) jm_keySet_0))
        (set! _nameArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _nameArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _genericProfile (JR.send (JR.get-field f_hashMap this) jm_get_1 (vector-ref _nameArray _index)))
            (JR.send _node jm_appendChild_1 (JR.send _genericProfile jm_toXmlNode_1 _document)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _node))))
    (define/public (jm_toXmlDoc_0)
    (let ([_document JR.null][_node JR.null])
      (let/ec jreturn
        (set! _document (DomDocumentHelper.jm_create_0))
        (set! _node (JR.send this jm_toXmlNode_1 _document))
        (JR.send _document jm_appendChild_1 _node)
        (jreturn _document))))
    (define/public (jm_save_0)
    (let ([_idFile JR.null][_idOutData JR.null][_documentString JR.null])
      (let/ec jreturn
        (set! _idFile (FileOutputStream.jnew_1 (JR.get-field f_fileName this)))
        (set! _idOutData (DataOutputStream.jnew_1 _idFile))
        (set! _documentString (XmlDocumentHelper.jm_toString_1 (JR.send this jm_toXmlDoc_0)))
        (JR.send _idOutData jm_writeBytes_1 _documentString))))))
(define (GenericProfiles.jclassValue) GenericProfiles%)
(JR.registerType "GenericProfiles" GenericProfiles%)

(define GenericProfiles.jcell_DEFAULT_PROFILES_PATH 'jnone)
(define (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH)
  (when (eq? GenericProfiles.jcell_DEFAULT_PROFILES_PATH 'jnone) (set! GenericProfiles.jcell_DEFAULT_PROFILES_PATH "./modules/configs/profiles/"))
  GenericProfiles.jcell_DEFAULT_PROFILES_PATH)
(define (GenericProfiles.jsetstatic_DEFAULT_PROFILES_PATH value) (set! GenericProfiles.jcell_DEFAULT_PROFILES_PATH value))

(define GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH 'jnone)
(define (GenericProfiles.jstatic_DEFAULT_PROFILE_ACTIONS_PATH)
  (when (eq? GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH 'jnone) (set! GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "actions/")))
  GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH)
(define (GenericProfiles.jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH value) (set! GenericProfiles.jcell_DEFAULT_PROFILE_ACTIONS_PATH value))

(define GenericProfiles.jcell_DEFAULT_FILE 'jnone)
(define (GenericProfiles.jstatic_DEFAULT_FILE)
  (when (eq? GenericProfiles.jcell_DEFAULT_FILE 'jnone) (set! GenericProfiles.jcell_DEFAULT_FILE (JR.concat (GenericProfiles.jstatic_DEFAULT_PROFILES_PATH) "profiles.xml")))
  GenericProfiles.jcell_DEFAULT_FILE)
(define (GenericProfiles.jsetstatic_DEFAULT_FILE value) (set! GenericProfiles.jcell_DEFAULT_FILE value))

(define (GenericProfiles.jinit_1 this _fileName)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    
    (let ([_bytes JR.null][_idFile JR.null][_length JR.null][_data JR.null][_endIndex JR.null][_document JR.null][_nodeList JR.null])
      (let/ec jreturn
        (JR.set-field! f_fileName this _fileName)
        (JR.set-field! f_profilesDefaultListModelHelper this (DefaultListModelHelper.jnew_0))
        (JR.set-field! f_hashMap this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (if (JR.send (File.jnew_1 _fileName) jm_isFile_0)
            (begin
            (set! _bytes (JR.newTypedArray #\B 0 100000))
            (set! _idFile (FileInputStream.jnew_1 _fileName))
            (set! _length (JR.send _idFile jm_read_1 _bytes))
            (set! _data (JR.copyString _bytes))
            (set! _endIndex (JR.lastIndexOf _data (char->integer #\>)))
            (set! _document (DomDocumentHelper.jm_create_1 (JR.substring _data 0 (JR.i32 (+ _endIndex 1)))))
            (set! _nodeList (JR.send _document jm_getElementsByTagName_1 (GenericProfilesData.jstatic_NAME)))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Number Of Profiles Specified: " (JR.str (JR.send _nodeList jm_getLength_0))) this "Contructor")
            (if (not (JR.null? _nodeList))
                (begin
                (JR.send this jm_initProfiles_1 (JR.send _nodeList jm_item_1 0)))
                (begin
                (raise (JR.newException "Exception" (JR.concat (GenericProfileActionData.jstatic_NAME) " Name Node Node Children")))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Loaded: " (JR.str (JR.send (JR.get-field f_hashMap this) jm_size_0))) " Configuration Profile Actions") this "Contructor"))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "No Generic Profile: " _fileName) this "Contructor")))
        (JR.send (JR.send this jm_getDefaultListModelHelper_0) jm_initDefaultModelList_0))))
(define (GenericProfiles.jnew_1 _fileName)
  (define this (new GenericProfiles% [jclass "GenericProfiles"]))
  (GenericProfiles.jinit_1 this _fileName)
  this)



