% WinDiag knowledge base.

:- dynamic observed_symptom/1.

% -- first 100 facts: symptom descriptions --
symptom_description(no_internet, 'The PC cannot reach the internet.').
symptom_description(internet_working, 'The PC can reach the internet normally in other programs or tests.').
symptom_description(network_link_connected, 'The PC shows a network connection (Wi-Fi or Ethernet).').
symptom_description(other_devices_online, 'Other devices on the same network can get online.').
symptom_description(other_devices_offline, 'Other devices on the same network also cannot get online.').
symptom_description(wifi_network_missing, 'The expected Wi-Fi network does not appear in the list.').
symptom_description(wifi_signal_weak, 'The Wi-Fi signal strength is low.').
symptom_description(wifi_disconnects, 'Wi-Fi keeps dropping and reconnecting.').
symptom_description(airplane_mode_on, 'Airplane mode is turned on.').
symptom_description(wifi_adapter_disabled, 'The Wi-Fi adapter is turned off or disabled.').
symptom_description(dns_name_failure, 'Websites fail with a name-resolution (DNS) error.').
symptom_description(ip_address_missing, 'The network adapter has no valid IP address.').
symptom_description(ip_conflict_notice, 'Windows reports an IP address conflict.').
symptom_description(vpn_connected, 'A VPN connection is active.').
symptom_description(proxy_configured, 'A proxy server is configured.').
symptom_description(network_slow, 'Network transfers are slower than usual.').
symptom_description(only_one_site_fails, 'Only one website or service fails while others load.').
symptom_description(browser_offline, 'The browser reports that it is offline.').
symptom_description(ethernet_link_off, 'The Ethernet port shows no link (unplugged cable or no signal).').
symptom_description(metered_connection, 'The connection is set as metered.').
symptom_description(network_troubleshooter_error, 'The Windows network troubleshooter reports an error.').
symptom_description(boot_repair_loop, 'Windows keeps restarting into automatic repair.').
symptom_description(boot_device_missing, 'The firmware reports no bootable device.').
symptom_description(bootmgr_missing, 'Windows reports that BOOTMGR is missing.').
symptom_description(bcd_error, 'Windows reports a boot configuration data (BCD) error.').
symptom_description(inaccessible_boot_device, 'A stop error says the boot device is inaccessible.').
symptom_description(safe_mode_only, 'Windows starts only in Safe Mode.').
symptom_description(login_screen_unreachable, 'Windows never reaches the sign-in screen.').
symptom_description(black_screen_after_login, 'The screen goes black after signing in.').
symptom_description(recent_update_installed, 'A Windows update was installed shortly before the startup problem began.').
symptom_description(recent_driver_installed, 'A driver was installed or changed shortly before the startup problem began.').
symptom_description(unexpected_shutdown, 'The PC shut down or restarted without warning.').
symptom_description(bsod_repeated, 'Blue screen errors keep recurring.').
symptom_description(boot_slow, 'Startup takes much longer than usual.').
symptom_description(startup_apps_many, 'Many apps are set to start at sign-in.').
symptom_description(high_disk_at_idle, 'Disk activity stays high even when nothing is running.').
symptom_description(high_cpu_at_idle, 'CPU usage stays high even when nothing is running.').
symptom_description(high_memory_use, 'Memory usage is consistently high.').
symptom_description(system_freezes, 'The whole system freezes or stops responding.').
symptom_description(system_lags_after_login, 'The system is sluggish right after sign-in.').
symptom_description(device_hot, 'The device feels unusually hot.').
symptom_description(fan_noise_high, 'The cooling fan runs loudly or constantly.').
symptom_description(storage_space_low, 'The system drive is nearly full.').
symptom_description(app_start_slow, 'Apps take a long time to open.').
symptom_description(file_explorer_slow, 'File Explorer is slow to open or browse folders.').
symptom_description(search_indexing_active, 'Windows Search indexing is running.').
symptom_description(antivirus_scan_active, 'A security scan is running.').
symptom_description(background_update_active, 'An update or download is running in the background.').
symptom_description(power_saver_on, 'Power saver or battery saver mode is on.').
symptom_description(update_download_stuck, 'A Windows update download is stuck.').
symptom_description(update_install_failed, 'A Windows update fails to install.').
symptom_description(update_error_code, 'Windows Update shows an error code.').
symptom_description(update_pending_restart, 'An update is waiting for a restart.').
symptom_description(update_repeatedly_offered, 'The same update is offered again and again.').
symptom_description(update_service_stopped, 'The Windows Update service is not running.').
symptom_description(update_storage_error, 'Windows Update reports not enough disk space.').
symptom_description(update_network_error, 'Windows Update reports a network or connection error.').
symptom_description(date_time_wrong, 'The PC date or time is wrong.').
symptom_description(update_component_error, 'Windows Update reports a component or database error.').
symptom_description(update_driver_conflict, 'An update failure points to a driver conflict.').
symptom_description(device_not_recognized, 'Windows does not recognize a connected device.').
symptom_description(device_manager_warning, 'Device Manager shows a warning on a device.').
symptom_description(driver_missing, 'A device driver is missing.').
symptom_description(driver_outdated, 'A device driver is out of date.').
symptom_description(driver_recent_change, 'A device driver was changed recently.').
symptom_description(usb_disconnects, 'A USB device keeps disconnecting.').
symptom_description(usb_one_port_fails, 'A USB device fails on only one port.').
symptom_description(bluetooth_toggle_missing, 'The Bluetooth toggle is missing from Settings.').
symptom_description(bluetooth_pairing_fails, 'A Bluetooth device will not pair.').
symptom_description(printer_offline, 'The printer shows as offline.').
symptom_description(printer_queue_stuck, 'Print jobs are stuck in the queue.').
symptom_description(audio_no_output, 'No sound comes from the PC.').
symptom_description(audio_wrong_output, 'Sound plays through the wrong output device.').
symptom_description(microphone_missing, 'The microphone is not detected.').
symptom_description(display_resolution_wrong, 'The screen resolution is wrong or cannot be changed.').
symptom_description(display_refresh_wrong, 'The refresh rate is wrong or unsupported.').
symptom_description(display_flicker, 'The display flickers.').
symptom_description(external_display_missing, 'An external monitor is not detected.').
symptom_description(gpu_driver_reset, 'The graphics driver stopped responding and recovered.').
symptom_description(brightness_control_missing, 'The brightness control is missing or does not work.').
symptom_description(disk_file_errors, 'Windows reports file-system or disk errors.').
symptom_description(disk_check_requested, 'Windows asks to scan or repair a drive.').
symptom_description(disk_smart_warning, 'A drive reports a SMART health warning.').
symptom_description(disk_io_slow, 'Reading from or writing to the disk is slow.').
symptom_description(disk_not_visible, 'A drive or volume does not appear in File Explorer.').
symptom_description(bitlocker_recovery_prompt, 'Windows asks for a BitLocker recovery key.').
symptom_description(recycle_bin_corrupt, 'Windows reports that the Recycle Bin is corrupted.').
symptom_description(file_access_denied, 'Windows denies access to a file or folder.').
symptom_description(app_crashes_on_launch, 'An app crashes as soon as it opens.').
symptom_description(app_not_responding, 'An app stops responding.').
symptom_description(app_runtime_error, 'An app shows a runtime error.').
symptom_description(app_install_fails, 'An app installer fails.').
symptom_description(app_update_fails, 'An app fails to update.').
symptom_description(app_compatibility_warning, 'Windows warns that the app may not be compatible.').
symptom_description(app_high_cpu, 'One app uses a very high share of the CPU.').
symptom_description(app_profile_issue, 'The app fails for one user profile but works for another.').
symptom_description(app_network_fails, 'The app cannot connect to its online service.').
symptom_description(app_permission_denied, 'The app reports a permission error.').
symptom_description(app_dependency_missing, 'The app or installer reports a missing prerequisite, runtime component or DLL file.').
symptom_description(bsod_same_stop_code, 'Repeated blue screens show the same stop code.').

% -- second 100 facts: issue descriptions --
issue_description(dns_resolution_problem, network, 'Name resolution may be failing.').
issue_description(device_specific_internet_problem, network, 'The PC is connected to the network but has no internet while other devices work.').
issue_description(upstream_network_outage, network, 'No internet on the PC and on other devices makes a router or ISP-side outage possible.').
issue_description(weak_wifi_coverage, network, 'Weak signal and repeated drops suggest poor coverage or interference.').
issue_description(wifi_adapter_disabled_problem, network, 'A disabled wireless adapter can hide available networks.').
issue_description(airplane_mode_blocking_wifi, network, 'Airplane mode can disable wireless connectivity.').
issue_description(dhcp_address_problem, network, 'The adapter may not be receiving a usable network address.').
issue_description(possible_ip_conflict, network, 'An IP address conflict may interrupt communication.').
issue_description(proxy_configuration_problem, network, 'Proxy settings may affect access to a particular site.').
issue_description(vpn_routing_or_dns_problem, network, 'The active VPN may affect routing or DNS.').
issue_description(network_bandwidth_contention, network, 'Background downloads may be consuming bandwidth.').
issue_description(single_website_problem, network, 'The failure may be specific to one website or service.').
issue_description(browser_configuration_problem, network, 'The browser reports offline although the PC reaches the internet elsewhere, so browser settings or extensions are possible.').
issue_description(ethernet_physical_link_problem, network, 'The physical Ethernet link may not be established.').
issue_description(boot_recovery_after_update, startup, 'The recovery loop began after an update; update-related damage is possible.').
issue_description(boot_device_detection_problem, startup, 'The boot drive may not be detected.').
issue_description(boot_manager_configuration_problem, startup, 'Boot manager or BCD data may be damaged.').
issue_description(boot_configuration_corruption, startup, 'A BCD error with repeated recovery suggests a boot configuration problem.').
issue_description(storage_driver_boot_problem, startup, 'A recent driver change may have affected storage access during boot.').
issue_description(driver_causing_normal_boot_failure, startup, 'Safe Mode working after a driver change points toward a driver or startup component.').
issue_description(sign_in_component_problem, startup, 'A recent update may be associated with failure to reach sign-in.').
issue_description(display_shell_startup_problem, startup, 'A black screen absent in Safe Mode may involve a startup app, shell or display driver.').
issue_description(update_interrupted_startup, startup, 'An unexpected shutdown around an update may have interrupted servicing.').
issue_description(driver_related_boot_instability, startup, 'Repeated stop errors after a driver change make that driver a suspect.').
issue_description(system_hang_or_power_interruption, startup, 'Freezes followed by unexpected shutdowns can have several causes.').
issue_description(recurring_stop_code, startup, 'Repeated blue screens need investigation of the stop code and recent changes.').
issue_description(startup_application_overload, startup, 'Many startup applications can extend startup and sign-in time.').
issue_description(startup_storage_contention, startup, 'High disk activity may contribute to slow startup.').
issue_description(high_memory_use_slowdown, performance, 'High memory use can cause paging and sluggishness.').
issue_description(disk_contention, performance, 'Sustained disk activity can slow File Explorer.').
issue_description(thermal_or_airflow_issue, performance, 'Heat and loud fans may indicate heavy workload or restricted airflow.').
issue_description(startup_load_performance, performance, 'Startup applications may compete for resources after sign-in.').
issue_description(low_system_drive_space, performance, 'Low free space can affect temporary files and application operations.').
issue_description(search_indexing_activity, performance, 'Search indexing may temporarily use disk resources.').
issue_description(security_scan_resource_use, performance, 'A security scan can temporarily raise CPU usage.').
issue_description(update_background_resource_use, performance, 'Update installation can temporarily increase disk activity.').
issue_description(power_saver_performance_limit, performance, 'Power-saving mode may reduce performance to extend battery life.').
issue_description(single_application_cpu_load, performance, 'One application using high CPU can slow the whole system.').
issue_description(slow_storage_folder_browsing, performance, 'Slow storage access may contribute to slow folder browsing.').
issue_description(freeze_with_file_system_errors, performance, 'Freezes with file-system errors require storage-integrity checks.').
issue_description(freeze_with_memory_pressure, performance, 'Memory pressure may contribute to freezing, but is not the only possible cause.').
issue_description(heat_with_cpu_load, performance, 'High CPU use and heat together suggest a sustained workload.').
issue_description(update_download_network_failure, update, 'A stalled download with a network error suggests connectivity trouble.').
issue_description(update_install_error_code, update, 'The update failed and provides an error code for targeted diagnosis.').
issue_description(update_restart_pending, update, 'A pending restart may prevent an update from completing.').
issue_description(update_service_stopped_problem, update, 'A stopped update service may prevent update operations.').
issue_description(update_insufficient_storage, update, 'The update reports insufficient storage and the system drive is low on space.').
issue_description(update_clock_problem, update, 'Incorrect date or time can interfere with secure connections.').
issue_description(update_component_database_issue, update, 'A component or database error may require Windows Update repair.').
issue_description(update_metered_network_restriction, update, 'A metered connection may restrict update downloads.').
issue_description(update_driver_conflict_suspected, update, 'An update failure near a driver change warrants checking driver history.').
issue_description(update_repeated_retry, update, 'Repeated offers indicate the update has not completed successfully.').
issue_description(update_stalled_pending_reboot, update, 'A pending restart may be part of an incomplete update cycle.').
issue_description(update_component_and_storage, update, 'Component errors and low storage can both block servicing.').
issue_description(device_manager_device_warning, drivers, 'A device warning and unrecognized peripheral indicate a device or driver issue.').
issue_description(missing_device_driver, drivers, 'Windows indicates that a device driver is missing.').
issue_description(outdated_driver_suspected, drivers, 'An outdated driver may contribute to device malfunction.').
issue_description(driver_regression, drivers, 'A device warning after a driver change suggests a regression or mismatch.').
issue_description(usb_connection_instability, drivers, 'USB drops can involve cable, port, power, device or driver.').
issue_description(usb_port_specific_fault, drivers, 'Failure isolated to one port suggests a port-specific issue.').
issue_description(bluetooth_adapter_driver, drivers, 'A missing Bluetooth control with a device warning suggests adapter or driver trouble.').
issue_description(bluetooth_pairing_problem, drivers, 'Pairing failure may involve discovery, compatibility or stale pairing data.').
issue_description(printer_driver_or_connection, drivers, 'An offline printer and device warning may indicate connection or driver trouble.').
issue_description(printer_queue_blockage, drivers, 'A stuck queue with offline status prevents jobs progressing.').
issue_description(audio_output_selection, drivers, 'Audio may be routed to a different output device.').
issue_description(audio_device_driver, drivers, 'No sound with a device warning may indicate an audio driver issue.').
issue_description(microphone_permissions_or_driver, drivers, 'A missing microphone and device warning warrant checking driver and privacy settings.').
issue_description(display_driver_or_mode, drivers, 'Unexpected display mode with a driver reset suggests graphics instability.').
issue_description(display_refresh_rate_problem, drivers, 'An unsupported refresh rate together with graphics driver resets suggests a driver or display-mode problem.').
issue_description(display_flicker_refresh_mismatch, drivers, 'Flicker with a wrong refresh rate suggests a refresh-rate mismatch between the PC and the display.').
issue_description(external_display_not_detected, drivers, 'An undetected external monitor with a device warning suggests a cable, adapter or graphics-driver problem.').
issue_description(brightness_control_driver_problem, drivers, 'A missing brightness control with a device warning suggests the display or graphics driver is not working.').
issue_description(storage_device_not_mounted, storage, 'A missing volume and unrecognized device warrant checking hardware detection.').
issue_description(bitlocker_recovery_required, storage, 'A BitLocker recovery prompt requires the valid recovery key; it can follow firmware, hardware or update changes.').
issue_description(recycle_bin_metadata_problem, storage, 'A corrupted Recycle Bin message may involve per-volume metadata or permissions.').
issue_description(file_permissions_problem, storage, 'Access denied may involve permissions, ownership, encryption or policy.').
issue_description(low_storage_capacity, storage, 'Low free space can interfere with normal storage operations.').
issue_description(storage_performance_contention, storage, 'Slow disk operations with high activity may indicate contention or a drive issue.').
issue_description(drive_check_and_smart_warning, storage, 'A disk-check request plus SMART warning raises concern about storage reliability.').
issue_description(external_storage_disconnect, storage, 'External storage disconnects can involve cable, port, power, enclosure or drive.').
issue_description(volume_access_or_mount_problem, storage, 'A missing volume and access-denied message require checking mount, encryption and permissions.').
issue_description(file_system_after_unexpected_shutdown, storage, 'File-system errors after an unexpected shutdown may follow interrupted writes.').
issue_description(slow_disk_app_launch, storage, 'Slow disk access can delay application launch.').
issue_description(bitlocker_access_issue, storage, 'Encryption state may prevent access to protected data.').
issue_description(application_update_network_problem, applications, 'Slow network access may contribute to an application update failure.').
issue_description(application_compatibility_problem, applications, 'A compatibility warning with a launch crash suggests an unsupported configuration.').
issue_description(application_resource_overuse, applications, 'High CPU and high memory use together suggest one app is consuming too many resources.').
issue_description(application_profile_specific_issue, applications, 'Different behavior across profiles may indicate profile-specific settings or cache damage.').
issue_description(application_network_permission, applications, 'An app-specific network failure with permission error may involve firewall or account permissions.').
issue_description(application_privilege_problem, applications, 'A permission error during launch may involve access to a protected resource.').
issue_description(application_runtime_repair, applications, 'A runtime error with a missing dependency or DLL suggests a required runtime may be damaged or absent.').
issue_description(installer_prerequisite_missing, applications, 'An installer reporting a missing prerequisite needs the publisher-specified component.').
issue_description(application_hang_high_cpu, applications, 'An unresponsive process using high CPU is consistent with an application hang.').
issue_description(application_update_runtime_mismatch, applications, 'An update failure with runtime error may indicate a damaged or incompatible component.').
issue_description(application_profile_permissions, applications, 'Profile-specific behavior with access errors suggests checking profile permissions.').
issue_description(application_only_network_failure, applications, 'If other devices work, the failure may be limited to app configuration or endpoint.').
issue_description(application_compatibility_runtime, applications, 'A compatibility warning and runtime failure warrant checking supported Windows versions and dependencies.').
issue_description(installer_failure_low_space, applications, 'An installer failing on a nearly full drive may lack room to unpack or install.').
issue_description(metered_connection_download_limit, network, 'A metered connection can affect background downloads.').
issue_description(application_crash_after_update, applications, 'A launch crash around a failed app update suggests an incomplete application update.').

% -- third 100 facts: recommended next steps --
recommended_action(dns_resolution_problem, 'Compare name resolution on another device and inspect the configured DNS server.').
recommended_action(device_specific_internet_problem, 'Compare its IP address, gateway and DNS settings with a working device.').
recommended_action(upstream_network_outage, 'Check router status and ask the network administrator or ISP if other devices are affected.').
recommended_action(weak_wifi_coverage, 'Move closer to the access point and retest.').
recommended_action(wifi_adapter_disabled_problem, 'Enable the adapter in Windows Settings or Device Manager.').
recommended_action(airplane_mode_blocking_wifi, 'Turn off Airplane mode and check whether Wi-Fi returns.').
recommended_action(dhcp_address_problem, 'Reconnect to the network; ask the administrator to check DHCP if it persists.').
recommended_action(possible_ip_conflict, 'Reconnect to request an address; do not assign a manual address without network-admin guidance.').
recommended_action(proxy_configuration_problem, 'Check whether the proxy is required by the organization before changing it.').
recommended_action(vpn_routing_or_dns_problem, 'If permitted, compare connectivity with the VPN disconnected; contact its administrator.').
recommended_action(network_bandwidth_contention, 'Allow downloads to finish or pause a known nonessential transfer, then retest.').
recommended_action(single_website_problem, 'Test the site on another device and check its official service-status page.').
recommended_action(browser_configuration_problem, 'Try another browser or a private window and review proxy settings.').
recommended_action(ethernet_physical_link_problem, 'Reseat the cable and test a known-good cable and port.').
recommended_action(boot_recovery_after_update, 'Use Windows Recovery Environment and consider uninstalling the latest quality update.').
recommended_action(boot_device_detection_problem, 'Check firmware drive detection; do not change storage-controller mode casually.').
recommended_action(boot_manager_configuration_problem, 'Run Startup Repair from Windows Recovery Environment; do not format partitions.').
recommended_action(boot_configuration_corruption, 'Use Startup Repair and preserve backups and recovery keys.').
recommended_action(storage_driver_boot_problem, 'Use recovery options to roll back the recent driver; avoid changing firmware storage mode as a guess.').
recommended_action(driver_causing_normal_boot_failure, 'Roll back the recent driver or use System Restore if available.').
recommended_action(sign_in_component_problem, 'Try Startup Repair or uninstall the latest quality update from recovery.').
recommended_action(display_shell_startup_problem, 'Check Task Manager for Windows Explorer and review recent display-driver changes.').
recommended_action(update_interrupted_startup, 'Review update history and use recovery options if Windows cannot start.').
recommended_action(driver_related_boot_instability, 'Use Safe Mode to roll it back and record the exact stop code.').
recommended_action(system_hang_or_power_interruption, 'Review Reliability Monitor and Event Viewer timestamps; check power and ventilation.').
recommended_action(recurring_stop_code, 'Record the stop code and use vendor diagnostics before replacing hardware.').
recommended_action(startup_application_overload, 'Disable only nonessential startup apps in Task Manager.').
recommended_action(startup_storage_contention, 'Identify the process using the disk and check drive health.').
recommended_action(high_memory_use_slowdown, 'Sort Task Manager by memory use and close unneeded applications.').
recommended_action(disk_contention, 'Identify the process using the disk and check drive health.').
recommended_action(thermal_or_airflow_issue, 'Use a hard surface and seek service if heat remains abnormal at idle.').
recommended_action(startup_load_performance, 'Disable nonessential startup apps and compare after restart.').
recommended_action(low_system_drive_space, 'Use Windows Storage settings to remove safe temporary files.').
recommended_action(search_indexing_activity, 'Allow expected indexing to finish and inspect Indexing Options if prolonged.').
recommended_action(security_scan_resource_use, 'Allow it to finish; do not disable real-time protection to improve performance.').
recommended_action(update_background_resource_use, 'Keep the device powered and allow the update to complete.').
recommended_action(power_saver_performance_limit, 'Select an appropriate power mode when plugged in, following device guidance.').
recommended_action(single_application_cpu_load, 'Identify the process and check for publisher updates or known issues.').
recommended_action(slow_storage_folder_browsing, 'Check drive health and whether the affected folder is on a network location.').
recommended_action(freeze_with_file_system_errors, 'Back up important files before using disk-repair tools.').
recommended_action(freeze_with_memory_pressure, 'Check memory use and run Windows Memory Diagnostic if appropriate.').
recommended_action(heat_with_cpu_load, 'Identify the process, ensure ventilation and seek service if overheating persists.').
recommended_action(update_download_network_failure, 'Check network stability and retry Windows Update.').
recommended_action(update_install_error_code, 'Record the exact code and KB number; consult current Microsoft guidance.').
recommended_action(update_restart_pending, 'Save work and restart normally, then check Update history.').
recommended_action(update_service_stopped_problem, 'Check service policy; ask IT before changing services on a managed device.').
recommended_action(update_insufficient_storage, 'Free space using Windows Storage settings and retry.').
recommended_action(update_clock_problem, 'Enable automatic time and time-zone settings if appropriate.').
recommended_action(update_component_database_issue, 'Record the error and use the supported Windows Update repair procedure.').
recommended_action(update_metered_network_restriction, 'Check data limits and organizational policy before changing settings.').
recommended_action(update_driver_conflict_suspected, 'Record the device and driver version; use the PC maker package if rollback is needed.').
recommended_action(update_repeated_retry, 'Inspect Update history and the exact error code.').
recommended_action(update_stalled_pending_reboot, 'Restart normally if requested, then check whether the download resumes.').
recommended_action(update_component_and_storage, 'Free safe disk space, then follow the repair steps for the reported error.').
recommended_action(device_manager_device_warning, 'Record the device name and status code in Device Manager.').
recommended_action(missing_device_driver, 'Identify the hardware ID and obtain the driver from the official manufacturer site.').
recommended_action(outdated_driver_suspected, 'Check the exact model and Windows version on the PC maker support page.').
recommended_action(driver_regression, 'Use Roll Back Driver if available or reinstall the previous approved version.').
recommended_action(usb_connection_instability, 'Test another cable and port; avoid unpowered hubs for power-hungry devices.').
recommended_action(usb_port_specific_fault, 'Test the device on another port and a known-good device on the suspect port.').
recommended_action(bluetooth_adapter_driver, 'Check Device Manager and install the PC maker Bluetooth driver if needed.').
recommended_action(bluetooth_pairing_problem, 'Confirm profile compatibility and follow the device maker pairing steps.').
recommended_action(printer_driver_or_connection, 'Check power and connection, then inspect the manufacturer-approved driver.').
recommended_action(printer_queue_blockage, 'Verify printer connectivity and clear only the affected stuck jobs.').
recommended_action(audio_output_selection, 'Select the intended output in Windows sound settings and check mute and volume.').
recommended_action(audio_device_driver, 'Record the Device Manager status and use the PC maker audio driver.').
recommended_action(microphone_permissions_or_driver, 'Check microphone permissions and Device Manager.').
recommended_action(display_driver_or_mode, 'Choose a supported resolution and install a driver approved for the PC model.').
recommended_action(display_refresh_rate_problem, 'Choose a supported refresh rate in Advanced display settings and install a driver approved for the PC model.').
recommended_action(display_flicker_refresh_mismatch, 'Set a refresh rate the display supports and test another cable or monitor input.').
recommended_action(external_display_not_detected, 'Reseat the cable or adapter, try another port, then check Device Manager and the graphics driver.').
recommended_action(brightness_control_driver_problem, 'Check Device Manager and install the graphics and display drivers from the PC maker.').
recommended_action(storage_device_not_mounted, 'Inspect Device Manager and Disk Management; do not initialize a disk containing needed data.').
recommended_action(bitlocker_recovery_required, 'Retrieve the key from the managing account or organization; do not bypass encryption.').
recommended_action(recycle_bin_metadata_problem, 'Back up files and follow supported Windows Recycle Bin repair guidance.').
recommended_action(file_permissions_problem, 'Check account permissions and avoid changing managed or system folders.').
recommended_action(low_storage_capacity, 'Use Storage settings to remove safe temporary files and move backed-up personal data.').
recommended_action(storage_performance_contention, 'Identify the process and check drive health before repair attempts.').
recommended_action(drive_check_and_smart_warning, 'Prioritize backup and manufacturer diagnostics.').
recommended_action(external_storage_disconnect, 'Stop writes, test another cable/port and back up data if it reconnects.').
recommended_action(volume_access_or_mount_problem, 'Inspect Disk Management and encryption status; do not format as a first step.').
recommended_action(file_system_after_unexpected_shutdown, 'Back up data and use Windows-supported volume repair.').
recommended_action(slow_disk_app_launch, 'Check drive health and free space, then retest.').
recommended_action(bitlocker_access_issue, 'Use the valid recovery key from the account or administrator.').
recommended_action(application_update_network_problem, 'Check connectivity and publisher service status, then retry.').
recommended_action(application_compatibility_problem, 'Check the publisher supported Windows versions and install a compatible release.').
recommended_action(application_resource_overuse, 'Save work if possible, identify the process and check publisher updates.').
recommended_action(application_profile_specific_issue, 'Back up app data and follow the publisher profile-repair instructions.').
recommended_action(application_network_permission, 'Check the exact message and approved firewall policy; do not disable the firewall globally.').
recommended_action(application_privilege_problem, 'Check documented permissions; avoid routinely running apps as administrator.').
recommended_action(application_runtime_repair, 'Repair the required component using the official runtime publisher; do not download DLL files from third-party sites.').
recommended_action(installer_prerequisite_missing, 'Install the prerequisite named by the publisher, then rerun its official installer.').
recommended_action(application_hang_high_cpu, 'Wait briefly if work is in progress; otherwise save what is possible and close the process.').
recommended_action(application_update_runtime_mismatch, 'Check release notes and repair the application before reinstalling.').
recommended_action(application_profile_permissions, 'Compare another account and follow publisher repair guidance.').
recommended_action(application_only_network_failure, 'Check app proxy, firewall permission and service status without disabling protection.').
recommended_action(application_compatibility_runtime, 'Use a version supported by the publisher; compatibility mode is only a test.').
recommended_action(installer_failure_low_space, 'Free space using Windows Storage settings, then rerun the official installer.').
recommended_action(metered_connection_download_limit, 'Review data limits before changing the metered setting.').
recommended_action(application_crash_after_update, 'Use publisher repair or reinstall after backing up app data.').

% -- 100 rules --
possible_diagnosis(dns_resolution_problem):-
  observed_symptom(no_internet),
  observed_symptom(dns_name_failure).
possible_diagnosis(device_specific_internet_problem):-
  observed_symptom(no_internet),
  observed_symptom(network_link_connected),
  observed_symptom(other_devices_online).
possible_diagnosis(upstream_network_outage):-
  observed_symptom(no_internet),
  observed_symptom(other_devices_offline).
possible_diagnosis(weak_wifi_coverage):-
  observed_symptom(wifi_signal_weak),
  observed_symptom(wifi_disconnects).
possible_diagnosis(wifi_adapter_disabled_problem):-
  observed_symptom(wifi_adapter_disabled),
  observed_symptom(wifi_network_missing).
possible_diagnosis(airplane_mode_blocking_wifi):-
  observed_symptom(airplane_mode_on),
  observed_symptom(wifi_network_missing).
possible_diagnosis(dhcp_address_problem):-
  observed_symptom(ip_address_missing),
  observed_symptom(network_troubleshooter_error).
possible_diagnosis(possible_ip_conflict):-
  observed_symptom(ip_conflict_notice),
  observed_symptom(no_internet).
possible_diagnosis(proxy_configuration_problem):-
  observed_symptom(proxy_configured),
  observed_symptom(only_one_site_fails).
possible_diagnosis(vpn_routing_or_dns_problem):-
  observed_symptom(vpn_connected),
  observed_symptom(no_internet).
possible_diagnosis(network_bandwidth_contention):-
  observed_symptom(network_slow),
  observed_symptom(background_update_active).
possible_diagnosis(single_website_problem):-
  observed_symptom(only_one_site_fails),
  observed_symptom(other_devices_online).
possible_diagnosis(browser_configuration_problem):-
  observed_symptom(browser_offline),
  observed_symptom(internet_working).
possible_diagnosis(ethernet_physical_link_problem):-
  observed_symptom(ethernet_link_off),
  observed_symptom(no_internet).
possible_diagnosis(boot_recovery_after_update):-
  observed_symptom(boot_repair_loop),
  observed_symptom(recent_update_installed).
possible_diagnosis(boot_device_detection_problem):-
  observed_symptom(boot_device_missing),
  observed_symptom(disk_not_visible).
possible_diagnosis(boot_manager_configuration_problem):-
  observed_symptom(bootmgr_missing),
  observed_symptom(bcd_error).
possible_diagnosis(boot_configuration_corruption):-
  observed_symptom(bcd_error),
  observed_symptom(boot_repair_loop).
possible_diagnosis(storage_driver_boot_problem):-
  observed_symptom(inaccessible_boot_device),
  observed_symptom(recent_driver_installed).
possible_diagnosis(driver_causing_normal_boot_failure):-
  observed_symptom(safe_mode_only),
  observed_symptom(recent_driver_installed).
possible_diagnosis(sign_in_component_problem):-
  observed_symptom(login_screen_unreachable),
  observed_symptom(recent_update_installed).
possible_diagnosis(display_shell_startup_problem):-
  observed_symptom(black_screen_after_login),
  observed_symptom(safe_mode_only).
possible_diagnosis(update_interrupted_startup):-
  observed_symptom(recent_update_installed),
  observed_symptom(unexpected_shutdown).
possible_diagnosis(driver_related_boot_instability):-
  observed_symptom(recent_driver_installed),
  observed_symptom(bsod_repeated).
possible_diagnosis(system_hang_or_power_interruption):-
  observed_symptom(unexpected_shutdown),
  observed_symptom(system_freezes).
possible_diagnosis(recurring_stop_code):-
  observed_symptom(bsod_repeated),
  observed_symptom(bsod_same_stop_code).
possible_diagnosis(startup_application_overload):-
  observed_symptom(boot_slow),
  observed_symptom(startup_apps_many).
possible_diagnosis(startup_storage_contention):-
  observed_symptom(boot_slow),
  observed_symptom(high_disk_at_idle).
possible_diagnosis(high_memory_use_slowdown):-
  observed_symptom(high_memory_use),
  observed_symptom(system_lags_after_login).
possible_diagnosis(disk_contention):-
  observed_symptom(high_disk_at_idle),
  observed_symptom(file_explorer_slow).
possible_diagnosis(thermal_or_airflow_issue):-
  observed_symptom(device_hot),
  observed_symptom(fan_noise_high).
possible_diagnosis(startup_load_performance):-
  observed_symptom(startup_apps_many),
  observed_symptom(system_lags_after_login).
possible_diagnosis(low_system_drive_space):-
  observed_symptom(storage_space_low),
  observed_symptom(app_start_slow).
possible_diagnosis(search_indexing_activity):-
  observed_symptom(search_indexing_active),
  observed_symptom(high_disk_at_idle).
possible_diagnosis(security_scan_resource_use):-
  observed_symptom(antivirus_scan_active),
  observed_symptom(high_cpu_at_idle).
possible_diagnosis(update_background_resource_use):-
  observed_symptom(background_update_active),
  observed_symptom(high_disk_at_idle).
possible_diagnosis(power_saver_performance_limit):-
  observed_symptom(power_saver_on),
  observed_symptom(app_start_slow).
possible_diagnosis(single_application_cpu_load):-
  observed_symptom(app_high_cpu),
  observed_symptom(system_lags_after_login).
possible_diagnosis(slow_storage_folder_browsing):-
  observed_symptom(file_explorer_slow),
  observed_symptom(disk_io_slow).
possible_diagnosis(freeze_with_file_system_errors):-
  observed_symptom(system_freezes),
  observed_symptom(disk_file_errors).
possible_diagnosis(freeze_with_memory_pressure):-
  observed_symptom(system_freezes),
  observed_symptom(high_memory_use).
possible_diagnosis(heat_with_cpu_load):-
  observed_symptom(device_hot),
  observed_symptom(high_cpu_at_idle).
possible_diagnosis(update_download_network_failure):-
  observed_symptom(update_download_stuck),
  observed_symptom(update_network_error).
possible_diagnosis(update_install_error_code):-
  observed_symptom(update_install_failed),
  observed_symptom(update_error_code).
possible_diagnosis(update_restart_pending):-
  observed_symptom(update_pending_restart),
  observed_symptom(update_repeatedly_offered).
possible_diagnosis(update_service_stopped_problem):-
  observed_symptom(update_service_stopped),
  observed_symptom(update_install_failed).
possible_diagnosis(update_insufficient_storage):-
  observed_symptom(update_storage_error),
  observed_symptom(storage_space_low).
possible_diagnosis(update_clock_problem):-
  observed_symptom(date_time_wrong),
  observed_symptom(update_install_failed).
possible_diagnosis(update_component_database_issue):-
  observed_symptom(update_component_error),
  observed_symptom(update_install_failed).
possible_diagnosis(update_metered_network_restriction):-
  observed_symptom(update_network_error),
  observed_symptom(metered_connection).
possible_diagnosis(update_driver_conflict_suspected):-
  observed_symptom(update_driver_conflict),
  observed_symptom(driver_recent_change).
possible_diagnosis(update_repeated_retry):-
  observed_symptom(update_repeatedly_offered),
  observed_symptom(update_install_failed).
possible_diagnosis(update_stalled_pending_reboot):-
  observed_symptom(update_download_stuck),
  observed_symptom(update_pending_restart).
possible_diagnosis(update_component_and_storage):-
  observed_symptom(update_component_error),
  observed_symptom(update_storage_error).
possible_diagnosis(device_manager_device_warning):-
  observed_symptom(device_manager_warning),
  observed_symptom(device_not_recognized).
possible_diagnosis(missing_device_driver):-
  observed_symptom(driver_missing),
  observed_symptom(device_manager_warning).
possible_diagnosis(outdated_driver_suspected):-
  observed_symptom(driver_outdated),
  observed_symptom(device_not_recognized).
possible_diagnosis(driver_regression):-
  observed_symptom(driver_recent_change),
  observed_symptom(device_manager_warning).
possible_diagnosis(usb_connection_instability):-
  observed_symptom(usb_disconnects),
  observed_symptom(device_not_recognized).
possible_diagnosis(usb_port_specific_fault):-
  observed_symptom(usb_one_port_fails),
  observed_symptom(device_not_recognized).
possible_diagnosis(bluetooth_adapter_driver):-
  observed_symptom(bluetooth_toggle_missing),
  observed_symptom(device_manager_warning).
possible_diagnosis(bluetooth_pairing_problem):-
  observed_symptom(bluetooth_pairing_fails),
  observed_symptom(device_not_recognized).
possible_diagnosis(printer_driver_or_connection):-
  observed_symptom(printer_offline),
  observed_symptom(device_manager_warning).
possible_diagnosis(printer_queue_blockage):-
  observed_symptom(printer_queue_stuck),
  observed_symptom(printer_offline).
possible_diagnosis(audio_output_selection):-
  observed_symptom(audio_no_output),
  observed_symptom(audio_wrong_output).
possible_diagnosis(audio_device_driver):-
  observed_symptom(audio_no_output),
  observed_symptom(device_manager_warning).
possible_diagnosis(microphone_permissions_or_driver):-
  observed_symptom(microphone_missing),
  observed_symptom(device_manager_warning).
possible_diagnosis(display_driver_or_mode):-
  observed_symptom(display_resolution_wrong),
  observed_symptom(gpu_driver_reset).
possible_diagnosis(display_refresh_rate_problem):-
  observed_symptom(display_refresh_wrong),
  observed_symptom(gpu_driver_reset).
possible_diagnosis(display_flicker_refresh_mismatch):-
  observed_symptom(display_flicker),
  observed_symptom(display_refresh_wrong).
possible_diagnosis(external_display_not_detected):-
  observed_symptom(external_display_missing),
  observed_symptom(device_manager_warning).
possible_diagnosis(brightness_control_driver_problem):-
  observed_symptom(brightness_control_missing),
  observed_symptom(device_manager_warning).
possible_diagnosis(storage_device_not_mounted):-
  observed_symptom(disk_not_visible),
  observed_symptom(device_not_recognized).
possible_diagnosis(bitlocker_recovery_required):-
  observed_symptom(bitlocker_recovery_prompt).
possible_diagnosis(recycle_bin_metadata_problem):-
  observed_symptom(recycle_bin_corrupt),
  observed_symptom(file_access_denied).
possible_diagnosis(file_permissions_problem):-
  observed_symptom(file_access_denied),
  observed_symptom(app_permission_denied).
possible_diagnosis(low_storage_capacity):-
  observed_symptom(storage_space_low),
  observed_symptom(disk_io_slow).
possible_diagnosis(storage_performance_contention):-
  observed_symptom(disk_io_slow),
  observed_symptom(high_disk_at_idle).
possible_diagnosis(drive_check_and_smart_warning):-
  observed_symptom(disk_check_requested),
  observed_symptom(disk_smart_warning).
possible_diagnosis(external_storage_disconnect):-
  observed_symptom(usb_disconnects),
  observed_symptom(disk_not_visible).
possible_diagnosis(volume_access_or_mount_problem):-
  observed_symptom(disk_not_visible),
  observed_symptom(file_access_denied).
possible_diagnosis(file_system_after_unexpected_shutdown):-
  observed_symptom(disk_file_errors),
  observed_symptom(unexpected_shutdown).
possible_diagnosis(slow_disk_app_launch):-
  observed_symptom(disk_io_slow),
  observed_symptom(app_start_slow).
possible_diagnosis(bitlocker_access_issue):-
  observed_symptom(bitlocker_recovery_prompt),
  observed_symptom(file_access_denied).
possible_diagnosis(application_update_network_problem):-
  observed_symptom(app_update_fails),
  observed_symptom(network_slow).
possible_diagnosis(application_compatibility_problem):-
  observed_symptom(app_compatibility_warning),
  observed_symptom(app_crashes_on_launch).
possible_diagnosis(application_resource_overuse):-
  observed_symptom(app_high_cpu),
  observed_symptom(high_memory_use).
possible_diagnosis(application_profile_specific_issue):-
  observed_symptom(app_profile_issue),
  observed_symptom(app_crashes_on_launch).
possible_diagnosis(application_network_permission):-
  observed_symptom(app_network_fails),
  observed_symptom(app_permission_denied).
possible_diagnosis(application_privilege_problem):-
  observed_symptom(app_permission_denied),
  observed_symptom(app_crashes_on_launch).
possible_diagnosis(application_runtime_repair):-
  observed_symptom(app_runtime_error),
  observed_symptom(app_dependency_missing).
possible_diagnosis(installer_prerequisite_missing):-
  observed_symptom(app_install_fails),
  observed_symptom(app_dependency_missing).
possible_diagnosis(application_hang_high_cpu):-
  observed_symptom(app_not_responding),
  observed_symptom(app_high_cpu).
possible_diagnosis(application_update_runtime_mismatch):-
  observed_symptom(app_update_fails),
  observed_symptom(app_runtime_error).
possible_diagnosis(application_profile_permissions):-
  observed_symptom(app_profile_issue),
  observed_symptom(app_permission_denied).
possible_diagnosis(application_only_network_failure):-
  observed_symptom(app_network_fails),
  observed_symptom(other_devices_online).
possible_diagnosis(application_compatibility_runtime):-
  observed_symptom(app_compatibility_warning),
  observed_symptom(app_runtime_error).
possible_diagnosis(installer_failure_low_space):-
  observed_symptom(app_install_fails),
  observed_symptom(storage_space_low).
possible_diagnosis(metered_connection_download_limit):-
  observed_symptom(metered_connection),
  observed_symptom(background_update_active).
possible_diagnosis(application_crash_after_update):-
  observed_symptom(app_crashes_on_launch),
  observed_symptom(app_update_fails).

% -- Helpers for KB --
clear_observations:- 
  retractall(observed_symptom(_)).
% add_observation/1 fails for an unknown symptom atom or one that contradicts an existing observation, so errors are not silently stored.
add_observation(S):- 
  symptom_description(S, _), 
  \+ conflicting_observation(S), 
  (observed_symptom(S) -> true ; assertz(observed_symptom(S))).
opposite(A, B) :- 
  member(A-B, [other_devices_online-other_devices_offline, no_internet-internet_working]).
conflicting_observation(S):- 
  ( opposite(S, T) ; opposite(T, S) ), 
    observed_symptom(T).
diagnosis(Issue):- 
  possible_diagnosis(Issue).
diagnosis_explanation(Issue, Category, Text):- 
  issue_description(Issue, Category, Text).
diagnosis_action(Issue, Action):- 
  recommended_action(Issue, Action).
current_observations(List):- 
  findall(S, observed_symptom(S), List).
