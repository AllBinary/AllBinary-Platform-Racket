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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/net/URI.rkt"
  "../../../../java/net/URL.rkt"
  "../../../../java/awt/Desktop.rkt"
  "../../../../java/util/List.rkt"
  "../../../../bundle/input/automation/module/configuration/InputAutomationConfigurationModuleChangeListener.rkt"
  "../../../../bundle/input/automation/robot/InputAutomationRobotChangeListener.rkt"
  "../../../../java/awt/Dimension.rkt"
  "../../../../java/awt/EventQueue.rkt"
  "../../../../java/awt/event/ActionEvent.rkt"
  "../../../../java/awt/event/ActionListener.rkt"
  "../../../../java/awt/event/FocusAdapter.rkt"
  "../../../../java/awt/event/FocusEvent.rkt"
  "../../../../java/awt/event/WindowEvent.rkt"
  "../../../../java/awt/event/WindowFocusListener.rkt"
  "../../../../java/lang/Short.rkt"
  "../../../../java/lang/Thread.rkt")
(lazy-require ["../../../../org/allbinary/thread/ARunnable.rkt" (ARunnable.jnew_0 ARunnable.jclassValue ARunnable.jinit_0)])
(lazy-require ["../../../../org/allbinary/globals/AppUrlGlobals.rkt" (AppUrlGlobals.jnew_0)])
(lazy-require ["../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_init_1)])
(lazy-require ["../../../../org/allbinary/gui/dialog/BasicTextJDialog.rkt" (BasicTextJDialog.jnew_1)])
(lazy-require ["../../../../org/allbinary/gui/swing/workers/JListSwingWorker.rkt" (JListSwingWorker.jnew_2)])
(lazy-require ["../../../../org/allbinary/input/automation/configuration/InputAutomationConfigurationFactory.rkt" (InputAutomationConfigurationFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/automation/module/InputAutomationModuleFactoryFactory.rkt" (InputAutomationModuleFactoryFactory.jnew_2)])
(lazy-require ["../../../../org/allbinary/input/automation/module/configuration/InputAutomationModuleConfigurations.rkt" (InputAutomationModuleConfigurations.jnew_0 InputAutomationModuleConfigurations.jnew_1)])
(lazy-require ["../../../../org/allbinary/input/automation/osgi/DesktopBundle.rkt" (DesktopBundle.jnew_0)])
(lazy-require ["../../../../org/allbinary/input/automation/robot/InputRobotFactory.rkt" (InputRobotFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/java/help/JavaHelpUtil.rkt" (JavaHelpUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/system/loader/WebappClassLoaderInfo.rkt" (WebappClassLoaderInfo.jm_setLoader_1)])
(lazy-require ["../../../../org/allbinary/logic/system/security/licensing/InputAutomationClientInformationFactory.rkt" (InputAutomationClientInformationFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../bundle/input/automation/module/configuration/InputAutomationConfigurationModuleChangeListener.rkt"))
(provide (all-from-out "../../../../bundle/input/automation/robot/InputAutomationRobotChangeListener.rkt"))

(define InputAutomationJFrame%
  (class JFrame%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.InputAutomationJFrame")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_inputAutomationModuleConfigurations JR.null])
    (field [f_inputAutomationModuleFactory JR.null])
    (field [f_inputAutomationModuleInterface JR.null])
    (field [f_runnableInterface JR.null])
    (field [f_thread JR.null])
    (field [f_helpSet JR.null])
    (field [f_uri JR.null])
    (field [f_aboutJMenuItem JR.null])
    (field [f_automationModuleConfigurationJPanel JR.null])
    (field [f_gameRobotJTabbedPane JR.null])
    (field [f_helpJMenuItem JR.null])
    (field [f_inputAutomationModuleJList JR.null])
    (field [f_inputAutomationModuleJPanel JR.null])
    (field [f_jScrollPane1 JR.null])
    (field [f_mainJMenuBar JR.null])
    (field [f_modulesJMenuItem JR.null])
    (field [f_noModuleSelectedJDialog JR.null])
    (field [f_noModuleSelectedJLabel JR.null])
    (field [f_optionsJMenu JR.null])
    (field [f_processingJMenu JR.null])
    (field [f_startJMenuItem JR.null])
    (field [f_stopJMenuItem JR.null])
    (field [f_stopOnFocusJCheckBoxMenuItem JR.null])
    (field [f_subscriptionJMenuItem JR.null])
    (field [f_toolsJMenu JR.null])
    (field [f_updatesJMenuItem JR.null])
    (define/public (jm_helpSetAdded_1 _helpSetEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_helpSet this) jm_add_1 (JR.send _helpSetEvent jm_getHelpSet_0)))))
    (define/public (jm_helpSetRemoved_1 _helpSetEvent)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_helpSet this) jm_remove_1 (JR.send _helpSetEvent jm_getHelpSet_0)))))
    (define/public (jm_init_0)
    (let ([_inputAutomationConfigurationFactory JR.null][_inputAutomationModuleConfigurationList JR.null])
      (let/ec jreturn
        (set! _inputAutomationConfigurationFactory (InputAutomationConfigurationFactory.jm_getInstance_0))
        (JR.send _inputAutomationConfigurationFactory jm_init_1 (InputAutomationClientInformationFactory.jm_getInstance_0))
        (set! _inputAutomationModuleConfigurationList (JR.send (JR.get-field f_inputAutomationConfiguration _inputAutomationConfigurationFactory) jm_getInputAutomationModuleConfigurationList_0))
        (if (JR.null? _inputAutomationModuleConfigurationList)
            (begin
            (void))
            (begin
            (JR.set-field! f_inputAutomationModuleConfigurations this (InputAutomationModuleConfigurations.jnew_1 _inputAutomationModuleConfigurationList))))
        (JR.set-field! f_inputAutomationModuleFactory this (InputAutomationModuleFactoryFactory.jnew_2 (JR.get-field f_inputAutomationModuleConfigurations this) this))
        (JR.send (JListSwingWorker.jnew_2 (JR.get-field f_inputAutomationModuleJList this) (JR.send (JR.get-field f_inputAutomationModuleFactory this) jm_getListModel_0)) jm_execute_0)
        (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_setEnabledAt_2 1 #f)
        (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_setSelectedIndex_1 0))))
    (define/public (jm_initComponents_0)
    (let ([_noModuleSelectedJDialogLayout JR.null][_inputAutomationModuleJPanelLayout JR.null][_automationModuleConfigurationJPanelLayout JR.null][_layout JR.null])
      (let/ec jreturn
        (JR.set-field! f_noModuleSelectedJDialog this (JDialog.jnew_0))
        (JR.set-field! f_noModuleSelectedJLabel this (JLabel.jnew_0))
        (JR.set-field! f_gameRobotJTabbedPane this (JTabbedPane.jnew_0))
        (JR.set-field! f_inputAutomationModuleJPanel this (JPanel.jnew_0))
        (JR.set-field! f_jScrollPane1 this (JScrollPane.jnew_0))
        (JR.set-field! f_inputAutomationModuleJList this (JList.jnew_0))
        (JR.set-field! f_automationModuleConfigurationJPanel this (JPanel.jnew_0))
        (JR.set-field! f_mainJMenuBar this (JMenuBar.jnew_0))
        (JR.set-field! f_processingJMenu this (JMenu.jnew_0))
        (JR.set-field! f_startJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_stopJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_optionsJMenu this (JMenu.jnew_0))
        (JR.set-field! f_stopOnFocusJCheckBoxMenuItem this (JCheckBoxMenuItem.jnew_0))
        (JR.set-field! f_toolsJMenu this (JMenu.jnew_0))
        (JR.set-field! f_helpJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_updatesJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_subscriptionJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_modulesJMenuItem this (JMenuItem.jnew_0))
        (JR.set-field! f_aboutJMenuItem this (JMenuItem.jnew_0))
        (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setMinimumSize_1 (Dimension.jnew_2 200 100))
        (JR.send (JR.get-field f_noModuleSelectedJLabel this) jm_setText_1 "Please Select A Module")
        (set! _noModuleSelectedJDialogLayout (GroupLayout.jnew_1 (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_getContentPane_0)))
        (JR.send (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_getContentPane_0) jm_setLayout_1 _noModuleSelectedJDialogLayout)
        (JR.send _noModuleSelectedJDialogLayout jm_setHorizontalGroup_1 (JR.send (JR.send _noModuleSelectedJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send (JR.send _noModuleSelectedJDialogLayout jm_createSequentialGroup_0) jm_addContainerGap_0) jm_addComponent_1 (JR.get-field f_noModuleSelectedJLabel this)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send _noModuleSelectedJDialogLayout jm_setVerticalGroup_1 (JR.send (JR.send _noModuleSelectedJDialogLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_noModuleSelectedJLabel this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 48 (Short.jstatic_MAX_VALUE)))
        (JR.send this jm_setDefaultCloseOperation_1 (WindowConstants.jstatic_EXIT_ON_CLOSE))
        (JR.send this jm_setMinimumSize_1 (Dimension.jnew_2 325 215))
        (JR.send this jm_setResizable_1 #f)
        (JR.send this jm_addWindowFocusListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_formWindowGainedFocus_1 _evt))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_formWindowLostFocus_1 _evt))))]
      [janon (new (class WindowFocusListener% (super-new)
        (define/public (jm_windowGainedFocus_1 _evt) (janon_m1 this _evt))
        (define/public (jm_windowLostFocus_1 _evt) (janon_m2 this _evt))) [jclass "WindowFocusListener"])])
    janon))
        (JR.send this jm_addFocusListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_formFocusGained_1 _evt))))]
      [janon_m2 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_formFocusLost_1 _evt))))]
      [janon (new (class FocusAdapter% (super-new)
        (define/public (jm_focusGained_1 _evt) (janon_m1 this _evt))
        (define/public (jm_focusLost_1 _evt) (janon_m2 this _evt))) [jclass "FocusAdapter"])])
    janon))
        (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_setMinimumSize_1 (Dimension.jnew_2 320 200))
        (JR.send (JR.get-field f_inputAutomationModuleJList this) jm_setMinimumSize_1 (Dimension.jnew_2 200 0))
        (JR.send (JR.get-field f_inputAutomationModuleJList this) jm_addListSelectionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_inputAutomationModuleJListValueChanged_1 _evt))))]
      [janon (new (class ListSelectionListener% (super-new)
        (define/public (jm_valueChanged_1 _evt) (janon_m1 this _evt))) [jclass "ListSelectionListener"])])
    janon))
        (JR.send (JR.get-field f_jScrollPane1 this) jm_setViewportView_1 (JR.get-field f_inputAutomationModuleJList this))
        (set! _inputAutomationModuleJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_inputAutomationModuleJPanel this)))
        (JR.send (JR.get-field f_inputAutomationModuleJPanel this) jm_setLayout_1 _inputAutomationModuleJPanelLayout)
        (JR.send _inputAutomationModuleJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _inputAutomationModuleJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _inputAutomationModuleJPanelLayout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_jScrollPane1 this) (GroupLayout.jstatic_PREFERRED_SIZE) 199 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_2 367 (Short.jstatic_MAX_VALUE))))
        (JR.send _inputAutomationModuleJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _inputAutomationModuleJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGroup_1 (JR.send (JR.send (JR.send _inputAutomationModuleJPanelLayout jm_createSequentialGroup_0) jm_addComponent_4 (JR.get-field f_jScrollPane1 this) (GroupLayout.jstatic_PREFERRED_SIZE) 330 (GroupLayout.jstatic_PREFERRED_SIZE)) jm_addContainerGap_2 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_addTab_2 "Modules" (JR.get-field f_inputAutomationModuleJPanel this))
        (set! _automationModuleConfigurationJPanelLayout (GroupLayout.jnew_1 (JR.get-field f_automationModuleConfigurationJPanel this)))
        (JR.send (JR.get-field f_automationModuleConfigurationJPanel this) jm_setLayout_1 _automationModuleConfigurationJPanelLayout)
        (JR.send _automationModuleConfigurationJPanelLayout jm_setHorizontalGroup_1 (JR.send (JR.send _automationModuleConfigurationJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 566 (Short.jstatic_MAX_VALUE)))
        (JR.send _automationModuleConfigurationJPanelLayout jm_setVerticalGroup_1 (JR.send (JR.send _automationModuleConfigurationJPanelLayout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 334 (Short.jstatic_MAX_VALUE)))
        (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_addTab_2 "Configuration" (JR.get-field f_automationModuleConfigurationJPanel this))
        (JR.send (JR.get-field f_processingJMenu this) jm_setText_1 "Processing")
        (JR.send (JR.get-field f_processingJMenu this) jm_setToolTipText_1 "Set module processing state")
        (JR.send (JR.get-field f_startJMenuItem this) jm_setText_1 (JR.get-field f_START (JR.get-field f_commonStrings this)))
        (JR.send (JR.get-field f_startJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_startJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_startJMenuItem this))
        (JR.send (JR.get-field f_stopJMenuItem this) jm_setText_1 "Stop")
        (JR.send (JR.get-field f_stopJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_stopJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_processingJMenu this) jm_add_1 (JR.get-field f_stopJMenuItem this))
        (JR.send (JR.get-field f_mainJMenuBar this) jm_add_1 (JR.get-field f_processingJMenu this))
        (JR.send (JR.get-field f_optionsJMenu this) jm_setText_1 "Options")
        (JR.send (JR.get-field f_optionsJMenu this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_optionsJMenuActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_stopOnFocusJCheckBoxMenuItem this) jm_setSelected_1 #t)
        (JR.send (JR.get-field f_stopOnFocusJCheckBoxMenuItem this) jm_setEnabled_1 #f)
        (JR.send (JR.get-field f_stopOnFocusJCheckBoxMenuItem this) jm_setLabel_1 "Stop Module On Focus")
        (JR.send (JR.get-field f_stopOnFocusJCheckBoxMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_optionsJMenu this) jm_add_1 (JR.get-field f_stopOnFocusJCheckBoxMenuItem this))
        (JR.send (JR.get-field f_mainJMenuBar this) jm_add_1 (JR.get-field f_optionsJMenu this))
        (JR.send (JR.get-field f_toolsJMenu this) jm_setText_1 "Help")
        (JR.send (JR.get-field f_helpJMenuItem this) jm_setText_1 "Help")
        (JR.send (JR.get-field f_helpJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_helpJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_toolsJMenu this) jm_add_1 (JR.get-field f_helpJMenuItem this))
        (JR.send (JR.get-field f_updatesJMenuItem this) jm_setText_1 "Updates")
        (JR.send (JR.get-field f_updatesJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_updatesJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_toolsJMenu this) jm_add_1 (JR.get-field f_updatesJMenuItem this))
        (JR.send (JR.get-field f_subscriptionJMenuItem this) jm_setText_1 "Subscription")
        (JR.send (JR.get-field f_subscriptionJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_subscriptionJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_toolsJMenu this) jm_add_1 (JR.get-field f_subscriptionJMenuItem this))
        (JR.send (JR.get-field f_modulesJMenuItem this) jm_setText_1 "Module Manager")
        (JR.send (JR.get-field f_modulesJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_modulesJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_toolsJMenu this) jm_add_1 (JR.get-field f_modulesJMenuItem this))
        (JR.send (JR.get-field f_aboutJMenuItem this) jm_setText_1 "About")
        (JR.send (JR.get-field f_aboutJMenuItem this) jm_addActionListener_1 (let* (
      [janon_m1 (lambda (janonSelf _evt)
    (let ()
      (let/ec jreturn
                (send this jm_aboutJMenuItemActionPerformed_1 _evt))))]
      [janon (new (class ActionListener% (super-new)
        (define/public (jm_actionPerformed_1 _evt) (janon_m1 this _evt))) [jclass "ActionListener"])])
    janon))
        (JR.send (JR.get-field f_toolsJMenu this) jm_add_1 (JR.get-field f_aboutJMenuItem this))
        (JR.send (JR.get-field f_mainJMenuBar this) jm_add_1 (JR.get-field f_toolsJMenu this))
        (JR.send this jm_setJMenuBar_1 (JR.get-field f_mainJMenuBar this))
        (set! _layout (GroupLayout.jnew_1 (JR.send this jm_getContentPane_0)))
        (JR.send (JR.send this jm_getContentPane_0) jm_setLayout_1 _layout)
        (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_gameRobotJTabbedPane this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 571 (Short.jstatic_MAX_VALUE)))
        (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addComponent_5 (JR.get-field f_gameRobotJTabbedPane this) (JR.get-field f_TRAILING (GroupLayout.jstatic_Alignment)) (GroupLayout.jstatic_DEFAULT_SIZE) 359 (Short.jstatic_MAX_VALUE)))
        (JR.send this jm_pack_0))))
    (define/public (jm_subscriptionJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "subscriptionJMenuItemActionPerformed" _e)))])
            (JR.send (Desktop.jm_getDesktop_0) jm_browse_1 (JR.get-field f_uri this))))))
    (define/public (jm_updatesJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "updatesJMenuItemActionPerformed" _e)))])
            (JR.send (Desktop.jm_getDesktop_0) jm_browse_1 (JR.get-field f_uri this))))))
    (define/public (jm_aboutJMenuItemActionPerformed_1 _evt)
    (let ([_textJDialog JR.null])
      (let/ec jreturn
        (set! _textJDialog (BasicTextJDialog.jnew_1 "Copyright (c) 2002-2007 AllBinary"))
        (JR.send _textJDialog jm_setVisible_1 #t)
        (JR.send _textJDialog jm_setLocationRelativeTo_1 this))))
    (define/public (jm_modulesJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "modulesJMenuItemActionPerformed" _e)))])
            (JR.send (DesktopBundle.jnew_0) jm_start_0)))))
    (define/public (jm_helpJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JavaHelpUtil.jm_getInstance_0) jm_show_1 (JR.get-field f_helpSet this)))))
    (define/public (jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_optionsJMenuActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_formWindowLostFocus_1 _evt)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Nothing" this "focusLost"))))
    (define/public (jm_formWindowGainedFocus_1 _evt)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_stopOnFocusJCheckBoxMenuItem this) jm_isSelected_0)
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Stopping" this "focusGained")
            (when (not (JR.null? (JR.get-field f_runnableInterface this)))
                (begin
                (JR.send (JR.get-field f_runnableInterface this) jm_setRunning_1 #f))))))))
    (define/public (jm_formFocusLost_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_formFocusGained_1 _evt)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_inputAutomationModuleJListValueChanged_1 _evt)
    (let ([_gameAutomationRobotModuleNameString JR.null][_layout JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "gameAutomationRobotModuleJListValueChanged" _e)))])
            (set! _gameAutomationRobotModuleNameString (JR.send (JR.get-field f_inputAutomationModuleJList this) jm_getSelectedValue_0))
            (if (not (JR.null? _gameAutomationRobotModuleNameString))
                (begin
                (JR.set-field! f_inputAutomationModuleInterface this (JR.send (JR.get-field f_inputAutomationModuleFactory this) jm_getInstance_1 _gameAutomationRobotModuleNameString))
                (JR.send (JR.send this jm_getAutomationModuleConfigurationJPanel_0) jm_removeAll_0)
                (set! _layout (JR.send (JR.send this jm_getAutomationModuleConfigurationJPanel_0) jm_getLayout_0))
                (JR.send _layout jm_setHorizontalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 395 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send (JR.get-field f_inputAutomationModuleInterface this) jm_getConfigurationJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
                (JR.send _layout jm_setVerticalGroup_1 (JR.send (JR.send (JR.send _layout jm_createParallelGroup_1 (JR.get-field f_LEADING (GroupLayout.jstatic_Alignment))) jm_addGap_3 0 256 (Short.jstatic_MAX_VALUE)) jm_addComponent_4 (JR.send (JR.get-field f_inputAutomationModuleInterface this) jm_getConfigurationJPanel_0) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
                (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_setEnabledAt_2 1 #t)
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat (JR.concat "Setting Module: " _gameAutomationRobotModuleNameString) " and Configuration JPanel") this "gameAutomationRobotModuleJListValueChanged"))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Module name was null" this "gameAutomationRobotModuleJListValueChanged")
                (JR.send (JR.get-field f_gameRobotJTabbedPane this) jm_setEnabledAt_2 1 #f)))))))
    (define/public (jm_stopJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_runnableInterface this)))
            (begin
            (JR.send (JR.get-field f_runnableInterface this) jm_setRunning_1 #f))
            (begin
            (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setVisible_1 #t)
            (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setLocationRelativeTo_1 this))))))
    (define/public (jm_startJMenuItemActionPerformed_1 _evt)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "startJMenuItemActionPerformed" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Starting" this "startJMenuItemActionPerformed")
            (if (not (JR.null? (JR.get-field f_inputAutomationModuleInterface this)))
                (begin
                (JR.set-field! f_runnableInterface this (JR.send (JR.get-field f_inputAutomationModuleInterface this) jm_getInstance_0))
                (if (not (JR.null? (JR.get-field f_runnableInterface this)))
                    (begin
                    (JR.set-field! f_thread this (Thread.jnew_1 (JR.get-field f_runnableInterface this)))
                    (JR.send (JR.get-field f_thread this) jm_setPriority_1 (JR.i32 (+ (Thread.jstatic_MIN_PRIORITY) 1)))
                    (JR.send (JR.get-field f_thread this) jm_start_0))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Runnnable was null" this "startJMenuItemActionPerformed")
                    (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setVisible_1 #t)
                    (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setLocationRelativeTo_1 this))))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "InputAutomationModuleInterface was null" this "startJMenuItemActionPerformed")
                (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setVisible_1 #t)
                (JR.send (JR.get-field f_noModuleSelectedJDialog this) jm_setLocationRelativeTo_1 this)))))))
    (define/public (jm_getAutomationModuleConfigurationJPanel_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_automationModuleConfigurationJPanel this)))))
    (define/public (jm_setAutomationModuleConfigurationJPanel_1 _automationModuleConfigurationJPanel)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_automationModuleConfigurationJPanel this _automationModuleConfigurationJPanel))))
    (define/public (jm_onAdd_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "InputAutomationRobotChangeEvent"))
         ((lambda (_inputAutomationRobotChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onAdd" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "onAdd")
            (JR.send (InputRobotFactory.jm_getInstance_0) jm_add_1 (JR.send (JR.send _inputAutomationRobotChangeEvent jm_getInputAutomationRobotInterfaceWrapper_0) jm_getInputRobotInterface_0)))))) jp1)]
        [else
         ((lambda (_inputAutomationConfigurationChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onAdd" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "onAdd")
            (JR.send (JR.get-field f_inputAutomationModuleConfigurations this) jm_add_1 (JR.send _inputAutomationConfigurationChangeEvent jm_getInputAutomationModuleConfiguration_0))
            (JR.send this jm_init_0))))) jp1)]))
    (define/public (jm_onRemove_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "InputAutomationRobotChangeEvent"))
         ((lambda (_inputAutomationRobotChangeEvent)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onRemove" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "onRemove")
            (JR.send (InputRobotFactory.jm_getInstance_0) jm_add_1 (JR.send (JR.send _inputAutomationRobotChangeEvent jm_getInputAutomationRobotInterfaceWrapper_0) jm_getInputRobotInterface_0)))))) jp1)]
        [else
         ((lambda (_inputAutomationConfigurationChangeEvent)
    (let ([_inputAutomationConfiguration JR.null][_inputAutomationModuleConfigurationList JR.null][_logUtil JR.null][_commonStrings JR.null][_inputAutomationModuleConfigurations JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "onRemove" _e)))])
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "onRemove")
            (set! _inputAutomationConfiguration (JR.get-field f_inputAutomationConfiguration (InputAutomationConfigurationFactory.jm_getInstance_0)))
            (set! _inputAutomationModuleConfigurationList (JR.send _inputAutomationConfiguration jm_getInputAutomationModuleConfigurationList_0))
            (when (JR.null? _inputAutomationModuleConfigurationList)
                (begin
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send _logUtil jm_putF_3 (JR.concat "inputAutomationModuleConfigurationList: " (JR.str _inputAutomationModuleConfigurationList)) this (JR.get-field f_INIT _commonStrings))
                (raise (JR.newException "Exception"))))
            (set! _inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.jnew_1 (JR.send _inputAutomationConfiguration jm_getInputAutomationModuleConfigurationList_0)))
            (JR.send _inputAutomationModuleConfigurations jm_remove_1 (JR.send _inputAutomationConfigurationChangeEvent jm_getInputAutomationModuleConfiguration_0))
            (JR.send this jm_init_0))))) jp1)]))))
(define (InputAutomationJFrame.jclassValue) InputAutomationJFrame%)
(JR.registerType "InputAutomationJFrame" InputAutomationJFrame%)

(define InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME 'jnone)
(define (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME)
  (when (eq? InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME 'jnone) (set! InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME JR.null))
  InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME)
(define (InputAutomationJFrame.jsetstatic_INPUTAUTOMATION_JFRAME value) (set! InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME value))

(define (InputAutomationJFrame.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_inputAutomationModuleConfigurations this (InputAutomationModuleConfigurations.jnew_0))
    
    
    
    
    
    (set-field! f_uri this (URI.jnew_1 "http://geocities.com/allbinary/"))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (let ([_url JR.null][_imageIcon JR.null])
      (let/ec jreturn
        (JR.send this jm_initComponents_0)
        (set! _url (JR.classCall (JR.javaClass this) 'jm_getResource_1 "/help/Help.hs"))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "URL: " (JR.str _url)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)))
        (JR.set-field! f_helpSet this (JR.send (JavaHelpUtil.jm_getInstance_0) jm_getHelpSet_1 _url))
        (set! _url (JR.classCall (JR.javaClass this) 'jm_getResource_1 "/resources/allbinaryicon8bit.jpg"))
        (set! _imageIcon (ImageIcon.jnew_1 _url))
        (JR.send this jm_setIconImage_1 (JR.send _imageIcon jm_getImage_0))
        (JR.send this jm_init_0))))
(define (InputAutomationJFrame.jnew_0)
  (define this (new InputAutomationJFrame% [jclass "InputAutomationJFrame"]))
  (InputAutomationJFrame.jinit_0 this)
  this)

(define (InputAutomationJFrame.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME)))))

(define (InputAutomationJFrame.jm_destroy_0)
    (let ()
      (let/ec jreturn
        (JR.send (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME) jm_setVisible_1 #f))))

(define (InputAutomationJFrame.jm_create_1 _inputAutomationBundleActivatorListenerInterface)
    (let ([_appUrlGlobals JR.null][_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (LogConfigTypeFactory.jm_getInstance_0)
        (set! _appUrlGlobals (AppUrlGlobals.jnew_0))
        (JR.send _appUrlGlobals jm_setWebappPath_1 "G:/mnt/bc/mydev/work_automation/automation/run/")
        (URLGLOBALS.jm_init_1 _appUrlGlobals)
        (WebappClassLoaderInfo.jm_setLoader_1 (JR.classCall (JR.javaClass _appUrlGlobals) 'jm_getClassLoader_0))
        (EventQueue.jm_invokeLater_1 (let* (
      [janon_m1 (lambda (janonSelf) (let ([this janonSelf])
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
                (set! _logUtil (LogUtil.jm_getInstance_0))
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
                    (send _logUtil jm_put_4 (get-field f_EXCEPTION _commonStrings) janonSelf (get-field f_RUN _commonStrings) _e)))])
                    (send _logUtil jm_putF_3 "Running" janonSelf (get-field f_RUN _commonStrings))
                    (set! InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME (InputAutomationJFrame.jnew_0))
                    (send (InputRobotFactory.jm_getInstance_0) jm_addListener_1 (InputAutomationJFrame.jm_getInstance_0))
                    (when (not (JR.null? _inputAutomationBundleActivatorListenerInterface))
                        (begin
                        (send _inputAutomationBundleActivatorListenerInterface jm_registerAsService_0)
                        (send _inputAutomationBundleActivatorListenerInterface jm_useServices_0)))
                    (send (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME) jm_setVisible_1 #t))))))]
      [janon (new (class (ARunnable.jclassValue) (super-new)
        (define/override (jm_run_0) (janon_m1 this))) [jclass "ARunnable"])])
    (JR.clinitChain (ARunnable.jclassValue))
    (ARunnable.jinit_0 janon)
    janon)))))

(define (InputAutomationJFrame.jm_main_1 _args)
    (let ()
      (let/ec jreturn
        (InputAutomationJFrame.jm_create_1 JR.null))))



