@echo off
%1 mshta vbscript:CreateObject("Shell.Application").ShellExecute("cmd.exe","/c %~s0 ::","","runas",1)(window.close)&&exit                ::以管理员的身份运行cmd，其中runas有提权的作用，成功后关闭退出

:main
cls                               ::清屏

reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v EnableActiveProbing /t REG_DWORD /d "0" /f
reg add "HKLM\Software\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v NoActiveProbe /t  REG_DWORD /d "0" /f
reg add "HKLM\Software\Policies\Microsoft\Windows\NetworkConnectivityStatusIndicator" /v DisablePassivePolling /t REG_DWORD /d "0" /f

echo.-----------------------------------------------------------
echo.
echo.
echo 已修复掉线问题
echo.
goto end

:end
echo 请按任意键退出。
@Pause>nul          ::>nul表示不显示前面命令的结果信息

ipconfig /flushdns