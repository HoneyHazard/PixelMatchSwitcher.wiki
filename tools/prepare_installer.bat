@echo off
set src="C:\Users\admin\Documents\builds\obs-studio-pixel-match-switcher\rundir\Release"
set dst="C:\Users\admin\Documents\obs-studio-pixel-match-switcher\UI\installer\new\core"
set extra="extra"
robocopy /mir "%src%\data" "%dst%\data"
robocopy /mir "%src%\bin" "%dst%\bin"
robocopy /mir "%src%\obs-plugins" "%dst%\obs-plugins"

robocopy "%extra%\data" "%dst%\data"
robocopy "%extra%\bin" "%dst%\bin"
robocopy "%extra%\obs-plugins" "%dst%\obs-plugins"